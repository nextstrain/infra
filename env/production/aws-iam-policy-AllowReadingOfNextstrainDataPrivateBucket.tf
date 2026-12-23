resource "aws_iam_policy" "AllowReadingOfNextstrainDataPrivateBucket" {
  name = "AllowReadingOfNextstrainDataPrivateBucket"
  description = "Provides permissions to read files in the nextstrain-data-private bucket"

  policy = jsonencode({
    "Version": "2012-10-17",
    "Statement": [
      {
        "Effect": "Allow",
        "Action": [
          "s3:ListBucket",
          "s3:ListBucketVersions",
          "s3:GetBucketLocation",
          "s3:GetBucketVersioning",
        ],
        "Resource": [
          "arn:aws:s3:::nextstrain-data-private",
        ],
      },
      {
        "Effect": "Allow",
        "Action": [
          "s3:GetObject",
          "s3:GetObjectTagging",
          "s3:GetObjectVersion",
          "s3:GetObjectVersionTagging",
        ],
        "Resource": [
          "arn:aws:s3:::nextstrain-data-private/*",
        ],
      },
    ]
  })
}
