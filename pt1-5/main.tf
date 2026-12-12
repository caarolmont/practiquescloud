# PAS 2

# PAS 2.1 VPC (xarxa privada virtual) a AWS que servirà com a xarxa principal de tota la infraestructura del projecte. Dins d'aquesta xarxa es desplegaran les subxarxes públiques i privades, així com les instàncies EC2.

resource "aws_vpc" "main" {
    # Assigna a la VPC el rang d'adreces IP definit a la variable vpc_cidr.
  cidr_block = var.vpc_cidr
  tags = {
    Name = "${var.project_name}-vpc"
  }
}


# PAS 2.2 Subxarxes públiques dins de la VPC principal. El bucle count permet generar automàticament el nombre de subxarxes indicat a la variable subnet_count.

resource "aws_subnet" "public" {
  count                      = var.subnet_count
  vpc_id                     = aws_vpc.main.id
  cidr_block                 = "10.0.${100 + count.index}.0/24"  # Assigna un rang d'adreces IP diferent a cada subxarxa pública.
  map_public_ip_on_launch    = true
  availability_zone          = data.aws_availability_zones.available.names[count.index]
  tags = {
    Name = "${var.project_name}-public-subnet-${count.index + 1}"
  }
}

# PAS 2.2 Subxarxes privades dins de la mateixa VPC. Bucle count per generar el nombre de subxarxes indicat a subnet_count, amb rangs d'adreces IP diferents dels públics.

resource "aws_subnet" "private" {
  count                = var.subnet_count
  vpc_id               = aws_vpc.main.id
  cidr_block           = "10.0.${count.index}.0/24"  # Assigna un rang CIDR diferent a cada subxarxa privada.
  availability_zone    = data.aws_availability_zones.available.names[count.index]
  tags = {
    Name = "${var.project_name}-private-subnet-${count.index + 1}"
  }
}

# PAS 2.3 Internet Gateway per permetre la comunicació entre la VPC i Internet. Aquest recurs és necessari per a les subxarxes públiques.

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id
  tags = {
    Name = "${var.project_name}-igw"
  }
}

# PAS 2.3 Taula de rutes per a les subxarxes públiques, determina com es dirigeix el trànsit de xarxa i permet enviar les connexions externes cap a Internet.

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id
  route {
    cidr_block  =  "0.0.0.0/0"
    gateway_id  =  aws_internet_gateway.igw.id
  }
    tags = {
        Name = "${var.project_name}-public-rt"
    }
}

# Associar la taula de rutes públiques a cadascuna de les subxarxes públiques. Count per crear una associació per cada subxarxa pública, de manera que totes puguin utilitzar l'Internet Gateway per sortir a Internet. 

resource "aws_route_table_association" "public" { #######
  count = var.subnet_count
  subnet_id = aws_subnet.public[count.index].id
  route_table_id = aws_route_table.public.id
}

#PAS 3 

# PAS 3.1 Security Group per controlar el trànsit d'entrada i sortida de les instàncies EC2 de la VPC. Defineix quines connexions estan permeses i des de quines adreces IP.

resource "aws_security_group" "ec2_sg" {
  name        = "${var.project_name}-sg"
  description = "Security group per a les instàncies EC2"
  vpc_id      = aws_vpc.main.id

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # Permet connexions HTTP des de qualsevol adreça IP.
}

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.my_ip] # Permet connexions SSH només des de la IP pública especificada a la variable my_ip.
  }

  ingress {
    from_port   = -1
    to_port     = -1
    protocol    = "icmp"
    cidr_blocks = ["var.my_ip"] # Permet connexions ICMP (ping) només des de la IP pública especificada a la variable my_ip.
    }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"] # Permet tot el trànsit de sortida.
    }

    tags = {
        Name = "${var.project_name}-sg"
    }
}

# PAS 3.2 Crear les instàncies EC2 públiques dins de les subxarxes públiques. Ccount per generar instàncies segons el nombre indicat a instance_count i subnet_count, distribuint-les entre les subxarxes.

resource "aws_instance" "public_instances" {
    # Calculem el nombre total d'instàncies públiques.
  count         = var.instance_count * var.subnet_count

    # Defineix la imatge del sistema operatiu i el tipus d'instància.
  ami           = var.instance_ami
  instance_type = var.instance_type

    # Assignem cada instància a una subxarxa pública de manera alterna.
  subnet_id     = element(aws_subnet.public.*.id, count.index % var.subnet_count) # Distribueix les instàncies entre les subxarxes públiques.
  
    # Assigna el grup de seguretat a les instàncies.
  security_groups = [aws_security_group.ec2_sg.name]
  tags = {
    Name = "${var.project_name}-public-ec2-${count.index + 1}"
  }
}

resource "aws_instance" "private_instances" {
    # Calculem el nombre total d'instàncies privades.
  count         = var.instance_count * var.subnet_count

    # Defineix la imatge del sistema operatiu i el tipus d'instància.
  ami           = var.instance_ami
  instance_type = var.instance_type

    # Assignem cada instància a una subxarxa privada de manera alterna
  subnet_id     = element(aws_subnet.private.*.id, count.index % var.subnet_count) # Distribueix les instàncies entre les subxarxes privades.
  
    # Assigna el grup de seguretat a les instàncies.
  security_groups = [aws_security_group.ec2_sg.name]
  tags = {
    Name = "${var.project_name}-private-ec2-${count.index + 1}"
  }
}

# PAS 4. Crear bucket s3 només si la variable create_s3_bucket és certa. Això permet controlar la creació del bucket mitjançant una variable de configuració.

resource "aws_s3_bucket" "my_bucket" {
  count = var.create_s3_bucket ? 1 : 0 # Crea el bucket només si create_s3_bucket és cert.
  bucket = "${var.project_name}-bucket"
}