-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例5: 测试添加列（系统列）。预期结果：失败
--Step1: 创建表
CREATE TABLE attmp (initial int4);

--Step2: 尝试添加系统列（应失败）
ALTER TABLE attmp ADD COLUMN xmin integer; -- 失败

--Step3: 删除表
DROP TABLE attmp;


