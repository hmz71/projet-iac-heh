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
variable "instance_type" {
  description = "le type d'EC2"
  type        = string
}
variable "state_bucket" {
  description = "Bucket S3 contenant le state du network"
  type        = string
}