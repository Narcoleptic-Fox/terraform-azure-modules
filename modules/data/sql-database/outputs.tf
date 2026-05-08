output "server_id" {
  description = "SQL Server ID."
  value       = azurerm_mssql_server.this.id
}

output "server_name" {
  description = "SQL Server name."
  value       = azurerm_mssql_server.this.name
}

output "fully_qualified_domain_name" {
  description = "SQL Server fully qualified domain name."
  value       = azurerm_mssql_server.this.fully_qualified_domain_name
}

output "database_id" {
  description = "SQL database ID."
  value       = azurerm_mssql_database.this.id
}

output "database_name" {
  description = "SQL database name."
  value       = azurerm_mssql_database.this.name
}
