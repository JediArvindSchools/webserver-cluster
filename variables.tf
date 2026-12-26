variable "server_port" {

  type = number
  description = "The port the server will use for HTTP Requests"
  default =8080

}

variable "cluster_name" {
  type =  string
  description = "The name to use for all the cluster resources"
}

variable "db_remote_state_bucket" {

  description = "The name of  the s3 Bucket for the database's Remote State"
  type =  string

}

variable "db_remote_state_key" {

  description = "The path fothe database's remote stat in S3"
  type = string

}

variable "instance_type" {
    type = string
    description = "The type of ec2 instance to run"
}

variable "min_size" {

  type = number
  description = "The Min number of ec2 insance in ASG"
  
}


variable "max_size" {
  type = number
  description = "The Max number of ec2 insance in ASG"
}