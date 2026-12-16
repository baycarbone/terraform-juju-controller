output "juju_cloud" {
  value = juju_controller.controller.cloud.name
}

output "juju_cloud_region" {
  value = try(juju_controller.controller.cloud.region.name, null)
}

output "juju_controller" {
  value = {
    controller_addresses = juju_controller.controller.api_addresses
    username             = juju_controller.controller.username
    password             = juju_controller.controller.password
    ca_certificate       = juju_controller.controller.ca_cert
    lazy_api_check       = false
  }
  sensitive = true
}

output "name" {
  value = try(juju_controller.controller.name, null)
}