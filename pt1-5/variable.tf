
# Regió AWS on es desplegarà tota la infraestructura

variable "region" {
  description = "Regio d'AWS"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Nom del projecte"
  type        = string
  default     = "hectorpedro"
}

variable "instance_count" {
  description = "Instancies per cada subnet"
  type        = number
  default     = 2
}

variable "subnet_count" {
  description = "Subnets per tipus (privada i publica)"
  type        = number
  default     = 2
}

variable "instance_type" {
  description = "Tipus d'instancia"
  type        = string
  default     = "t2.micro"
}

variable "instance_ami" {
  description = "AMI d'instancia (Amazon Linux 2023 Kernel 6.1)"
  type        = string
  default     = "ami-07860a2d7eb515d9a"
}

variable "create_s3_bucket" {
  description = "Si s'ha de crear un Bucket S3."
  type        = bool
  default     = true
}

variable "vpc_cidr" {
  description = "CIDR identificador xarxa"
  type        = string
  default     = "10.0.0.0/16"
}

variable "my_ip" {
  description = "La meva IP publica"
  type        = string
  default     = "0.0.0.0/0"
}