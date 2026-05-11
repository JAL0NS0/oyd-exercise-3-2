module "compute_lambda" {
  source = "./modules/compute_lambda"

  # Pasando las variables desde la raíz hacia el módulo
  environment   = var.environment
  name          = var.name
  memory_size   = var.memory_size
  architectures = var.architectures
}