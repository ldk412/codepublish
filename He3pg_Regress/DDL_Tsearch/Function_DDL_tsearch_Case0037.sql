-- @testpoint: Regress, Function, DDL_tsearch
-- @owner: chaiziqi

-- 测试用例37：清理测试环境，删除创建的表和索引，预期成功
BEGIN;

-- 删除临时表 pendtest
DROP TABLE IF EXISTS pendtest;

-- 删除临时表 phrase_index_test
DROP TABLE IF EXISTS phrase_index_test;

-- 删除表 test_tsquery
DROP TABLE IF EXISTS test_tsquery;

-- 删除表 test_tsvector
DROP TABLE IF EXISTS test_tsvector;

-- 删除触发器和相关函数（如果创建了触发器）
DROP TRIGGER IF EXISTS tsvectorupdate ON test_tsvector;
-- DROP FUNCTION IF EXISTS tsvector_update_trigger();

-- 删除 GIN 索引
DROP INDEX IF EXISTS wowidx;
DROP INDEX IF EXISTS qq;
DROP INDEX IF EXISTS pendtest_idx;
DROP INDEX IF EXISTS phrase_index_test_idx;
DROP INDEX IF EXISTS bt_tsq;

-- 删除测试用的临时表和索引
-- 如果在测试中创建了其他临时表或索引，也需要一并删除
-- 例如：
-- DROP TABLE IF EXISTS other_temp_table;
-- DROP INDEX IF EXISTS other_temp_index;

COMMIT;