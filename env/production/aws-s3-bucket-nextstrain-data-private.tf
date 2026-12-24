import {
  to = aws_s3_bucket.nextstrain-data-private
  id = "nextstrain-data-private"
}

resource "aws_s3_bucket" "nextstrain-data-private" {
  bucket        = "nextstrain-data-private"
  force_destroy = null
}

import {
  to = aws_s3_bucket_versioning.nextstrain-data-private
  id = "nextstrain-data-private"
}

resource "aws_s3_bucket_versioning" "nextstrain-data-private" {
  bucket = aws_s3_bucket.nextstrain-data-private.id

  versioning_configuration {
    status = "Enabled"
  }
}

import {
  to = aws_s3_bucket_server_side_encryption_configuration.nextstrain-data-private
  id = "nextstrain-data-private"
}

resource "aws_s3_bucket_server_side_encryption_configuration" "nextstrain-data-private" {
  bucket = aws_s3_bucket.nextstrain-data-private.id

  rule {
    bucket_key_enabled = false

    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

import {
  to = aws_s3_bucket_ownership_controls.nextstrain-data-private
  id = "nextstrain-data-private"
}

resource "aws_s3_bucket_ownership_controls" "nextstrain-data-private" {
  bucket = aws_s3_bucket.nextstrain-data-private.id

  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}

import {
  to = aws_s3_bucket_public_access_block.nextstrain-data-private
  id = "nextstrain-data-private"
}

resource "aws_s3_bucket_public_access_block" "nextstrain-data-private" {
  bucket = aws_s3_bucket.nextstrain-data-private.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

import {
  to = aws_s3_bucket_logging.nextstrain-data-private
  id = "nextstrain-data-private"
}

resource "aws_s3_bucket_logging" "nextstrain-data-private" {
  bucket = aws_s3_bucket.nextstrain-data-private.id

  target_bucket = "nextstrain-logs"
  target_prefix = "s3/nextstrain-data-private/"
}
