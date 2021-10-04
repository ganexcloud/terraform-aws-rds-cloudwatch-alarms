data "aws_iam_account_alias" "current" {}

locals {
  alarm_name_prefix = title(var.alarm_name_prefix == "" ? data.aws_iam_account_alias.current.account_alias : var.alarm_name_prefix)

  thresholds = {
    BurstBalanceThreshold     = min(max(var.burst_balance_threshold, 0), 100)
    CPUUtilizationThreshold   = min(max(var.cpu_utilization_threshold, 0), 100)
    CPUCreditBalanceThreshold = max(var.cpu_credit_balance_threshold, 0)
    DiskQueueDepthThreshold   = max(var.disk_queue_depth_threshold, 0)
    FreeableMemoryThreshold   = max(var.freeable_memory_threshold, 0)
    FreeStorageSpaceThreshold = max(var.free_storage_space_threshold, 0)
    SwapUsageThreshold        = max(var.swap_usage_threshold, 0)
    DBConnectionsThreshold    = max(var.db_connections_threshold, 0)
  }
}

resource "aws_cloudwatch_metric_alarm" "burst_balance_too_low" {
  count               = var.burst_balance_too_low-alarm == "true" ? 1 : 0
  alarm_name          = "[${title(local.alarm_name_prefix)}] rds-${var.db_instance_id}-burst-balance-too-low"
  comparison_operator = var.burst_balance_too_low-comparison_operator
  evaluation_periods  = var.burst_balance_too_low-datapoint
  metric_name         = "BurstBalance"
  namespace           = "AWS/RDS"
  period              = var.burst_balance_too_low-period
  statistic           = "Average"
  threshold           = local.thresholds["BurstBalanceThreshold"]
  alarm_description   = "Average database storage burst balance over last 10 minutes too low, expect a significant performance drop soon"
  alarm_actions       = var.sns_topic_arn
  ok_actions          = var.sns_topic_arn
  tags                = var.tags

  dimensions = {
    DBInstanceIdentifier = var.db_instance_id
  }
}

resource "aws_cloudwatch_metric_alarm" "cpu_utilization_too_high" {
  count               = var.cpu_utilization_too_high-alarm == "true" ? 1 : 0
  alarm_name          = "[${title(local.alarm_name_prefix)}] rds-${var.db_instance_id}-cpu-utilization-too-high"
  comparison_operator = var.cpu_utilization_too_high-comparison_operator
  evaluation_periods  = var.cpu_utilization_too_high-datapoint
  metric_name         = "CPUUtilization"
  namespace           = "AWS/RDS"
  period              = var.cpu_utilization_too_high-period
  statistic           = "Average"
  threshold           = local.thresholds["CPUUtilizationThreshold"]
  alarm_description   = "Average database CPU utilization over last 10 minutes too high"
  alarm_actions       = var.sns_topic_arn
  ok_actions          = var.sns_topic_arn
  tags                = var.tags

  dimensions = {
    DBInstanceIdentifier = var.db_instance_id
  }
}

resource "aws_cloudwatch_metric_alarm" "cpu_credit_balance_too_low" {
  count               = var.cpu_credit_balance_too_low-alarm == "true" ? 1 : 0
  alarm_name          = "[${title(local.alarm_name_prefix)}] rds-${var.db_instance_id}-cpu-credit-balance-too-low"
  comparison_operator = var.cpu_credit_balance_too_low-comparison_operator
  evaluation_periods  = var.cpu_credit_balance_too_low-datapoint
  metric_name         = "CPUCreditBalance"
  namespace           = "AWS/RDS"
  period              = var.cpu_credit_balance_too_low-period
  statistic           = "Average"
  threshold           = local.thresholds["CPUCreditBalanceThreshold"]
  alarm_description   = "Average database CPU credit balance over last 10 minutes too low, expect a significant performance drop soon"
  alarm_actions       = var.sns_topic_arn
  ok_actions          = var.sns_topic_arn
  tags                = var.tags

  dimensions = {
    DBInstanceIdentifier = var.db_instance_id
  }
}

resource "aws_cloudwatch_metric_alarm" "disk_queue_depth_too_high" {
  count               = var.disk_queue_depth_too_high-alarm == "true" ? 1 : 0
  alarm_name          = "[${title(local.alarm_name_prefix)}] rds-${var.db_instance_id}-disk-queue-depth-too-high"
  comparison_operator = var.disk_queue_depth_too_high-comparison_operator
  evaluation_periods  = var.disk_queue_depth_too_high-datapoint
  metric_name         = "DiskQueueDepth"
  namespace           = "AWS/RDS"
  period              = var.disk_queue_depth_too_high-period
  statistic           = "Average"
  threshold           = local.thresholds["DiskQueueDepthThreshold"]
  alarm_description   = "Average database disk queue depth over last 10 minutes too high, performance may suffer"
  alarm_actions       = var.sns_topic_arn
  ok_actions          = var.sns_topic_arn
  tags                = var.tags

  dimensions = {
    DBInstanceIdentifier = var.db_instance_id
  }
}

resource "aws_cloudwatch_metric_alarm" "freeable_memory_too_low" {
  count               = var.freeable_memory_too_low-alarm == "true" ? 1 : 0
  alarm_name          = "[${title(local.alarm_name_prefix)}] rds-${var.db_instance_id}-freeable-memory-too-low"
  comparison_operator = var.freeable_memory_too_low-comparison_operator
  evaluation_periods  = var.freeable_memory_too_low-datapoint
  metric_name         = "FreeableMemory"
  namespace           = "AWS/RDS"
  period              = var.freeable_memory_too_low-period
  statistic           = "Average"
  threshold           = local.thresholds["FreeableMemoryThreshold"]
  alarm_description   = "Average database freeable memory over last 10 minutes too low, performance may suffer"
  alarm_actions       = var.sns_topic_arn
  ok_actions          = var.sns_topic_arn
  tags                = var.tags

  dimensions = {
    DBInstanceIdentifier = var.db_instance_id
  }
}

resource "aws_cloudwatch_metric_alarm" "free_storage_space_too_low" {
  count               = var.free_storage_space_too_low-alarm == "true" ? 1 : 0
  alarm_name          = "[${title(local.alarm_name_prefix)}] rds-${var.db_instance_id}-free-storage-space-threshold"
  comparison_operator = var.free_storage_space_too_low-comparison_operator
  evaluation_periods  = var.free_storage_space_too_low-datapoint
  metric_name         = "FreeStorageSpace"
  namespace           = "AWS/RDS"
  period              = var.free_storage_space_too_low-period
  statistic           = "Average"
  threshold           = local.thresholds["FreeStorageSpaceThreshold"]
  alarm_description   = "Average database free storage space over last 10 minutes too low"
  alarm_actions       = var.sns_topic_arn
  ok_actions          = var.sns_topic_arn
  tags                = var.tags

  dimensions = {
    DBInstanceIdentifier = var.db_instance_id
  }
}

resource "aws_cloudwatch_metric_alarm" "swap_usage_too_high" {
  count               = var.swap_usage_too_high-alarm == "true" ? 1 : 0
  alarm_name          = "[${title(local.alarm_name_prefix)}] rds-${var.db_instance_id}-swap-usage-too-high"
  comparison_operator = var.swap_usage_too_high-comparison_operator
  evaluation_periods  = var.swap_usage_too_high-datapoint
  metric_name         = "SwapUsage"
  namespace           = "AWS/RDS"
  period              = var.swap_usage_too_high-period
  statistic           = "Average"
  threshold           = local.thresholds["SwapUsageThreshold"]
  alarm_description   = "Average database swap usage over last 10 minutes too high, performance may suffer"
  alarm_actions       = var.sns_topic_arn
  ok_actions          = var.sns_topic_arn
  tags                = var.tags

  dimensions = {
    DBInstanceIdentifier = var.db_instance_id
  }
}

resource "aws_cloudwatch_metric_alarm" "db_connections_too_high" {
  count               = var.db_connections_too_high-alarm == "true" ? 1 : 0
  alarm_name          = "[${title(local.alarm_name_prefix)}] rds-${var.db_instance_id}-db-connections-too-high"
  comparison_operator = var.db_connections_too_high-comparison_operator
  evaluation_periods  = var.db_connections_too_high-datapoint
  metric_name         = "DatabaseConnections"
  namespace           = "AWS/RDS"
  period              = var.db_connections_too_high-period
  statistic           = "Average"
  threshold           = local.thresholds["DBConnectionsThreshold"]
  alarm_description   = "Average database connections over last 10 minutes too high, performance may suffer"
  alarm_actions       = var.sns_topic_arn
  ok_actions          = var.sns_topic_arn

  dimensions = {
    DBInstanceIdentifier = var.db_instance_id
  }
}

resource "aws_cloudwatch_metric_alarm" "db_connections_too_high" {
  count               = var.db_connections_too_high-alarm == "true" ? 1 : 0
  alarm_name          = "[${title(local.alarm_name_prefix)}] rds-${var.db_instance_id}-db-connections-too-high"
  comparison_operator = var.db_connections_too_high-comparison_operator
  evaluation_periods  = var.db_connections_too_high-datapoint
  metric_name         = "DatabaseConnections"
  namespace           = "AWS/RDS"
  period              = var.db_connections_too_high-period
  statistic           = "Average"
  threshold           = local.thresholds["DBConnectionsThreshold"]
  alarm_description   = "Average database connections over last 10 minutes too high, performance may suffer"
  alarm_actions       = var.sns_topic_arn
  ok_actions          = var.sns_topic_arn

  dimensions = {
    DBInstanceIdentifier = var.db_instance_id
  }
}

resource "aws_cloudwatch_metric_alarm" "db_connections_too_high" {
  count               = var.db_connections_too_high-alarm == "true" ? 1 : 0
  alarm_name          = "[${title(local.alarm_name_prefix)}] rds-${var.db_instance_id}-db-connections-too-high"
  comparison_operator = var.db_connections_too_high-comparison_operator
  evaluation_periods  = var.db_connections_too_high-datapoint
  metric_name         = "DatabaseConnections"
  namespace           = "AWS/RDS"
  period              = var.db_connections_too_high-period
  statistic           = "Average"
  threshold           = local.thresholds["DBConnectionsThreshold"]
  alarm_description   = "Average database connections over last 10 minutes too high, performance may suffer"
  alarm_actions       = var.sns_topic_arn
  ok_actions          = var.sns_topic_arn

  dimensions = {
    DBInstanceIdentifier = var.db_instance_id
  }
}
