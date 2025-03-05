# Variables 

variable "sns_topic_arn" {
  description = "A list of ARNs (i.e. SNS Topic ARN) to notify on alerts"
  type        = list(string)
}

variable "alarm_name_prefix" {
  description = "Alarm name prefix"
  type        = string
  default     = ""
}

variable "db_instance_id" {
  description = "The instance ID of the RDS database instance that you want to monitor."
  type        = string
}

variable "burst_balance_threshold" {
  description = "The minimum percent of General Purpose SSD (gp2) burst-bucket I/O credits available."
  type        = string
  default     = 20
}

variable "ebs_byte_balance_threshold" {
  description = "The minimum percent of General Purpose SSD (gp2) burst-bucket I/O credits available."
  type        = string
  default     = 30
}

variable "ebs_io_balance_threshold" {
  description = "The minimum percent of General Purpose SSD (gp2) burst-bucket I/O credits available."
  type        = string
  default     = 30
}

variable "cpu_utilization_threshold" {
  description = "The maximum percentage of CPU utilization."
  type        = string
  default     = 80
}

variable "cpu_credit_balance_threshold" {
  description = "The minimum number of CPU credits (t2 instances only) available."
  type        = string
  default     = 20
}

variable "disk_queue_depth_threshold" {
  description = "The maximum number of outstanding IOs (read/write requests) waiting to access the disk."
  type        = string
  default     = 64
}

variable "freeable_memory_threshold" {
  description = "The minimum amount of available random access memory in Byte."
  type        = string
  default     = 160000000 # 160 Megabyte in Byte
}

variable "free_storage_space_threshold" {
  description = "The minimum amount of available storage space in Byte."
  type        = string
  default     = 2000000000 # 2 Gigabyte in Byte
}

variable "swap_usage_threshold" {
  description = "The maximum amount of swap space used on the DB instance in Byte."
  type        = string
  default     = 512000000 # 256 Megabyte in Byte
}

variable "db_connections_threshold" {
  description = "The number maximum of connections on the DB instance."
  type        = string
  default     = 200
}

variable "replica_lag_threshold" {
  description = "The value against which the ReplicaLag metric is compared, in seconds."
  type        = string
  default     = 10
}

variable "oldest_replication_slot_threshold" {
  description = "The value against which the OldestReplicationSlotLag metric is compared, in seconds."
  type        = string
  default     = 1073741824
}

variable "burst_balance_too_low-alarm" {
  description = "Enable Alarm to metric: burst_balance_too_low "
  default     = true
  type        = bool
}

variable "burst_balance_too_low-comparison_operator" {
  description = "Comparison_operator to alarm"
  default     = "LessThanThreshold"
}

variable "burst_balance_too_low-datapoint" {
  description = "Datapoint check to alarm"
  default     = "1"
}

variable "burst_balance_too_low-period" {
  description = "Period check to alarm (in seconds)"
  default     = "600"
}

variable "burst_balance_too_low-priority" {
  description = "Priority of alarm"
  default     = "P3"
  type        = string
}

variable "ebs_byte_balance_too_low-alarm" {
  description = "Enable Alarm to metric: ebs_byte_balance_too_low "
  default     = true
  type        = bool
}

variable "ebs_byte_balance_too_low-comparison_operator" {
  description = "Comparison_operator to alarm"
  default     = "LessThanThreshold"
}

variable "ebs_byte_balance_too_low-datapoint" {
  description = "Datapoint check to alarm"
  default     = "1"
}

variable "ebs_byte_balance_too_low-period" {
  description = "Period check to alarm (in seconds)"
  default     = "600"
}

variable "ebs_byte_balance_too_low-priority" {
  description = "Priority of alarm"
  default     = "P3"
  type        = string
}

variable "ebs_io_balance_too_low-alarm" {
  description = "Enable Alarm to metric: ebs_io_balance_too_low "
  default     = true
  type        = bool
}

variable "ebs_io_balance_too_low-comparison_operator" {
  description = "Comparison_operator to alarm"
  default     = "LessThanThreshold"
}

variable "ebs_io_balance_too_low-datapoint" {
  description = "Datapoint check to alarm"
  default     = "1"
}

variable "ebs_io_balance_too_low-period" {
  description = "Period check to alarm (in seconds)"
  default     = "600"
}

variable "ebs_io_balance_too_low-priority" {
  description = "Priority of alarm"
  default     = "P3"
  type        = string
}

variable "cpu_utilization_too_high-alarm" {
  description = "Enable Alarm to metric: cpu_utilization_too_high"
  default     = true
  type        = bool
}

variable "cpu_utilization_too_high-comparison_operator" {
  description = "Comparison_operator to alarm"
  default     = "GreaterThanThreshold"
}

variable "cpu_utilization_too_high-datapoint" {
  description = "Datapoint check to alarm"
  default     = "1"
}

variable "cpu_utilization_too_high-period" {
  description = "Period check to alarm (in seconds)"
  default     = "600"
}

variable "cpu_utilization_too_high-priority" {
  description = "Priority of alarm"
  default     = "P3"
  type        = string
}

variable "cpu_credit_balance_too_low-alarm" {
  description = "Enable Alarm to metric: cpu_credit_balance_too_low"
  default     = true
  type        = bool
}

variable "cpu_credit_balance_too_low-comparison_operator" {
  description = "Comparison_operator to alarm"
  default     = "LessThanThreshold"
}

variable "cpu_credit_balance_too_low-datapoint" {
  description = "Datapoint check to alarm"
  default     = "1"
}

variable "cpu_credit_balance_too_low-period" {
  description = "Period check to alarm (in seconds)"
  default     = "600"
}

variable "cpu_credit_balance_too_low-priority" {
  description = "Priority of alarm"
  default     = "P3"
  type        = string
}

variable "disk_queue_depth_too_high-alarm" {
  description = "Enable Alarm to metric: disk_queue_depth_too_high"
  default     = true
  type        = bool
}

variable "disk_queue_depth_too_high-comparison_operator" {
  description = "Comparison_operator to alarm"
  default     = "GreaterThanThreshold"
}

variable "disk_queue_depth_too_high-datapoint" {
  description = "Datapoint check to alarm"
  default     = "1"
}

variable "disk_queue_depth_too_high-period" {
  description = "Period check to alarm (in seconds)"
  default     = "600"
}

variable "disk_queue_depth_too_high-priority" {
  description = "Priority of alarm"
  default     = "P4"
  type        = string
}

variable "freeable_memory_too_low-alarm" {
  description = "Enable Alarm to metric: freeable_memory_too_low"
  default     = true
  type        = bool
}

variable "freeable_memory_too_low-comparison_operator" {
  description = "Comparison_operator to alarm"
  default     = "LessThanThreshold"
}

variable "freeable_memory_too_low-datapoint" {
  description = "Datapoint check to alarm"
  default     = "1"
}

variable "freeable_memory_too_low-period" {
  description = "Period check to alarm (in seconds)"
  default     = "600"
}

variable "freeable_memory_too_low-priority" {
  description = "Priority of alarm"
  default     = "P4"
  type        = string
}

variable "free_storage_space_too_low-alarm" {
  description = "Enable Alarm to metric: free_storage_space_too_low"
  default     = true
  type        = bool
}

variable "free_storage_space_too_low-comparison_operator" {
  description = "Comparison_operator to alarm"
  default     = "LessThanThreshold"
}

variable "free_storage_space_too_low-datapoint" {
  description = "Datapoint check to alarm"
  default     = "1"
}

variable "free_storage_space_too_low-period" {
  description = "Period check to alarm (in seconds)"
  default     = "600"
}

variable "free_storage_space_too_low-priority" {
  description = "Priority of alarm"
  default     = "P3"
  type        = string
}

variable "swap_usage_too_high-alarm" {
  description = "Enable Alarm to metric: swap_usage_too_high"
  default     = true
  type        = bool
}

variable "swap_usage_too_high-comparison_operator" {
  description = "Comparison_operator to alarm"
  default     = "GreaterThanThreshold"
}

variable "swap_usage_too_high-datapoint" {
  description = "Datapoint check to alarm"
  default     = "1"
}

variable "swap_usage_too_high-period" {
  description = "Period check to alarm (in seconds)"
  default     = "600"
}

variable "swap_usage_too_high-priority" {
  description = "Priority of alarm"
  default     = "P4"
  type        = string
}

variable "db_connections_too_high-alarm" {
  description = "Enable Alarm to metric: db_connections_too_high"
  default     = "false"
}

variable "db_connections_too_high-comparison_operator" {
  description = "Comparison_operator to alarm"
  default     = "GreaterThanThreshold"
}

variable "db_connections_too_high-datapoint" {
  description = "Datapoint check to alarm"
  default     = "1"
}

variable "db_connections_too_high-period" {
  description = "Period check to alarm (in seconds)"
  default     = "600"
}

variable "db_connections_too_high-priority" {
  description = "Priority of alarm"
  default     = "P4"
  type        = string
}

variable "replica_lag_too_high-alarm" {
  description = "Enable Alarm to metric: replica_lag_too_high"
  default     = "false"
}

variable "replica_lag_too_high-comparison_operator" {
  description = "Comparison_operator to alarm"
  default     = "GreaterThanThreshold"
}

variable "replica_lag_too_high-datapoint" {
  description = "Datapoint check to alarm"
  default     = "1"
}

variable "replica_lag_too_high-period" {
  description = "Period check to alarm (in seconds)"
  default     = "60"
}

variable "replica_lag_too_high-priority" {
  description = "Priority of alarm"
  default     = "P2"
  type        = string
}

variable "oldest_replication_slot_lag_too_high-alarm" {
  description = "Enable Alarm to metric: oldest_replication_slot_lag_too_high"
  default     = "false"
}

variable "oldest_replication_slot_lag_too_high-comparison_operator" {
  description = "Comparison_operator to alarm"
  default     = "GreaterThanThreshold"
}

variable "oldest_replication_slot_lag_too_high-datapoint" {
  description = "Datapoint check to alarm"
  default     = "1"
}

variable "oldest_replication_slot_lag_too_high-period" {
  description = "Period check to alarm (in seconds)"
  default     = "60"
}

variable "oldest_replication_slot_lag_too_high-priority" {
  description = "Priority of alarm"
  default     = "P3"
  type        = string
}

variable "tags" {
  description = "(Optional) A map of tags to assign to the all resources"
  type        = map(string)
  default     = {}
}