variable "project" {
  description = "Nom du projet, utilisé comme préfixe des ressources"
  type        = string
}

variable "env" {
  description = "Environnement (dev, staging, prod)"
  type        = string
}

variable "region" {
  description = "Région AWS"
  type        = string
}

variable "vpc_cidr" {
  description = "Plage d'adresses IP du VPC"
  type        = string
}

variable "single_nat_gateway" {
  description = "true = une seule NAT Gateway partagée, false = une NAT Gateway par zone"
  type        = bool
}