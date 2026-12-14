
# REGION: Regió AWS on es desplegarà tota la infraestructura

variable "region" {
  description = "Regio d'AWS"
  type        = string
  default     = "us-east-1"
}

# PROJECT_NAME: Nom del projecte que s'utilitzarà per identificar els recursos mitjançant tags.

variable "project_name" {
  description = "Nom del projecte"
  type        = string
  default     = "carolina-terraform"
}

# INSTANCE_COUNT: Nombre d'instancies per cada subnet (privada i publica). Per defecte 2.
variable "instance_count" {
  description = "Instancies per cada subnet"
  type        = number
  default     = 1
}
# SUBNET_COUNT: Nombre de subnets per tipus (privada i publica). Per defecte 2.

variable "subnet_count" {
  description = "Subnets per cada tipus (privada i publica)"
  type        = number
  default     = 2
}

#INSTANCE_TYPE: Tipus d'instancia.

variable "instance_type" {
  description = "Tipus d'instancia"
  type        = string
  default     = "t3.micro"
}

# INSTANCE_AMI: Cadena de text representant la imatge d'AWS.

variable "instance_ami" {
  description = "AMI - Amazon Linux "
  type        = string
  default     = "ami-0567589d25e06853e"
}

# CREATE_S3_BUCKET: Variable booleana per decidir si es crea un Bucket S3 o no. Per defecte true.

variable "create_s3_bucket" {
  description = "Si es crea un Bucket S3."
  type        = bool
  default     = true
}

# VPC_CIDR: CIDR identificador de la xarxa VPC. Per defecte

variable "vpc_cidr" {
  description = "CIDR que identifica la xarxa VPC"
  type        = string
  default     = "10.0.0.0/16"
}

# MY_IP: Variable que conté la meva IP pública per poder accedir a les instancies EC2. Per defecte

variable "my_ip" {
  description = "IP publica personal"
  type        = string
  default     = "0.0.0.0/0"
}