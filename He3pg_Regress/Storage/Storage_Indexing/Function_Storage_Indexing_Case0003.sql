-- @testpoint: Regress, Function, Storage_Indexing
-- @owner: liangjingwen
-- 验证无分区的索引分区表查询修复（预期成功）
-- 创建分区表
CREATE TABLE idxpart (col1 INT) PARTITION BY RANGE (col1);
-- 创建索引
CREATE INDEX ON idxpart (col1);
-- 创建测试表
CREATE TABLE idxpart_two (col2 INT);
-- 执行连接查询
SELECT col2
FROM idxpart_two fk
         LEFT OUTER JOIN idxpart pk ON (pk.col1 = fk.col2);
-- 删除表
DROP TABLE idxpart, idxpart_two;