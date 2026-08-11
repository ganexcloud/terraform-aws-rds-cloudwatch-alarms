module "this" {
  source = "../../"

  db_instance_id    = "rds-cloudwatch-example"
  db_instance_class = "db.r6g.large"
  sns_topic_arn     = ["arn:aws:sns:us-east-1:000000000000:rds-alerts"]

  db_load_too_high-alarm                     = true
  db_connections_too_high-alarm              = true
  replica_lag_too_high-alarm                 = true
  oldest_replication_slot_lag_too_high-alarm = true

  tags = {
    Example = "complete"
  }
}
