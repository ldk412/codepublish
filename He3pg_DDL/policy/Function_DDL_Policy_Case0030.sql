-- @owner: ruanxiaodong
-- @testpoint: 创建行访问控制策略，指定行访问控制SQL操作为insert（行存表）,合理报错

-- 创建行存表 test_policy
DROP TABLE IF EXISTS test_policy ;
CREATE TABLE test_policy (id INT, usr NAME);

-- 插入数据
INSERT INTO test_policy (id, usr) VALUES (1, 's_usr1');
INSERT INTO test_policy (id, usr) VALUES (2, 's_usr2');
INSERT INTO test_policy (id, usr) VALUES (3, 's_usr2');
INSERT INTO test_policy (id, usr) VALUES (4, 's_usr2');
INSERT INTO test_policy (id, usr) VALUES (5, 's_usr1');
INSERT INTO test_policy (id, usr) VALUES (6, 's_usr3'); -- 修改了重复的id值，避免插入冲突

-- 打开行级安全检查
ALTER TABLE test_policy ENABLE ROW LEVEL SECURITY;

-- 创建测试用户
DROP USER IF EXISTS s_usr1 ;
CREATE USER s_usr1 PASSWORD 'Test@123';

DROP USER IF EXISTS s_usr2 ;
CREATE USER s_usr2 PASSWORD 'Test@123';

DROP USER IF EXISTS s_usr3 ;
CREATE USER s_usr3 PASSWORD 'Test@123';

-- 授予用户表的select,insert权限
GRANT SELECT, INSERT ON test_policy TO s_usr1, s_usr2, s_usr3;

-- 创建策略，指定行访问控制影响的数据库用户为public，SQL操作为insert，合理报错
DROP POLICY IF EXISTS pol1 ON test_policy;
CREATE POLICY pol1 ON test_policy FOR INSERT TO PUBLIC USING (usr = CURRENT_USER);

-- 删除表
DROP TABLE IF EXISTS test_policy;

-- 删除用户
DROP USER IF EXISTS s_usr1 ;
DROP USER IF EXISTS s_usr2 ;
DROP USER IF EXISTS s_usr3 ;