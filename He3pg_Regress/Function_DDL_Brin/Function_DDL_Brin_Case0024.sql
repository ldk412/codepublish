-- @testpoint: Regress, Function, DDL_Brin
-- @owner: lidiankun

-- 测试用例 24: 测试 BRIN 索引的分区表删除
-- Step 1: 删除分区表中的数据
DELETE FROM brintest_part_0_10 WHERE a = 5;

-- Step 2: 验证索引状态
VACUUM brintest_part;



