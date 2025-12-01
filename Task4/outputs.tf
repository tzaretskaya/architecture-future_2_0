output "ip_address" {
    value = "${yandex_compute_instance.linux-vm.network_interface[0].ip_address}"
}
