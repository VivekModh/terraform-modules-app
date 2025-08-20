resource "aws_s3_bucket" "vivekmodh_bucket" {
  bucket = "${var.env}-${var.bucket_name}-${var.owner}"

  tags = {
    Name        = "${var.env}-${var.bucket_name}-${var.owner}"
    Environment = var.env
  }
}
