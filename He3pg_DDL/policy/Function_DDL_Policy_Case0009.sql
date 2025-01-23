--  @owner:ruanxiaodong
--  @testpoint:创建行访问控制策略语法测试
-- 删除用户alice
DROP USER IF EXISTS alice;
-- 创建用户alice
CREATE USER alice PASSWORD 'pgsql@123';

-- 删除用户bob
DROP USER IF EXISTS bob;
-- 创建用户bob
CREATE USER bob PASSWORD 'pgsql@123';

-- 创建行存表all_data
DROP TABLE IF EXISTS all_data;
CREATE TABLE all_data (
    id INT,
    role VARCHAR(100),
    data VARCHAR(100)
); -- PostgreSQL默认就是行存储表，无需指定ORIENTATION = ROW

-- 向表插入数据
INSERT INTO all_data VALUES (1, 'alice', 'alice data');
INSERT INTO all_data VALUES (2, 'bob', 'bob data');
INSERT INTO all_data VALUES (3, 'peter', 'peter data');

-- 将表all_data的读取权限赋予alice和bob用户
GRANT SELECT ON all_data TO alice, bob;

-- 打开行访问控制策略开关
ALTER TABLE all_data ENABLE ROW LEVEL SECURITY;

-- 创建行访问控制策略，省略ROW LEVEL SECURITY，创建成功
DROP POLICY IF EXISTS all_data_rls ON all_data;
CREATE POLICY all_data_rls ON all_data USING (role = CURRENT_USER);

-- 删除行访问控制策略
DROP POLICY IF EXISTS all_data_rls ON all_data;

-- 删除表
DROP TABLE IF EXISTS all_data;

-- 删除用户
DROP USER IF EXISTS alice;
DROP USER IF EXISTS bob;