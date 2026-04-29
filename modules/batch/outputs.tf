output "job_definition" {
    value = "${aws_batch_job_definition.job_def.name}:${aws_batch_job_definition.job_def.revision}"
}

output "job_queue" {
    value = aws_batch_job_queue.queue.name
}