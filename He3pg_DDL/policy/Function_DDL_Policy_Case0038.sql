--  @owner:ruanxiaodong
--  @testpoint:删除行访问控制策略，添加 CASCADE | RESTRICT 选项
-- 创建数据表 all_data
DROP TABLE IF EXISTS all_data CASCADE;
CREATE TABLE all_data (
    id INT,
    role VARCHAR(100),
    data VARCHAR(100)
);

-- 创建行访问控制策略
DROP POLICY IF EXISTS all_data_rls ON all_data;
CREATE POLICY all_data_rls ON all_data USING (role = CURRENT_USER);

-- 删除行访问控制策略，添加 CASCADE
DROP POLICY all_data_rls ON all_data CASCADE;

-- 删除不存在的行访问控制策略，添加 IF EXISTS 和 RESTRICT
DROP POLICY IF EXISTS all_data_rls ON all_data RESTRICT;

-- 创建行访问控制策略
DROP POLICY IF EXISTS all_data_rls1 ON all_data;
CREATE POLICY all_data_rls1 ON all_data USING (role = CURRENT_USER);

-- 删除表
DROP TABLE all_data CASCADE;

-- 删除行访问控制策略 all_data_rls1，合理报错，表已不存在，故策略删除报错
DROP POLICY all_data_rls1 ON all_data RESTRICT;