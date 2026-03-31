provider "null" {}

resource "null_resource" "deploy" {
  provisioner "local-exec" {
    command = <<EOT
      faas-cli login --gateway $GATEWAY --username $USERNAME --password $PASSWORD
      faas-cli deploy -f ../functions/hello-fn/stack.yml
    EOT
  }
}

resource "null_resource" "destroy" {
  provisioner "local-exec" {
    when    = destroy
    command = <<EOT
      faas-cli remove -f ../functions/hello-fn/stack.yml
    EOT
  }
}
