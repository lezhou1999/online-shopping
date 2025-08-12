$topics = @(
  "order.created",
  "payment.succeeded",
  "order.paid",
  "order.cancel.requested",
  "payment.refunded",
  "order.cancelled"
)

# 如果你之前用了双监听配置（内部 29092），用 kafka:29092；若是单监听，就用 kafka:9092。
$bootstrap = "kafka:29092"

foreach ($t in $topics) {
  docker compose exec -T kafka kafka-topics `
    --bootstrap-server $bootstrap `
    --create --if-not-exists `
    --topic $t `
    --partitions 3 `
    --replication-factor 1
}

Write-Host "Topics ensured: $($topics -join ' ')"
