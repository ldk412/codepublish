-- @testpoint: Regress, Function, FileCache_Replica_Identity
-- @owner: zhongshikang 
-- 尝试使用非唯一索引设置副本身份，预期失败
ALTER TABLE test_replica_identity REPLICA IDENTITY USING INDEX test_replica_identity_keyab;
-- 预期失败：cannot use non-unique index "test_replica_identity_keyab" as replica identity
-- 尝试使用包含可空列的唯一索引设置副本身份，预期失败
ALTER TABLE test_replica_identity REPLICA IDENTITY USING INDEX test_replica_identity_nonkey;
-- 预期失败：index "test_replica_identity_nonkey" cannot be used as replica identity because column "nonkey" is nullable
-- 尝试使用哈希索引设置副本身份，预期失败
ALTER TABLE test_replica_identity REPLICA IDENTITY USING INDEX test_replica_identity_hash;
-- 预期失败：cannot use non-unique index "test_replica_identity_hash" as replica identity
-- 尝试使用表达式索引设置副本身份，预期失败
ALTER TABLE test_replica_identity REPLICA IDENTITY USING INDEX test_replica_identity_expr;
-- 预期失败：cannot use expression index "test_replica_identity_expr" as replica identity
-- 尝试使用部分索引设置副本身份，预期失败
ALTER TABLE test_replica_identity REPLICA IDENTITY USING INDEX test_replica_identity_partial;
-- 预期失败：cannot use partial index "test_replica_identity_partial" as replica identity
-- 尝试使用其他表的索引设置副本身份，预期失败
ALTER TABLE test_replica_identity REPLICA IDENTITY USING INDEX test_replica_identity_othertable_pkey;
-- 预期失败："test_replica_identity_othertable_pkey" is not an index for table "test_replica_identity"
-- 尝试使用可延迟的唯一索引设置副本身份，预期失败
ALTER TABLE test_replica_identity REPLICA IDENTITY USING INDEX test_replica_identity_unique_defer;
-- 预期失败：cannot use non-immediate index "test_replica_identity_unique_defer" as replica identity