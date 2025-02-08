-- @testpoint: Regress, Function, DDL_Brin
-- @owner: lidiankun

-- 测试用例 8: 测试 BRIN 索引的删除操作
-- Step 1: 删除表中的数据
DELETE FROM brintest WHERE int4col < 500;

-- Step 2: 验证索引状态
SELECT brin_desummarize_range('brinidx', 0);
VACUUM brintest;




