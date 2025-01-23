--  @owner:ruanxiaodong
--  @testpoint:修改行访问控制策略表达式
--创建用户alice
drop user if exists alice ;
CREATE user alice PASSWORD 'pgsql@123';
--创建用户bob
drop user if exists bob ;
CREATE user bob PASSWORD 'pgsql@123';
--创建数据表all_data
drop table if exists all_data ;
CREATE TABLE all_data(id int, role varchar(100), data varchar(100));
--插入数据
INSERT INTO all_data VALUES(100, 'alice', 'alice data');
INSERT INTO all_data VALUES(200, 'bob', 'bob data');
INSERT INTO all_data VALUES(300, 'peter', 'peter data');
-- 创建行访问控制策略，当前用户只能查看用户自身的数据
DROP POLICY IF EXISTS all_data_rls ON all_data;
CREATE POLICY all_data_rls ON all_data USING (role = CURRENT_USER);

-- 修改行访问控制策略表达式，分别指定用户为 alice、public、alice and bob
-- 由于 PostgreSQL 不支持直接修改策略，需要删除旧策略并重新创建

-- 修改策略表达式，针对用户 alice
DROP POLICY IF EXISTS all_data_rls ON all_data;
CREATE POLICY all_data_rls ON all_data FOR SELECT
TO alice
USING (id > 100 AND role = CURRENT_USER);

-- 修改策略表达式，针对所有用户（public）
DROP POLICY IF EXISTS all_data_rls ON all_data;
CREATE POLICY all_data_rls ON all_data FOR SELECT
TO public
USING (id > 200 AND role = CURRENT_USER);

-- 修改策略表达式，同时针对用户 alice 和 bob
DROP POLICY IF EXISTS all_data_rls ON all_data;
CREATE POLICY all_data_rls ON all_data FOR SELECT
TO alice, bob
USING (id >= 200 AND role = CURRENT_USER);

-- 删除行访问控制策略
DROP POLICY IF EXISTS all_data_rls ON all_data;

-- 删除表
DROP TABLE IF EXISTS all_data;

-- 删除用户
DROP USER IF EXISTS alice;
DROP USER IF EXISTS bob;