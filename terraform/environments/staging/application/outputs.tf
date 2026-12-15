output "public_dns" {
  description = "Nom DNS public de l'instance EC2"
  value       = module.application.public_dns
}

output "public_ip" {
  description = "IP publique de l'instance EC2"
  value       = module.application.public_ip
}