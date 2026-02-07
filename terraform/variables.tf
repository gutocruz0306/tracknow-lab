
variable "vpc_id" { default = "vpc-04341a16f816ca232" }

variable "subnet_ids" {
  default = [
    "subnet-01c467651bb586f74",
    "subnet-0d26d492fe7dde1de"
  ]
}

variable "lab_role_arn" {
  default = "arn:aws:iam::239245338181:role/LabRole"
}
