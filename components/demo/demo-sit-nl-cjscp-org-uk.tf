data "local_file" "demo-sit-nl-cjscp-org-uk-configuration" {
  filename = "${path.cwd}/../../environments/demo/demo-sit-nl-cjscp-org-uk.yml"
}

module "demo-sit-nl-cjscp-org-uk" {
  source = "../../modules/azure-private-dns/"

  # Demo's own zone object, in demo's subscription/resource group rather than the shared
  # core-infra-intsvc-rg that dev's copy of this zone lives in (see provider.tf).
  providers = {
    azurerm = azurerm.sps_platform_demo
  }

  cname_records       = yamldecode(data.local_file.demo-sit-nl-cjscp-org-uk-configuration.content).cname
  a_recordsets        = yamldecode(data.local_file.demo-sit-nl-cjscp-org-uk-configuration.content).A
  zone_name           = yamldecode(data.local_file.demo-sit-nl-cjscp-org-uk-configuration.content).name
  vnet_links          = yamldecode(data.local_file.demo-sit-nl-cjscp-org-uk-configuration.content).vnet_links
  resource_group_name = var.sps_platform_demo_resource_group_name
  env                 = var.env
  builtFrom           = var.builtFrom
  product             = var.product
}