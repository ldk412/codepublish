-- @testpoint: Regress, Function, Temp
-- @owner: zhangtao 
-- 用例描述：测试ON COMMIT的限制
-- 创建普通表，失败（注：ON COMMIT 仅适用于临时表）
CREATE TABLE temptest(col int) ON COMMIT DELETE ROWS;  --fail

-- 创建普通表，失败（注：ON COMMIT 仅适用于临时表）
CREATE TABLE temptest(col) ON COMMIT DELETE ROWS AS SELECT 1;  --fail