# Mostrar ID de les instàncies EC2 publiques creades 
output "public_instance_ids" {
    description = "ID de les instàncies EC2 públiques"
    value       = aws_instance.public_instances[*].id
}

# Mostrar IP pública de les instàncies EC2 públiques creades. Això permetrà accedir a les instàncies EC2 públiques mitjançant SSH utilitzant la IP pública.
output "public_instance_ips" {
    description = "IP pública de les instàncies EC2 públiques"
    value       = aws_instance.public_instances[*].public_ip
}

# Mostrat IP privada de les instàncies EC2 públiques creades. Això permetrà accedir a les instàncies EC2 públiques mitjançant SSH utilitzant la IP privada.
output "public_instance_private_ips" {
    description = "IP privada de les instàncies EC2 públiques"
    value       = aws_instance.public_instances[*].private_ip
}

# Mostrar ID de les instàncies EC2 privades creades i també IP privada. Això permetrà accedir a les instàncies EC2 privades mitjançant SSH utilitzant la IP privada.
output "private_instance_ids" {
    description = "ID de les instàncies EC2 privades"
    value       = aws_instance.private_instances[*].id
}   

# Mostrar IP privada de les instàncies EC2 privades creades. Això permetrà accedir a les instàncies EC2 privades mitjançant SSH utilitzant la IP privada.
output "private_instance_ips" {
    description = "IP privada de les instàncies EC2 privades"
    value       = aws_instance.private_instances[*].private_ip
}

# Mostrar el nom del bucket S3 si s'ha creat. Això permetrà identificar el bucket S3 creat amb el nom especificat a la variable project_name.
output "s3_bucket_name" {
    description = "Nom del bucket S3 creat"
    value       = var.create_s3_bucket ? try(aws_s3_bucket.my_bucket[0].bucket, "") : ""
}