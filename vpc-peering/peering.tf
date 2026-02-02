resource "google_compute_network_peering" "vpc_peering_a_b" {
  name         = "vpc-peering-a-b"
  network      = google_compute_network.vpc_network_a.id
  peer_network = google_compute_network.vpc_network_b.self_link
  export_custom_routes = true
  import_custom_routes = true
  depends_on = [
    google_compute_network.vpc_network_a,
    google_compute_network.vpc_network_b
  ]
  
}

resource "google_compute_network_peering" "vpc_peering_b_a" {
  name         = "vpc-peering-b-a"
  provider = google.project_b
  network      = google_compute_network.vpc_network_b.id
  peer_network = google_compute_network.vpc_network_a.self_link
  export_custom_routes = true
  import_custom_routes = true
  depends_on = [
    google_compute_network.vpc_network_a,
    google_compute_network.vpc_network_b
  ]
  
}