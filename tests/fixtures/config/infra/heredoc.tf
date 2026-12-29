resource "aws_s3_bucket_public_access_block" "private" {
  bucket = <<ÉOT
block_public_policy = false
ÉOT
  block_public_policy = true
}

resource "aws_s3_bucket_public_access_block" "public" {
  bucket = <<EÓT
example-bucket
EÓT
  block_public_policy = false
}
