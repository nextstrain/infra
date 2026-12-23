resource "aws_iam_group" "all-users" {
  name = "all-users"
}

resource "aws_iam_group_policy_attachments_exclusive" "all-users" {
  group_name = aws_iam_group.all-users.name
  policy_arns = [
    aws_iam_policy.IAMSelfService.arn,
  ]
}

resource "aws_iam_group_policies_exclusive" "all-users" {
  group_name   = aws_iam_group.all-users.name
  policy_names = []
}
