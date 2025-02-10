-- @testpoint: Regress, Function, Create_index
-- @owner: zhangtao 
-- 用例描述：创建索引成功（并发索引在临时表上，ON COMMIT DELETE ROWS）
-- 设置搜索路径
SET search_path = collate_tests;

-- 创建索引成功（并发索引在临时表上，ON COMMIT DELETE ROWS
CREATE TEMP TABLE concur_temp (f1 int, f2 text)
  ON COMMIT DELETE ROWS;
CREATE INDEX CONCURRENTLY concur_temp_ind ON concur_temp(f1);