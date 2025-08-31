terraform {
  required_providers {
    local={
      source = "hashicorp/local"
      version = "value"
    }
    random ={

      source = "hashicorp/random"
      version = "3.6.3"
    }
  }
}








# This code its for creating a file 

resource "local_file" "f2" {
  filename = "textfile.txt"
  content  = random_password.random.result

}

//this code is for generating random Password

resource "random_password" "random" {
length = 7
upper = false
numeric = false
special = false
}