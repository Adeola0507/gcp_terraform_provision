variable "project_id" {
    description = "The ID of the project in which to provision resources."
    type        = string
}

variable "region" {
    description = "The region in which to provision resources."
    type        = string
    default     = "us-east-1"
}

variable "instance_name" {
    description = "Name of the VM instance."
    type        = string
    default     = "web-server"
}

variable "machine_type" {
    description = "The machine type to use for the VM instance."
    type        = string
    default     = "e2.micro"
}