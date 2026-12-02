variable "instances" {
  description = "Map of instance names to their respective AMI IDs"
    type          = map(object({
    ami           = string
    instance_type = string
    os_family     = string
  }))
  default = {
  "control-node-ubuntu" = {
    ami           = "ami-0331e43da0c1f186e"
    instance_type = "t3.micro"
    os_family      = "linux"
  },
  "worker-ubuntu" = {
    ami           = "ami-0331e43da0c1f186e"
    instance_type = "t3.micro"
    os_family      = "linux"
  },
  "worker-redhat" = {
    ami           = "ami-06071c9809899e1e1"
    instance_type = "t3.micro"
    os_family      = "redhat"
  }
  "worker-amazon" = {
    ami           = "ami-09a2f74ce8538e414"
    instance_type = "t3.micro"
    os_family      = "amazon"
}
}
}