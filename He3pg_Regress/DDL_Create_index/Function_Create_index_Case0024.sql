-- @testpoint: Regress, Function, Create_index
-- @owner: zhangtao 
-- 用例描述：创建索引成功（并发索引在临时表上）
-- 设置搜索路径
SET search_path = collate_tests;


-- 创建索引成功（并发索引在临时表上），
CREATE TEMP TABLE concur_temp (f1 int, f2 text)
  ON COMMIT PRESERVE ROWS;
CREATE INDEX CONCURRENTLY concur_temp_ind ON concur_temp(f1);


-- 清理测试环境
DROP SCHEMA collate_tests CASCADE;

