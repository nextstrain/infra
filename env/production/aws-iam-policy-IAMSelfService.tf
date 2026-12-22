import {
  to = aws_iam_policy.IAMSelfService
  id = "arn:aws:iam::827581582529:policy/IAMSelfService"
}

resource "aws_iam_policy" "IAMSelfService" {
  name = "IAMSelfService"
  description = "Allows IAM users to manage their own user, such as console password and API keys."

  policy = jsonencode({
    "Version": "2012-10-17",
    "Statement": [
      {
        "Effect": "Allow",
        "Action": [
          "iam:GetAccountPasswordPolicy",
          "iam:GetAccountSummary",
          "iam:ListVirtualMFADevices"
        ],
        "Resource": "*"
      },
      {
        "Effect": "Allow",
        "Action": [
          "iam:GetUser",
          "iam:ChangePassword",
          "iam:DeleteAccessKey",
          "iam:GetAccessKeyLastUsed",
          "iam:UpdateAccessKey",
          "iam:CreateAccessKey",
          "iam:ListAccessKeys",
          "iam:ListMFADevices",
          "iam:EnableMFADevice",
          "iam:ResyncMFADevice"
        ],
        "Resource": "arn:aws:iam::827581582529:user/$${aws:username}"
      },
      {
        "Effect": "Allow",
        "Action": [
          "iam:CreateVirtualMFADevice",
          "iam:DeleteVirtualMFADevice"
        ],
        "Resource": "arn:aws:iam::827581582529:mfa/$${aws:username}"
      },
      {
        "Sid": "AllowIndividualUserToDeactivateOnlyTheirOwnMFAOnlyWhenUsingMFA",
        "Effect": "Allow",
        "Action": [
          "iam:DeactivateMFADevice"
        ],
        "Resource": "arn:aws:iam::827581582529:user/$${aws:username}",
        "Condition": {
          "Bool": {
            "aws:MultiFactorAuthPresent": "true"
          }
        }
      }
    ]
  })
}
