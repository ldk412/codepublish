--  @owner:ruanxiaodong
--  @testpoint:创建行访问控制策略，参数policy_name测试

-- 创建用户alice
DROP USER IF EXISTS alice;
CREATE USER alice PASSWORD 'pgsql@123';

-- 创建用户bob
DROP USER IF EXISTS bob;
CREATE USER bob PASSWORD 'pgsql@123';

-- 创建行存表all_data
DROP TABLE IF EXISTS all_data;
CREATE TABLE all_data (
    id INT,
    role VARCHAR(100),
    data VARCHAR(100)
); -- PostgreSQL 默认就是行存储表，无需指定 ORIENTATION

-- 向表插入数据
INSERT INTO all_data VALUES (1, 'alice', 'alice data');
INSERT INTO all_data VALUES (2, 'bob', 'bob data');
INSERT INTO all_data VALUES (3, 'peter', 'peter data');

-- 将表all_data的读取权限赋予alice和bob用户
GRANT SELECT ON all_data TO alice, bob;

-- 打开行访问控制策略开关
ALTER TABLE all_data ENABLE ROW LEVEL SECURITY;

-- 创建行访问控制策略，行访问控制策略名称不存在，当前用户只能查看用户自身的数据
DROP POLICY IF EXISTS all_data_rls ON all_data;
CREATE POLICY all_data_rls ON all_data USING (role = CURRENT_USER);

-- 同一个数据表上创建相同行访问控制策略名称，合理报错
-- PostgreSQL 会报错，因为不允许在同一个表上创建同名的策略
CREATE POLICY all_data_rls ON all_data USING (role = CURRENT_USER);

-- 删除行访问控制策略
DROP POLICY IF EXISTS all_data_rls ON all_data;

-- 删除表
DROP TABLE IF EXISTS all_data;

-- 删除用户
DROP USER IF EXISTS alice;
DROP USER IF EXISTS bob;