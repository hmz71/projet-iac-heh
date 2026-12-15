variable "project" {
  description = "Nom du projet"
  type        = string
}

variable "env" {
  description = "Environnement (dev, staging, prod)"
  type        = string
}

variable "vpc_cidr" {
  description = "Plage d'adresses du VPC"
  type        = string
}

variable "single_nat_gateway" {
  description = "true = une seule NAT Gateway, false = une par AZ"
  type        = bool
}
