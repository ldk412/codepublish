-- @testpoint: Regress, Function, DDL_Brin
-- @owner: lidiankun

-- 测试用例 7: 测试 BRIN 索引的更新操作
-- Step 1: 更新表中的数据
UPDATE brintest SET int8col = int8col * 2 WHERE int4col > 500;

-- Step 2: 验证索引状态
SELECT brin_desummarize_range('brinidx', 0);
VACUUM brintest;




