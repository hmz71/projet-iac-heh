variable "project" {
  description = "Nom du projet, utilisé comme préfixe des ressources"
  type        = string
}

variable "env" {
  description = "Environnement (dev, staging, prod)"
  type        = string
}

variable "instance_type" {
  description = "Type d'instance EC2"
  type        = string
}

variable "vpc_id" {
  description = "ID du VPC dans lequel créer le security group"
  type        = string
}

variable "subnet_id" {
  description = "ID du sous-réseau public où placer l'instance EC2"
  type        = string
}