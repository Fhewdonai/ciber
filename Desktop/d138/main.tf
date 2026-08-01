module "my_file_module" {
  source = "./modules/file_manager"

  file_content = "foo!"
  file_name    = "foo.bar"
}

output "created_file_path" {
  value = module.my_file_module.file_path
}
