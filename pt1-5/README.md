# EXERCICI 1-5: Variables, bucles, condicionals, outputs

## Objectiu 
L'objectiu d'aquesta pràctica és crear una infraestructura bàsica en AWS usant terraform i evitar haver de crear cada recurs manualment des de la consola.

### La infraestructura debe estar formada por: 

- region: Regió.

- project_name: Nom del projecte.

- instance_count: Defineix quantes instàncies per subnet.

- subnet_count: Defeneix quantes subnets hi ha per cada tipus (privat i públiques).

- instance_type: El tipus de la instància, generalment t3.micro.

- instance_ami: Cadena de text representant la imatge d'AWS.

- create_s3_bucket: (per crear bucket S3 condicionalment)

- vpc_cidr: Xarxa en notació CIDR per la xarxa: 10.0.0.0 amb màscara 255.255.0.0.

- my_ip: Xarxa en notació CIDR que representa la xarxa la qual es permet conexió SSH. Per defecte seran totes les xarxes.


Aquesta infraestructura usa variables per a poder diferenciar els valors que puguin modificar-se sense haver de canviar els recursos de terraform

## Estructura de la practica

- 📁 **practiquescloud**
  - 📁 **pt-1-5**
    - 📁 **assets**
      - 🖼️ Imatges *(opcionales: diagrama de la infraestructura, captures, etc.)*
    - 📄 `README.md` — Explicació de l'exercici i instruccions pas a pas
    - 📄 `main.tf` — Fitxer principal amb els recursos Terraform
    - 📄 `variables.tf` — Variables definides per l'exercici
    - 📄 `outputs.tf` — Outputs definits per l'exercici
    - 📄 `provider.tf` — Configuració del provider AWS



## Contingut

#### `variables.tf`  Conté totes les variables que s'han usat durant la pràctica

Permet definir valors com:

- Regió de AWS
- Nom del projecte
- Nombre d'instàncies
- Nombre de subxarxes
- Tipus d'instància
- AMI
- Creació del bucket s3
- CIDR de la VPC
- IP permesa per a SSH

----

#### `provider.tf`  Defineix el proveïdor de terraform que s'utilitzarà, en aquest cas s'usa el proveïdor de AWS.

La regió no està en proveïdor, s'obté mitjançant la variable
- var.region

    així només es pot canviar la regió modificant la variable

----

#### `main.tf`  És l'arxiu principal on es defineixen els recursos de AWS


- **VPC (aws_vpc)**

    Crea una xarxa privada en AWS amb el rang 10.0.0.0/16. Dins d'aquesta xarxa es connecten les diferents subxarxes

- **Subxarxes (aws_subnet)**

    Es creen quatre subxarxes usant count: dues públiques i dues privades. 
    Les subxarxes públiques permeten allotjar instàncies amb accés a internet i les privades s'usen per a les instàncies sense IP pública

- **Internet Gateway (aws_internet_gateway)**

    Crea una porta d'enllaç que permet la comunicació entre la VPC i internet

- **Taula de rutes (aws_route_table)**

    Defineix una ruta cap a 0.0.0.0/0 usant la internet Gateway. S'associa a les dues subxarxes públiques per a permetre la seva sortida a internet

- **Securty group (aws_security_group)**

    Controla el trànsit de xarxa de les instàncies EC2, permet connexions SSH pel port 22, HTTP per el port 80 i tot el trànsit de sortida.

- **Instàncies EC2 (aws_instance)**

    Es creen instàncies públiques i privades usant count i les variables de la seva pràctica. 
    Les públiques tenen asignacion IP pública, les privades no

- **Bucket S3 (aws_s3_bucket)**

    Crea un bucket d'emmagatzematge S3 de manera condicional, la seva creació depèn de la variable create_s3_bucket.

----
	
#### `outputs.tf` Conté els resultats que terraform mostra després de crear la infraestructura 

Dins hi ha:

- ANEU de les instàncies
- IP privada de les instàncies
- IP pública de les instàncies
- Nom del bucket S3

----

#### `README.md`  Aquí està explicada la pràctica, la infraestructura que s'ha creat i passos necessaris per a poder usar Terraform
	
---
### Variables utilitzades

Las variables que se han usado son las siguientes:


| VARIABLE | TIPUS | VALOR USAT |
| --- | --- | :---: |
| regió | string | us-east-1 |
| project_name| string| TerraformCarol |
| instance_count | number | 2 |
| subnet_count | number | 2 |
| instance_type | string | t3.micro |
| instance_ami | string | ami-0567589d25e06853e |
| create_s3_bucket | bool | true |
| vpc_cidr | string | 10.0.0.0/16 |
| my_ip | string | 0.0.0.0/0 |

----

### Execució de Terraform

**Per a iniciar el projecte:**

	- terraform init

**Per a comprovar que la configuració és correcta:**

	- terraform validate

**Per a revisar els recursos que es crearan:**

	- terraform pla

**Per a crear la infraestructura en AWS:**

	- terraform apply

**Per a consultar els resultats:**

	- terraform output

**Per a eliminar els recursos creats:**

	- terraform destroy

---

### Verificació en AWS

#### EC2 - INSTANCIAS


<img src="assets/Instancias (1).png" />

<img src="assets/Instancias (2).png">

#### VPC I SUBNETS
- VPC
<img src="assets/VPC.png">

- SUBNETS
<img src="assets/Subnets.png">

#### INTERNET GATEWAY I ROUTE TABLE

- Internet gateway
<img src="assets/Gateway.png">

- Toute table
<img src="assets/Route tables.png">

#### SECURITY GROUP 

<img src="assets/Security group.png">

- Inbound rules
<img src="assets/Indbound rules.png">

- Outbound rules
<img src="assets/Outbound rules.png">

#### BUCKET S3

<img src="assets/bucket S3.png">

#### TERRAFORM

- Terraform state list

<img src="assets/Terraform state list.png">

