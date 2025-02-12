-- @testpoint: Regress, Function, DDL_Btree_Index
-- @owner: lidiankun

--测试用例66: 清理测试环境。预期结果：成功
--Step1: 删除表
DROP TABLE IF EXISTS test_btree CASCADE;

--Step2: 删除所有创建的索引（确保没有遗漏）
DROP INDEX IF EXISTS idx_btree;
DROP INDEX IF EXISTS idx_btree_unique;
DROP INDEX IF EXISTS idx_btree_multi;
DROP INDEX IF EXISTS idx_btree_expr;
DROP INDEX IF EXISTS idx_btree_partial;
DROP INDEX IF EXISTS idx_btree_desc;
DROP INDEX IF EXISTS idx_btree_multi_desc;
DROP INDEX IF EXISTS idx_btree_expr_desc;
DROP INDEX IF EXISTS idx_btree_partial_desc;
DROP INDEX IF EXISTS idx_btree_unique_desc;
DROP INDEX IF EXISTS idx_btree_multi_unique_desc;
DROP INDEX IF EXISTS idx_btree_expr_unique_desc;
DROP INDEX IF EXISTS idx_btree_partial_unique_desc;
DROP INDEX IF EXISTS idx_btree_multi_partial_unique_desc;
DROP INDEX IF EXISTS idx_btree_expr_multi_partial_unique_desc;
DROP INDEX IF EXISTS idx_btree_expr_multi_partial_unique_desc_null;
DROP INDEX IF EXISTS idx_btree_expr_multi_partial_unique_desc_null_desc;
DROP INDEX IF EXISTS idx_btree_expr_multi_partial_unique_desc_null_desc_partial;
DROP INDEX IF EXISTS idx_btree_expr_multi_partial_unique_desc_null_desc_partial_desc;
DROP INDEX IF EXISTS idx_btree_expr_multi_partial_unique_desc_null_desc_partial_desc_expr;
DROP INDEX IF EXISTS idx_btree_expr_multi_partial_unique_desc_null_desc_partial_desc_expr_partial;

--Step3: 验证清理结果
SELECT * FROM pg_indexes WHERE schemaname = 'public' AND tablename = 'test_btree';