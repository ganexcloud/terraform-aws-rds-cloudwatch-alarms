locals {
  alarm_name_prefix = title(var.alarm_name_prefix == "" ? data.aws_iam_account_alias.current.account_alias : var.alarm_name_prefix)
  db_instance_size  = var.db_instance_class != "" ? element(reverse(split(".", var.db_instance_class)), 0) : ""
  db_load_threshold_by_instance_size = {
    micro      = 1
    small      = 1
    medium     = 2
    large      = 2
    xlarge     = 4
    "2xlarge"  = 8
    "4xlarge"  = 16
    "8xlarge"  = 32
    "12xlarge" = 48
    "16xlarge" = 64
    "24xlarge" = 96
    "32xlarge" = 128
    "48xlarge" = 192
    "96xlarge" = 384
  }
  resolved_db_load_threshold = max(var.db_load_threshold, 0) > 0 ? max(var.db_load_threshold, 0) : lookup(local.db_load_threshold_by_instance_size, local.db_instance_size, 4)
  thresholds = {
    BurstBalanceThreshold             = min(max(var.burst_balance_threshold, 0), 100)
    CPUUtilizationThreshold           = min(max(var.cpu_utilization_threshold, 0), 100)
    DBLoadThreshold                   = local.resolved_db_load_threshold
    CPUCreditBalanceThreshold         = max(var.cpu_credit_balance_threshold, 0)
    DiskQueueDepthThreshold           = max(var.disk_queue_depth_threshold, 0)
    FreeableMemoryThreshold           = max(var.freeable_memory_threshold, 0)
    FreeStorageSpaceThreshold         = max(var.free_storage_space_threshold, 0)
    SwapUsageThreshold                = max(var.swap_usage_threshold, 0)
    DBConnectionsThreshold            = max(var.db_connections_threshold, 0)
    ReplicaLagThreshold               = max(var.replica_lag_threshold, 0)
    OldestReplicationSlotLagThreshold = max(var.oldest_replication_slot_threshold, 0)
    EBSByteBalanceThreshold           = min(max(var.ebs_byte_balance_threshold, 0), 100)
    EBSIOBalanceThreshold             = min(max(var.ebs_io_balance_threshold, 0), 100)
  }
}
