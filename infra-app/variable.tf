variable "env" {
  description = "this is the environment for infra"
  type = string
}

variable "bucket_name" {
  description = "this is the bucket for infra"
  type = string
}

variable "ami_id" {
  description = "this is ami_id of server"
  type = string
}

variable "instance_type" {
  description = "this is instance type for server"
  type = string
}

variable "instance_count" {
  description = "How many instance do you need !"
  type = number
}
