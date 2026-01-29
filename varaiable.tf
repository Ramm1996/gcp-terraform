variable "vpc_name" {
  description = "Name of the VPC"
  type        = string
}

variable "subnet_name" {
  description = "The name of the subnet"
  type        = string
}

variable "subnet_ip" {
  description = "The IP range for the subnet"
  type        = string
}

variable "region" {
  description = "The region where the subnet will be created"
  type        = string
}

variable "project_id" {
  description = "The ID of the GCP project"
  type        = string
}

variable "zone" {
  description = "The zone where the VM will be created"
  type        = string
}

variable "instance_type" {
  description = "The machine type of the VM"
  type        = string
}

variable "vm_name" {
  description = "The name of the VM instance"
  type        = string
}

