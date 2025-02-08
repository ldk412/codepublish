-- @testpoint: Regress, Function, DDL_Brin
-- @owner: lidiankun

-- 测试用例 23: 测试 BRIN 索引的分区表更新
-- Step 1: 更新分区表中的数据
UPDATE brintest_part SET b = b * 2 WHERE a = 5;

-- Step 2: 验证索引状态
DROP INDEX IF EXISTS brinidx_part_0_10;
CREATE INDEX brinidx_part_0_10 ON brintest_part_0_10 USING brin (a);
DROP INDEX IF EXISTS brinidx_part_10_20;
CREATE INDEX brinidx_part_10_20 ON brintest_part_10_20 USING brin (a);
SELECT brin_desummarize_range('brinidx_part_0_10', 0);
SELECT brin_desummarize_range('brinidx_part_10_20', 0);
VACUUM brintest_part;



