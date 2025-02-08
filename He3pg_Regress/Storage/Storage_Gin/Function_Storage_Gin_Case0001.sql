-- @testpoint: Regress, Function, Storage_Gin
-- @owner: huangwei
-- 创建表并添加 GIN 索引，预期成功
CREATE TABLE gin_test_tbl(i int4[]) WITH (autovacuum_enabled = off);
CREATE INDEX gin_test_idx ON gin_test_tbl USING GIN (i)
  WITH (fastupdate = on, gin_pending_list_limit = 4096);