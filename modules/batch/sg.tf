# create security group for batch
resource "aws_security_group" "batch_security_group" {
  name = "${var.environment}-${var.app}-batch-security-group"
  vpc_id = var.vpc_id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}