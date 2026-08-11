# terraform-aws-rds-cloudwatch-alarms

This Terraform module configures CloudWatch alarms for an Amazon RDS instance and sends notifications to the supplied SNS topics.

## Compatibility

This module requires Terraform 1.6.0 or later and supports AWS provider versions from 5.40.0 up to, but not including, 7.0.0.

## Usage

```hcl
module "rds_alarms" {
  source            = "ganexcloud/rds-cloudwatch-alarms/aws"
  db_instance_id    = module.rds.db_instance_id
  db_instance_class = module.rds.db_instance_class
  sns_topic_arn     = [aws_sns_topic.alerts.arn]

  db_load_too_high-alarm = true
}
```

All alarm enablement flags retain their original defaults. Thresholds, periods, comparison operators, priorities, tags, and the RDS identifier are configurable through the variables below.

## Alarms

The module manages alarms for burst balance, CPU utilization and credits, DB load, disk queue depth, freeable memory, free storage, swap usage, database connections, replica lag, oldest replication slot lag, EBS byte balance, and EBS I/O balance.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.6.0 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 5.40.0, < 7.0.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws"></a> [aws](#provider\_aws) | >= 5.40.0, < 7.0.0 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [aws_cloudwatch_metric_alarm.burst_balance_too_low](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/cloudwatch_metric_alarm) | resource |
| [aws_cloudwatch_metric_alarm.cpu_credit_balance_too_low](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/cloudwatch_metric_alarm) | resource |
| [aws_cloudwatch_metric_alarm.cpu_utilization_too_high](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/cloudwatch_metric_alarm) | resource |
| [aws_cloudwatch_metric_alarm.db_connections_too_high](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/cloudwatch_metric_alarm) | resource |
| [aws_cloudwatch_metric_alarm.db_load_too_high](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/cloudwatch_metric_alarm) | resource |
| [aws_cloudwatch_metric_alarm.disk_queue_depth_too_high](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/cloudwatch_metric_alarm) | resource |
| [aws_cloudwatch_metric_alarm.ebs_byte_balance_too_low](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/cloudwatch_metric_alarm) | resource |
| [aws_cloudwatch_metric_alarm.ebs_io_balance_too_low](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/cloudwatch_metric_alarm) | resource |
| [aws_cloudwatch_metric_alarm.free_storage_space_too_low](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/cloudwatch_metric_alarm) | resource |
| [aws_cloudwatch_metric_alarm.freeable_memory_too_low](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/cloudwatch_metric_alarm) | resource |
| [aws_cloudwatch_metric_alarm.oldest_replication_slot_lag_too_high](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/cloudwatch_metric_alarm) | resource |
| [aws_cloudwatch_metric_alarm.replica_lag_too_high](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/cloudwatch_metric_alarm) | resource |
| [aws_cloudwatch_metric_alarm.swap_usage_too_high](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/cloudwatch_metric_alarm) | resource |
| [aws_iam_account_alias.current](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/iam_account_alias) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_alarm_name_prefix"></a> [alarm\_name\_prefix](#input\_alarm\_name\_prefix) | Alarm name prefix | `string` | `""` | no |
| <a name="input_burst_balance_threshold"></a> [burst\_balance\_threshold](#input\_burst\_balance\_threshold) | The minimum percent of General Purpose SSD (gp2) burst-bucket I/O credits available. | `string` | `20` | no |
| <a name="input_burst_balance_too_low-alarm"></a> [burst\_balance\_too\_low-alarm](#input\_burst\_balance\_too\_low-alarm) | Enable Alarm for burst balance being too low | `bool` | `true` | no |
| <a name="input_burst_balance_too_low-comparison_operator"></a> [burst\_balance\_too\_low-comparison\_operator](#input\_burst\_balance\_too\_low-comparison\_operator) | Comparison operator for burst balance alarm | `string` | `"LessThanThreshold"` | no |
| <a name="input_burst_balance_too_low-datapoint"></a> [burst\_balance\_too\_low-datapoint](#input\_burst\_balance\_too\_low-datapoint) | Datapoint check for burst balance alarm | `string` | `"1"` | no |
| <a name="input_burst_balance_too_low-period"></a> [burst\_balance\_too\_low-period](#input\_burst\_balance\_too\_low-period) | Period check for burst balance alarm (in seconds) | `string` | `"600"` | no |
| <a name="input_burst_balance_too_low-priority"></a> [burst\_balance\_too\_low-priority](#input\_burst\_balance\_too\_low-priority) | Priority of burst balance alarm | `string` | `"P3"` | no |
| <a name="input_cpu_credit_balance_threshold"></a> [cpu\_credit\_balance\_threshold](#input\_cpu\_credit\_balance\_threshold) | The minimum number of CPU credits (t2 instances only) available. | `string` | `20` | no |
| <a name="input_cpu_credit_balance_too_low-alarm"></a> [cpu\_credit\_balance\_too\_low-alarm](#input\_cpu\_credit\_balance\_too\_low-alarm) | Enable Alarm for CPU credit balance being too low | `bool` | `true` | no |
| <a name="input_cpu_credit_balance_too_low-comparison_operator"></a> [cpu\_credit\_balance\_too\_low-comparison\_operator](#input\_cpu\_credit\_balance\_too\_low-comparison\_operator) | Comparison operator for CPU credit balance alarm | `string` | `"LessThanThreshold"` | no |
| <a name="input_cpu_credit_balance_too_low-datapoint"></a> [cpu\_credit\_balance\_too\_low-datapoint](#input\_cpu\_credit\_balance\_too\_low-datapoint) | Datapoint check for CPU credit balance alarm | `string` | `"1"` | no |
| <a name="input_cpu_credit_balance_too_low-period"></a> [cpu\_credit\_balance\_too\_low-period](#input\_cpu\_credit\_balance\_too\_low-period) | Period check for CPU credit balance alarm (in seconds) | `string` | `"600"` | no |
| <a name="input_cpu_credit_balance_too_low-priority"></a> [cpu\_credit\_balance\_too\_low-priority](#input\_cpu\_credit\_balance\_too\_low-priority) | Priority of CPU credit balance alarm | `string` | `"P3"` | no |
| <a name="input_cpu_utilization_threshold"></a> [cpu\_utilization\_threshold](#input\_cpu\_utilization\_threshold) | The maximum percentage of CPU utilization. | `string` | `80` | no |
| <a name="input_cpu_utilization_too_high-alarm"></a> [cpu\_utilization\_too\_high-alarm](#input\_cpu\_utilization\_too\_high-alarm) | Enable Alarm for CPU utilization being too high | `bool` | `true` | no |
| <a name="input_cpu_utilization_too_high-comparison_operator"></a> [cpu\_utilization\_too\_high-comparison\_operator](#input\_cpu\_utilization\_too\_high-comparison\_operator) | Comparison operator for CPU utilization alarm | `string` | `"GreaterThanThreshold"` | no |
| <a name="input_cpu_utilization_too_high-datapoint"></a> [cpu\_utilization\_too\_high-datapoint](#input\_cpu\_utilization\_too\_high-datapoint) | Datapoint check for CPU utilization alarm | `string` | `"1"` | no |
| <a name="input_cpu_utilization_too_high-period"></a> [cpu\_utilization\_too\_high-period](#input\_cpu\_utilization\_too\_high-period) | Period check for CPU utilization alarm (in seconds) | `string` | `"600"` | no |
| <a name="input_cpu_utilization_too_high-priority"></a> [cpu\_utilization\_too\_high-priority](#input\_cpu\_utilization\_too\_high-priority) | Priority of CPU utilization alarm | `string` | `"P3"` | no |
| <a name="input_db_connections_threshold"></a> [db\_connections\_threshold](#input\_db\_connections\_threshold) | The maximum number of connections on the DB instance. | `string` | `200` | no |
| <a name="input_db_connections_too_high-alarm"></a> [db\_connections\_too\_high-alarm](#input\_db\_connections\_too\_high-alarm) | Enable Alarm for database connections being too high | `string` | `"false"` | no |
| <a name="input_db_connections_too_high-comparison_operator"></a> [db\_connections\_too\_high-comparison\_operator](#input\_db\_connections\_too\_high-comparison\_operator) | Comparison operator for database connections alarm | `string` | `"GreaterThanThreshold"` | no |
| <a name="input_db_connections_too_high-datapoint"></a> [db\_connections\_too\_high-datapoint](#input\_db\_connections\_too\_high-datapoint) | Datapoint check for database connections alarm | `string` | `"1"` | no |
| <a name="input_db_connections_too_high-period"></a> [db\_connections\_too\_high-period](#input\_db\_connections\_too\_high-period) | Period check for database connections alarm (in seconds) | `string` | `"600"` | no |
| <a name="input_db_connections_too_high-priority"></a> [db\_connections\_too\_high-priority](#input\_db\_connections\_too\_high-priority) | Priority of database connections alarm | `string` | `"P4"` | no |
| <a name="input_db_instance_class"></a> [db\_instance\_class](#input\_db\_instance\_class) | Optional RDS instance class used to auto-resolve the DBLoad threshold when db\_load\_threshold is not explicitly set. | `string` | `""` | no |
| <a name="input_db_instance_id"></a> [db\_instance\_id](#input\_db\_instance\_id) | The instance ID of the RDS database instance that you want to monitor. | `string` | n/a | yes |
| <a name="input_db_load_threshold"></a> [db\_load\_threshold](#input\_db\_load\_threshold) | Explicit override for the maximum average active sessions (DBLoad). Set to 0 to auto-resolve from db\_instance\_class. | `string` | `0` | no |
| <a name="input_db_load_too_high-alarm"></a> [db\_load\_too\_high-alarm](#input\_db\_load\_too\_high-alarm) | Enable Alarm for DB load being too high | `bool` | `false` | no |
| <a name="input_db_load_too_high-comparison_operator"></a> [db\_load\_too\_high-comparison\_operator](#input\_db\_load\_too\_high-comparison\_operator) | Comparison operator for DB load alarm | `string` | `"GreaterThanThreshold"` | no |
| <a name="input_db_load_too_high-datapoint"></a> [db\_load\_too\_high-datapoint](#input\_db\_load\_too\_high-datapoint) | Datapoint check for DB load alarm | `string` | `"5"` | no |
| <a name="input_db_load_too_high-period"></a> [db\_load\_too\_high-period](#input\_db\_load\_too\_high-period) | Period check for DB load alarm (in seconds) | `string` | `"60"` | no |
| <a name="input_db_load_too_high-priority"></a> [db\_load\_too\_high-priority](#input\_db\_load\_too\_high-priority) | Priority of DB load alarm | `string` | `"P3"` | no |
| <a name="input_disk_queue_depth_threshold"></a> [disk\_queue\_depth\_threshold](#input\_disk\_queue\_depth\_threshold) | The maximum number of outstanding IOs (read/write requests) waiting to access the disk. | `string` | `64` | no |
| <a name="input_disk_queue_depth_too_high-alarm"></a> [disk\_queue\_depth\_too\_high-alarm](#input\_disk\_queue\_depth\_too\_high-alarm) | Enable Alarm for disk queue depth being too high | `bool` | `true` | no |
| <a name="input_disk_queue_depth_too_high-comparison_operator"></a> [disk\_queue\_depth\_too\_high-comparison\_operator](#input\_disk\_queue\_depth\_too\_high-comparison\_operator) | Comparison operator for disk queue depth alarm | `string` | `"GreaterThanThreshold"` | no |
| <a name="input_disk_queue_depth_too_high-datapoint"></a> [disk\_queue\_depth\_too\_high-datapoint](#input\_disk\_queue\_depth\_too\_high-datapoint) | Datapoint check for disk queue depth alarm | `string` | `"1"` | no |
| <a name="input_disk_queue_depth_too_high-period"></a> [disk\_queue\_depth\_too\_high-period](#input\_disk\_queue\_depth\_too\_high-period) | Period check for disk queue depth alarm (in seconds) | `string` | `"600"` | no |
| <a name="input_disk_queue_depth_too_high-priority"></a> [disk\_queue\_depth\_too\_high-priority](#input\_disk\_queue\_depth\_too\_high-priority) | Priority of disk queue depth alarm | `string` | `"P4"` | no |
| <a name="input_ebs_byte_balance_threshold"></a> [ebs\_byte\_balance\_threshold](#input\_ebs\_byte\_balance\_threshold) | The minimum percent of General Purpose SSD (gp2) burst-bucket I/O credits available for EBS byte balance. | `string` | `30` | no |
| <a name="input_ebs_byte_balance_too_low-alarm"></a> [ebs\_byte\_balance\_too\_low-alarm](#input\_ebs\_byte\_balance\_too\_low-alarm) | Enable Alarm for EBS byte balance being too low | `bool` | `true` | no |
| <a name="input_ebs_byte_balance_too_low-comparison_operator"></a> [ebs\_byte\_balance\_too\_low-comparison\_operator](#input\_ebs\_byte\_balance\_too\_low-comparison\_operator) | Comparison operator for EBS byte balance alarm | `string` | `"LessThanThreshold"` | no |
| <a name="input_ebs_byte_balance_too_low-datapoint"></a> [ebs\_byte\_balance\_too\_low-datapoint](#input\_ebs\_byte\_balance\_too\_low-datapoint) | Datapoint check for EBS byte balance alarm | `string` | `"1"` | no |
| <a name="input_ebs_byte_balance_too_low-period"></a> [ebs\_byte\_balance\_too\_low-period](#input\_ebs\_byte\_balance\_too\_low-period) | Period check for EBS byte balance alarm (in seconds) | `string` | `"600"` | no |
| <a name="input_ebs_byte_balance_too_low-priority"></a> [ebs\_byte\_balance\_too\_low-priority](#input\_ebs\_byte\_balance\_too\_low-priority) | Priority of EBS byte balance alarm | `string` | `"P3"` | no |
| <a name="input_ebs_io_balance_threshold"></a> [ebs\_io\_balance\_threshold](#input\_ebs\_io\_balance\_threshold) | The minimum percent of General Purpose SSD (gp2) burst-bucket I/O credits available for EBS I/O balance. | `string` | `30` | no |
| <a name="input_ebs_io_balance_too_low-alarm"></a> [ebs\_io\_balance\_too\_low-alarm](#input\_ebs\_io\_balance\_too\_low-alarm) | Enable Alarm for EBS I/O balance being too low | `bool` | `true` | no |
| <a name="input_ebs_io_balance_too_low-comparison_operator"></a> [ebs\_io\_balance\_too\_low-comparison\_operator](#input\_ebs\_io\_balance\_too\_low-comparison\_operator) | Comparison operator for EBS I/O balance alarm | `string` | `"LessThanThreshold"` | no |
| <a name="input_ebs_io_balance_too_low-datapoint"></a> [ebs\_io\_balance\_too\_low-datapoint](#input\_ebs\_io\_balance\_too\_low-datapoint) | Datapoint check for EBS I/O balance alarm | `string` | `"1"` | no |
| <a name="input_ebs_io_balance_too_low-period"></a> [ebs\_io\_balance\_too\_low-period](#input\_ebs\_io\_balance\_too\_low-period) | Period check for EBS I/O balance alarm (in seconds) | `string` | `"600"` | no |
| <a name="input_ebs_io_balance_too_low-priority"></a> [ebs\_io\_balance\_too\_low-priority](#input\_ebs\_io\_balance\_too\_low-priority) | Priority of EBS I/O balance alarm | `string` | `"P3"` | no |
| <a name="input_free_storage_space_threshold"></a> [free\_storage\_space\_threshold](#input\_free\_storage\_space\_threshold) | The minimum amount of available storage space in Byte. | `string` | `2000000000` | no |
| <a name="input_free_storage_space_too_low-alarm"></a> [free\_storage\_space\_too\_low-alarm](#input\_free\_storage\_space\_too\_low-alarm) | Enable Alarm for free storage space being too low | `bool` | `true` | no |
| <a name="input_free_storage_space_too_low-comparison_operator"></a> [free\_storage\_space\_too\_low-comparison\_operator](#input\_free\_storage\_space\_too\_low-comparison\_operator) | Comparison operator for free storage space alarm | `string` | `"LessThanThreshold"` | no |
| <a name="input_free_storage_space_too_low-datapoint"></a> [free\_storage\_space\_too\_low-datapoint](#input\_free\_storage\_space\_too\_low-datapoint) | Datapoint check for free storage space alarm | `string` | `"1"` | no |
| <a name="input_free_storage_space_too_low-period"></a> [free\_storage\_space\_too\_low-period](#input\_free\_storage\_space\_too\_low-period) | Period check for free storage space alarm (in seconds) | `string` | `"600"` | no |
| <a name="input_free_storage_space_too_low-priority"></a> [free\_storage\_space\_too\_low-priority](#input\_free\_storage\_space\_too\_low-priority) | Priority of free storage space alarm | `string` | `"P3"` | no |
| <a name="input_freeable_memory_threshold"></a> [freeable\_memory\_threshold](#input\_freeable\_memory\_threshold) | The minimum amount of available random access memory in Byte. | `string` | `200000000` | no |
| <a name="input_freeable_memory_too_low-alarm"></a> [freeable\_memory\_too\_low-alarm](#input\_freeable\_memory\_too\_low-alarm) | Enable Alarm for freeable memory being too low | `bool` | `true` | no |
| <a name="input_freeable_memory_too_low-comparison_operator"></a> [freeable\_memory\_too\_low-comparison\_operator](#input\_freeable\_memory\_too\_low-comparison\_operator) | Comparison operator for freeable memory alarm | `string` | `"LessThanThreshold"` | no |
| <a name="input_freeable_memory_too_low-datapoint"></a> [freeable\_memory\_too\_low-datapoint](#input\_freeable\_memory\_too\_low-datapoint) | Datapoint check for freeable memory alarm | `string` | `"2"` | no |
| <a name="input_freeable_memory_too_low-period"></a> [freeable\_memory\_too\_low-period](#input\_freeable\_memory\_too\_low-period) | Period check for freeable memory alarm (in seconds) | `string` | `"300"` | no |
| <a name="input_freeable_memory_too_low-priority"></a> [freeable\_memory\_too\_low-priority](#input\_freeable\_memory\_too\_low-priority) | Priority of freeable memory alarm | `string` | `"P3"` | no |
| <a name="input_oldest_replication_slot_lag_too_high-alarm"></a> [oldest\_replication\_slot\_lag\_too\_high-alarm](#input\_oldest\_replication\_slot\_lag\_too\_high-alarm) | Enable Alarm for oldest replication slot lag being too high | `string` | `"false"` | no |
| <a name="input_oldest_replication_slot_lag_too_high-comparison_operator"></a> [oldest\_replication\_slot\_lag\_too\_high-comparison\_operator](#input\_oldest\_replication\_slot\_lag\_too\_high-comparison\_operator) | Comparison operator for oldest replication slot lag alarm | `string` | `"GreaterThanThreshold"` | no |
| <a name="input_oldest_replication_slot_lag_too_high-datapoint"></a> [oldest\_replication\_slot\_lag\_too\_high-datapoint](#input\_oldest\_replication\_slot\_lag\_too\_high-datapoint) | Datapoint check for oldest replication slot lag alarm | `string` | `"1"` | no |
| <a name="input_oldest_replication_slot_lag_too_high-period"></a> [oldest\_replication\_slot\_lag\_too\_high-period](#input\_oldest\_replication\_slot\_lag\_too\_high-period) | Period check for oldest replication slot lag alarm (in seconds) | `string` | `"60"` | no |
| <a name="input_oldest_replication_slot_lag_too_high-priority"></a> [oldest\_replication\_slot\_lag\_too\_high-priority](#input\_oldest\_replication\_slot\_lag\_too\_high-priority) | Priority of oldest replication slot lag alarm | `string` | `"P3"` | no |
| <a name="input_oldest_replication_slot_threshold"></a> [oldest\_replication\_slot\_threshold](#input\_oldest\_replication\_slot\_threshold) | The maximum lag of the oldest replication slot in bytes. | `string` | `1073741824` | no |
| <a name="input_replica_lag_threshold"></a> [replica\_lag\_threshold](#input\_replica\_lag\_threshold) | The maximum replication lag in seconds. | `string` | `10` | no |
| <a name="input_replica_lag_too_high-alarm"></a> [replica\_lag\_too\_high-alarm](#input\_replica\_lag\_too\_high-alarm) | Enable Alarm for replica lag being too high | `string` | `"false"` | no |
| <a name="input_replica_lag_too_high-comparison_operator"></a> [replica\_lag\_too\_high-comparison\_operator](#input\_replica\_lag\_too\_high-comparison\_operator) | Comparison operator for replica lag alarm | `string` | `"GreaterThanThreshold"` | no |
| <a name="input_replica_lag_too_high-datapoint"></a> [replica\_lag\_too\_high-datapoint](#input\_replica\_lag\_too\_high-datapoint) | Datapoint check for replica lag alarm | `string` | `"3"` | no |
| <a name="input_replica_lag_too_high-period"></a> [replica\_lag\_too\_high-period](#input\_replica\_lag\_too\_high-period) | Period check for replica lag alarm (in seconds) | `string` | `"60"` | no |
| <a name="input_replica_lag_too_high-priority"></a> [replica\_lag\_too\_high-priority](#input\_replica\_lag\_too\_high-priority) | Priority of replica lag alarm | `string` | `"P2"` | no |
| <a name="input_sns_topic_arn"></a> [sns\_topic\_arn](#input\_sns\_topic\_arn) | A list of ARNs (i.e. SNS Topic ARN) to notify on alerts | `list(string)` | n/a | yes |
| <a name="input_swap_usage_threshold"></a> [swap\_usage\_threshold](#input\_swap\_usage\_threshold) | The maximum amount of swap space used on the DB instance in Byte. | `string` | `512000000` | no |
| <a name="input_swap_usage_too_high-alarm"></a> [swap\_usage\_too\_high-alarm](#input\_swap\_usage\_too\_high-alarm) | Enable Alarm for swap usage being too high | `bool` | `true` | no |
| <a name="input_swap_usage_too_high-comparison_operator"></a> [swap\_usage\_too\_high-comparison\_operator](#input\_swap\_usage\_too\_high-comparison\_operator) | Comparison operator for swap usage alarm | `string` | `"GreaterThanThreshold"` | no |
| <a name="input_swap_usage_too_high-datapoint"></a> [swap\_usage\_too\_high-datapoint](#input\_swap\_usage\_too\_high-datapoint) | Datapoint check for swap usage alarm | `string` | `"2"` | no |
| <a name="input_swap_usage_too_high-period"></a> [swap\_usage\_too\_high-period](#input\_swap\_usage\_too\_high-period) | Period check for swap usage alarm (in seconds) | `string` | `"300"` | no |
| <a name="input_swap_usage_too_high-priority"></a> [swap\_usage\_too\_high-priority](#input\_swap\_usage\_too\_high-priority) | Priority of swap usage alarm | `string` | `"P3"` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | (Optional) A map of tags to assign to all resources | `map(string)` | `{}` | no |

## Outputs

No outputs.
<!-- END_TF_DOCS -->

## Example

See [`examples/complete`](examples/complete).
