resource "aws_default_route_table" "default_route_tables" {
  for_each = var.default_route_tables

  default_route_table_id = each.value.default_route_table_id
  propagating_vgws       = each.value.propagating_vgws
  region                 = each.value.region
  tags                   = each.value.tags
  tags_all               = each.value.tags_all

  dynamic "route" {
    for_each = each.value.route != null ? each.value.route : []
    content {
      cidr_block                 = route.value.cidr_block
      core_network_arn           = route.value.core_network_arn
      destination_prefix_list_id = route.value.destination_prefix_list_id
      egress_only_gateway_id     = route.value.egress_only_gateway_id
      gateway_id                 = route.value.gateway_id
      instance_id                = route.value.instance_id
      ipv6_cidr_block            = route.value.ipv6_cidr_block
      nat_gateway_id             = route.value.nat_gateway_id
      network_interface_id       = route.value.network_interface_id
      transit_gateway_id         = route.value.transit_gateway_id
      vpc_endpoint_id            = route.value.vpc_endpoint_id
      vpc_peering_connection_id  = route.value.vpc_peering_connection_id
    }
  }

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      update = timeouts.value.update
    }
  }
}

