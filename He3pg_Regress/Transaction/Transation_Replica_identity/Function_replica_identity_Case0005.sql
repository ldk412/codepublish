-- @testpoint: Regress, Function, replica_identity
-- @owner: ruanxiaodong 

-- 测试非唯一索引，失败（预期失败）
ALTER TABLE test_replica_identity REPLICA IDENTITY USING INDEX test_replica_identity_keyab;
-- 错误信息：cannot use non-unique index "test_replica_identity_keyab" as replica identity

-- 测试包含可空列的索引，失败（预期失败）
ALTER TABLE test_replica_identity REPLICA IDENTITY USING INDEX test_replica_identity_nonkey;
-- 错误信息：index "test_replica_identity_nonkey" cannot be used as replica identity because column "nonkey" is nullable

-- 测试哈希索引，失败（预期失败）
ALTER TABLE test_replica_identity REPLICA IDENTITY USING INDEX test_replica_identity_hash;
-- 错误信息：cannot use non-unique index "test_replica_identity_hash" as replica identity

-- 测试表达式索引，失败（预期失败）
ALTER TABLE test_replica_identity REPLICA IDENTITY USING INDEX test_replica_identity_expr;
-- 错误信息：cannot use expression index "test_replica_identity_expr" as replica identity

-- 测试部分索引，失败（预期失败）
ALTER TABLE test_replica_identity REPLICA IDENTITY USING INDEX test_replica_identity_partial;
-- 错误信息：cannot use partial index "test_replica_identity_partial" as replica identity

-- 测试不属于当前表的索引，失败（预期失败）
ALTER TABLE test_replica_identity REPLICA IDENTITY USING INDEX test_replica_identity_othertable_pkey;
-- 错误信息："test_replica_identity_othertable_pkey" is not an index for table "test_replica_identity"

-- 测试可推迟的唯一索引，失败（预期失败）
ALTER TABLE test_replica_identity REPLICA IDENTITY USING INDEX test_replica_identity_unique_defer;
-- 错误信息：cannot use non-immediate index "test_replica_identity_unique_defer" as replica identity