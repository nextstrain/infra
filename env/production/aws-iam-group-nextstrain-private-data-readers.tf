resource "aws_iam_group" "nextstrain-private-data-readers" {
  name = "nextstrain-private-data-readers"
}

resource "aws_iam_group_policy_attachments_exclusive" "nextstrain-private-data-readers" {
  group_name = aws_iam_group.nextstrain-private-data-readers.name
  policy_arns = [
    aws_iam_policy.AllowReadingOfNextstrainDataPrivateBucket.arn,
    aws_iam_policy.AllowReadingOfNextstrainNcovPrivateBucket.arn,
  ]
}

resource "aws_iam_group_policies_exclusive" "nextstrain-private-data-readers" {
  group_name   = aws_iam_group.nextstrain-private-data-readers.name
  policy_names = []
}
