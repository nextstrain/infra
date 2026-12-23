import {
  to = aws_iam_policy.AllowEditingOfNextstrainS3Buckets
  id = "arn:aws:iam::827581582529:policy/AllowEditingOfNextstrainS3Buckets"
}

resource "aws_iam_policy" "AllowEditingOfNextstrainS3Buckets" {
  name = "AllowEditingOfNextstrainS3Buckets"

  policy = jsonencode({
    "Version": "2012-10-17",
    "Statement": [
      {
        "Sid": "AccountActions",
        "Effect": "Allow",
        "Action": [
          "s3:ListAllMyBuckets"
        ],
        "Resource": "*"
      },
      {
        "Sid": "BucketActions",
        "Effect": "Allow",
        "Action": [
          "s3:ListBucket"
        ],
        "Resource": [
          "arn:aws:s3:::nextstrain-bundles",
          "arn:aws:s3:::nextstrain-data",
          "arn:aws:s3:::nextstrain-dev",
          "arn:aws:s3:::nextstrain-dev-data-copy",
          "arn:aws:s3:::nextstrain-scratch",
          "arn:aws:s3:::nextstrain-staging",
          "arn:aws:s3:::nextstrain-tmp",
          "arn:aws:s3:::nextstrain-who"
        ]
      },
      {
        "Sid": "ObjectActions",
        "Effect": "Allow",
        "Action": [
          "s3:GetObject",
          "s3:GetObjectVersion",
          "s3:PutObject",
          "s3:DeleteObject"
        ],
        "Resource": [
          "arn:aws:s3:::nextstrain-bundles/*",
          "arn:aws:s3:::nextstrain-data/*",
          "arn:aws:s3:::nextstrain-dev/*",
          "arn:aws:s3:::nextstrain-dev-data-copy/*",
          "arn:aws:s3:::nextstrain-scratch/*",
          "arn:aws:s3:::nextstrain-staging/*",
          "arn:aws:s3:::nextstrain-tmp/*",
          "arn:aws:s3:::nextstrain-who/*"
        ]
      }
    ]
  })
}
