locals {
  web_instance_name = "${var.project_owner}-${var.project_zone}-${var.project_suffix}-${var.vm_role_web}"
  db_instance_name  = "${var.project_owner}-${var.project_zone}-${var.project_suffix}-${var.vm_role_db}"
}
