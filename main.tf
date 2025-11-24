module "Google-Storage" {
  source = "./modules/Google-Storage"
}

module "OpenStack" {
  source = "./modules/OpenStack"
  openstack_password = var.openstack_password
}