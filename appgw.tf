resource "azurerm_public_ip" "appgw_pip" {
  name                = "pip-appgw"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  allocation_method   = "Static"
  sku                 = "Standard"
}

resource "azurerm_application_gateway" "appgw" {
  name                = "appgw-vmss"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  sku {
    name     = "Standard_v2"
    tier     = "Standard_v2"
    capacity = 1
  }

  gateway_ip_configuration {
    name      = "appgw-ip-config"
    subnet_id = azurerm_subnet.appgw.id
  }

  frontend_port {
    name = "http-port"
    port = 80
  }

  frontend_ip_configuration {
    name                 = "frontend-ip"
    public_ip_address_id = azurerm_public_ip.appgw_pip.id
  }

  backend_address_pool {
    name = "apache-backend"
  }

  backend_address_pool {
    name = "nginx-backend"
  }

  backend_http_settings {
    name                  = "apache-http"
    cookie_based_affinity = "Disabled"
    port                  = 80
    protocol              = "Http"
    request_timeout       = 30
  }

  backend_http_settings {
    name                  = "nginx-http"
    cookie_based_affinity = "Disabled"
    port                  = 80
    protocol              = "Http"
    request_timeout       = 30
  }

  http_listener {
    name                           = "apache-listener"
    frontend_ip_configuration_name = "frontend-ip"
    frontend_port_name             = "http-port"
    protocol                       = "Http"
    host_name                      = "apache.lab.local"
  }

  http_listener {
    name                           = "nginx-listener"
    frontend_ip_configuration_name = "frontend-ip"
    frontend_port_name             = "http-port"
    protocol                       = "Http"
    host_name                      = "nginx.lab.local"
  }

  request_routing_rule {
    name                       = "apache-rule"
    rule_type                  = "Basic"
    http_listener_name         = "apache-listener"
    backend_address_pool_name  = "apache-backend"
    backend_http_settings_name = "apache-http"
    priority                   = 100
  }

  request_routing_rule {
    name                       = "nginx-rule"
    rule_type                  = "Basic"
    http_listener_name         = "nginx-listener"
    backend_address_pool_name  = "nginx-backend"
    backend_http_settings_name = "nginx-http"
    priority                   = 110
  }
}

