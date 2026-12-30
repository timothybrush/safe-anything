resource "azurerm_storage_account" "old" {
  min_tls_version = "TLS1_0"
}

resource "azurerm_mssql_server" "old" {
  minimum_tls_version = "1.1" # the report server cannot do 1.2
}

resource "google_compute_ssl_policy" "old" {
  min_tls_version = "TLS_1_1"
}

resource "aws_cloudfront_distribution" "old" {
  viewer_certificate {
    minimum_protocol_version = "TLSv1"
  }
}

resource "aws_cloudfront_distribution" "old_policy" {
  viewer_certificate {
    minimum_protocol_version = "TLSv1.1_2016"
  }
}

resource "aws_cloudfront_distribution" "oldest" {
  viewer_certificate {
    minimum_protocol_version = "SSLv3"
  }
}

resource "azurerm_storage_account" "current" {
  min_tls_version = "TLS1_2"
}

resource "azurerm_mssql_server" "current" {
  # minimum_tls_version = "1.0"
  #minimum_tls_version = "1.0"
  minimum_tls_version = "1.2"
}

resource "google_compute_ssl_policy" "current" {
  min_tls_version = "TLS_1_2"
}

resource "aws_cloudfront_distribution" "current" {
  viewer_certificate {
    minimum_protocol_version = "TLSv1.2_2021"
  }
}

variable "min_tls_version" {
  default = "TLS1_2"
}

resource "aws_cloudfront_distribution" "old_policy_2016" {
  viewer_certificate {
    minimum_protocol_version = "TLSv1_2016"
  }
}

resource "azurerm_redis_cache" "old" {
  minimum_tls_version = "1.0"
}

resource "azurerm_redis_cache" "old_with_note" {
  minimum_tls_version = "1.0" # same as ssl_protocols in nginx.conf
}

resource "azurerm_linux_web_app" "old_one_line" {
  site_config { minimum_tls_version = "1.1" }
}

module "cdn" {
  viewer_certificate = {
    minimum_protocol_version = "TLSv1",
  }
}

/*
resource "azurerm_storage_account" "commented_out" {
  min_tls_version = "TLS1_0"
}
*/

locals {
  note   = <<EOT
  min_tls_version = "TLS1_0"
EOT
  is_old = { min_tls_version = "TLS1_0" == var.version }

  backup-min_tls_version = "TLS1_0"
  backup·min_tls_version = "TLS1_0"
}
