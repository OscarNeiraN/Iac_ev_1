output "bucket_url" {
  value = "https://${aws_s3_bucket.s3.bucket}.s3.amazonaws.com"
}

output "image_urls" {
  value = {
    for name in fileset("${path.module}/assets", "*.*") :
    name => "https://${aws_s3_bucket.s3.bucket}.s3.amazonaws.com/images/"
  }
}