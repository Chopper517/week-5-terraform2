terraform {
  required_providers {
    local = {
      source = "hashicorp/local"
      version = "2.5.3"
    }
    random = {
      source = "hashicorp/random"
      version = "3.7.2"
    }
  }
}

# create file 

resource "local_file" "f2" {
  filename = "testfile.txt"
  content  = random_password.random.result
}


// generating random password

resource "random_password" "random" {
  length = 8
  special = false
}