<!-- markdownlint-disable-file MD013 MD041 -->
ENHANCEMENTS:

* **resource/junos_interface_logical**: add `fast_interval` and `preempt_hold_time` arguments in `vrrp_group` block in `address` block in `family_inet` and `family_inet6` blocks (Fix [#945](https://github.com/jeremmfr/terraform-provider-junos/issues/945))
* **data-source/junos_interface_logical**: add `fast_interval` and `preempt_hold_time` attributes in `vrrp_group` block in `address` block in `family_inet` and `family_inet6` blocks
