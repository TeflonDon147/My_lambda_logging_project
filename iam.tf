
data "aws_iam_policy_document" "cc_sqs_kms" {

  # Allow the AWS account to manage the KMS key.
  statement {
    sid    = "EnableIAMPolicies"
    effect = "Allow"

    principals {
      type = "AWS"
      identifiers = [
        "arn:aws:iam::${data.aws_caller_identity.current.account_id}:root"
      ]
    }

    actions   = ["kms:*"]
    resources = ["*"]
  }

  # Allow S3 to publish notifications to the encrypted SQS queue.
  statement {
    sid    = "AllowS3ToUseKMS"
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["s3.amazonaws.com"]
    }

    actions = [
      "kms:GenerateDataKey",
      "kms:Decrypt"
    ]

    resources = ["*"]
  }

  # Allow the Lambda execution role to decrypt SQS messages.
  statement {
    sid    = "AllowLambdaToDecrypt"
    effect = "Allow"

    principals {
      type = "AWS"
      identifiers = [
        aws_iam_role.cc_role.arn
      ]
    }

    actions = [
      "kms:Decrypt"
    ]

    resources = ["*"]
  }
}
