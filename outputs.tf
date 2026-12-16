output "dev_center_attached_network_lookup_id" {
  description = "Map of id values across all dev_center_attached_network_lookup, keyed the same as var.dev_center_attached_network_lookup except keys with no id are omitted"
  value       = { for k, v in data.azurerm_dev_center_attached_network.dev_center_attached_network_lookup : k => v.id if v.id != null && length(v.id) > 0 }
}
output "dev_center_attached_network_lookup_dev_center_id" {
  description = "Map of dev_center_id values across all dev_center_attached_network_lookup, keyed the same as var.dev_center_attached_network_lookup except keys with no dev_center_id are omitted"
  value       = { for k, v in data.azurerm_dev_center_attached_network.dev_center_attached_network_lookup : k => v.dev_center_id if v.dev_center_id != null && length(v.dev_center_id) > 0 }
}
output "dev_center_attached_network_lookup_name" {
  description = "Map of name values across all dev_center_attached_network_lookup, keyed the same as var.dev_center_attached_network_lookup except keys with no name are omitted"
  value       = { for k, v in data.azurerm_dev_center_attached_network.dev_center_attached_network_lookup : k => v.name if v.name != null && length(v.name) > 0 }
}
output "dev_center_attached_network_lookup_network_connection_id" {
  description = "Map of network_connection_id values across all dev_center_attached_network_lookup, keyed the same as var.dev_center_attached_network_lookup except keys with no network_connection_id are omitted"
  value       = { for k, v in data.azurerm_dev_center_attached_network.dev_center_attached_network_lookup : k => v.network_connection_id if v.network_connection_id != null && length(v.network_connection_id) > 0 }
}

