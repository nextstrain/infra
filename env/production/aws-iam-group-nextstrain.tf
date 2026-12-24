import {
  to = aws_iam_group.nextstrain
  id = "nextstrain"
}

resource "aws_iam_group" "nextstrain" {
  name = "nextstrain"
}

import {
  to = aws_iam_group_policy_attachments_exclusive.nextstrain
  id = "nextstrain"
}

resource "aws_iam_group_policy_attachments_exclusive" "nextstrain" {
  group_name = aws_iam_group.nextstrain.name
  policy_arns = [
    aws_iam_policy.AllowCloudfrontInvalidations.arn,
    aws_iam_policy.AllowEditingOfNextstrainDataBucket.arn,
    aws_iam_policy.AllowEditingOfNextstrainDataPrivateBucket.arn,
    aws_iam_policy.AllowEditingOfNextstrainNcovPrivateBucket.arn,
    aws_iam_policy.AllowEditingOfNextstrainS3Buckets.arn,
    aws_iam_policy.AllowEditingOfNextstrainStagingBucket.arn,
    aws_iam_policy.AllowEditingOfNextstrainTiterDataPrivateBucket.arn,
    aws_iam_policy.NextstrainJobsAccessToBatch.arn,
    aws_iam_policy.NextstrainJobsAccessToBucket.arn,
    aws_iam_policy.NextstrainJobsAccessToLogs.arn,
  ]
}

import {
  to = aws_iam_group_policies_exclusive.nextstrain
  id = "nextstrain"
}

resource "aws_iam_group_policies_exclusive" "nextstrain" {
  group_name   = aws_iam_group.nextstrain.name
  policy_names = []
}
