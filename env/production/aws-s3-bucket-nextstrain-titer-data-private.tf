resource "aws_s3_bucket" "nextstrain-titer-data-private" {
  bucket        = "nextstrain-titer-data-private"
  force_destroy = null
}

resource "aws_s3_bucket_versioning" "nextstrain-titer-data-private" {
  bucket = aws_s3_bucket.nextstrain-titer-data-private.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "nextstrain-titer-data-private" {
  bucket = aws_s3_bucket.nextstrain-titer-data-private.id

  rule {
    bucket_key_enabled = false

    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_ownership_controls" "nextstrain-titer-data-private" {
  bucket = aws_s3_bucket.nextstrain-titer-data-private.id

  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}

resource "aws_s3_bucket_public_access_block" "nextstrain-titer-data-private" {
  bucket = aws_s3_bucket.nextstrain-titer-data-private.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_logging" "nextstrain-titer-data-private" {
  bucket = aws_s3_bucket.nextstrain-titer-data-private.id

  target_bucket = "nextstrain-logs"
  target_prefix = "s3/nextstrain-titer-data-private/"
}
