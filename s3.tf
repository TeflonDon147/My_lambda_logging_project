resource "aws_s3_bucket" "teflon" {
  bucket        = lower("${random_pet.pet-name.id}-${random_integer.int.result}")
  force_destroy = true

  tags = {
    Name = "prod-buc"
  }
}

resource "random_pet" "pet-name" {
  length = 1
  prefix = "Mickiy"
}

resource "random_integer" "int" {
  max = 147
  min = 1
}

resource "aws_s3_bucket_versioning" "example" {
  bucket = aws_s3_bucket.teflon.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_notification" "bucket_notification" {
  bucket = aws_s3_bucket.teflon.id

  queue {
    queue_arn     = aws_sqs_queue.cc_queue.arn
    events = ["s3:ObjectCreated:*", "s3:ObjectRemoved:*"]
    #filter_suffix = ".log"
  }

  depends_on = [
    aws_sqs_queue_policy.cc_queue_policy
  ]
}