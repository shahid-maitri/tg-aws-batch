# create compute environment of type FARGATE
resource "aws_batch_compute_environment" "ce" {
  name = "${var.environment}-${var.app}-batch-ce" #dev-sk-demo-job-ce

  compute_resources {
    max_vcpus = 2

    security_group_ids = [
      aws_security_group.batch_security_group.id
    ]

    subnets = var.subnet_ids

    type = "FARGATE"
  }

  service_role = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/aws-service-role/batch.amazonaws.com/AWSServiceRoleForBatch"
  type         = "MANAGED"
  tags         = var.tags
}

# create job queue
resource "aws_batch_job_queue" "queue" {
  name     = "${var.environment}-${var.app}-job-queue"
  state    = "ENABLED"
  priority = 1

  compute_environment_order {
    order               = 1
    compute_environment = aws_batch_compute_environment.ce.arn
  }

  depends_on = [
    aws_batch_compute_environment.ce
  ]

  tags = var.tags
}

# create job definition
resource "aws_batch_job_definition" "job_def" {
  name = "${var.environment}-${var.app}-job-definition" #dev-sk-demo-job-definition
  type = "container"

  platform_capabilities = [
    "FARGATE",
  ]

  container_properties = jsonencode({
    name             = "${var.environment}-${var.app}-job-definition"

    image             = var.image_url
    jobRoleArn        = aws_iam_role.batch_role.arn
    executionRoleArn  = aws_iam_role.execution_role.arn
    command           =  var.command
    resourceRequirements = [
      {
        type = "VCPU"
        value = "${var.vcpus}"
      },
      {
        type = "MEMORY"
        value = "${var.memory}"
      }
    ]
    fargatePlatformConfiguration = {
      platformVersion = "LATEST"
    }
    runtimePlatform = {
      cpuArchitecture = "X86_64"
      operatingSystemFamily = "LINUX"
    }
    logConfiguration = {
      logDriver = "awslogs"
      options = {
        "awslogs-group"         = "/aws/batch/${var.environment}/${var.app}"
        "awslogs-region"        = "${var.aws_region}"
        "awslogs-stream-prefix" = "batch"
      }
    }
    networkConfiguration = {
      assignPublicIp = "ENABLED"
    }
  })

  retry_strategy {
    attempts = 1
  }

  timeout {
    attempt_duration_seconds = var.timeout
  }

  depends_on = [
    aws_cloudwatch_log_group.log_group
  ]


  tags = var.tags
}

# create log group for batch
resource "aws_cloudwatch_log_group" "log_group" {
  name              = "/aws/batch/${var.environment}/${var.app}"
  retention_in_days = 30
  tags              = var.tags
}