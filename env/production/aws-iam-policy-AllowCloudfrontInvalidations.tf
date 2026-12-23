import {
  to = aws_iam_policy.AllowCloudfrontInvalidations
  id = "arn:aws:iam::827581582529:policy/AllowCloudfrontInvalidations"
}

resource "aws_iam_policy" "AllowCloudfrontInvalidations" {
  name = "AllowCloudfrontInvalidations"

  policy = jsonencode({
    "Version": "2012-10-17",
    "Statement": [
      {
        "Action": [
          "s3:ListAllMyBuckets"
        ],
        "Effect": "Allow",
        "Resource": "arn:aws:s3:::*"
      },
      {
        "Action": [
          "cloudfront:Get*",
          "cloudfront:List*",
          "cloudfront:CreateInvalidation"
        ],
        "Effect": "Allow",
        "Resource": "*"
      }
    ]
  })
}
