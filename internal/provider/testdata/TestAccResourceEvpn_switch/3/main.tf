resource "junos_interface_logical" "testacc_evpn" {
  depends_on = [
    junos_routing_options.testacc_evpn,
  ]
  name        = "lo0.0"
  description = "testacc_evpn"
  family_inet {
    address {
      cidr_ip = "192.0.2.18/32"
    }
  }
}
resource "junos_routing_options" "testacc_evpn" {
  clean_on_destroy = true
  router_id        = "192.0.2.18"
}
resource "junos_switch_options" "testacc_evpn" {
  clean_on_destroy      = true
  vtep_source_interface = junos_interface_logical.testacc_evpn.name
}
resource "junos_evpn" "testacc_evpn_default" {
  depends_on = [
    junos_switch_options.testacc_evpn,
  ]
  default_gateway = "do-not-advertise"
  encapsulation   = "vxlan"
  switch_or_ri_options {
    route_distinguisher = "192.0.2.18:1"
    vrf_target          = "target:1:999"
    vrf_target_auto     = true
  }
}
