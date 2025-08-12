CREATE KEYSPACE IF NOT EXISTS shop_payments
WITH replication = {'class': 'SimpleStrategy', 'replication_factor': 1};
