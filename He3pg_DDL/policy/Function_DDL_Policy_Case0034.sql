-- @owner: ruanxiaodong
-- @testpoint: 同一张表最多创建100个行访问控制策略

-- 创建表 test_policy_001
DROP TABLE IF EXISTS test_policy_001;
CREATE TABLE test_policy_001 (id INT, usr NAME);

-- 打开行级安全检查
ALTER TABLE test_policy_001 ENABLE ROW LEVEL SECURITY;

-- 创建测试用户
DROP USER IF EXISTS s_usr1;
CREATE USER s_usr1 PASSWORD 'Test@123';

-- 授予用户表的 SELECT 权限
GRANT SELECT ON test_policy_001 TO s_usr1;

-- 创建存储过程，执行创建策略 100 次
CREATE OR REPLACE PROCEDURE create_policy()
LANGUAGE plpgsql
AS $$
DECLARE
    i INT;
BEGIN
    FOR i IN 1..100 LOOP
        EXECUTE 'CREATE POLICY t_pol_' || i || ' ON test_policy_001 FOR SELECT TO PUBLIC USING (usr = CURRENT_USER);';
    END LOOP;
END;
$$;

-- 调用存储过程
CALL create_policy();

-- 验证 test_policy_001 表有 100 个策略名
SELECT COUNT(*) 
FROM pg_policy 
WHERE polname LIKE 't_pol_%' 
  AND polrelid = (SELECT oid FROM pg_class WHERE relname = 'test_policy_001');

-- 创建存储过程，删除策略
CREATE OR REPLACE PROCEDURE drop_policy()
LANGUAGE plpgsql
AS $$
DECLARE
    i INT;
BEGIN
    FOR i IN 1..100 LOOP
        EXECUTE 'DROP POLICY t_pol_' || i || ' ON test_policy_001;';
    END LOOP;
END;
$$;

-- 调用存储过程
CALL drop_policy();

-- 删除存储过程
DROP PROCEDURE IF EXISTS create_policy;
DROP PROCEDURE IF EXISTS drop_policy;

-- 删除表
DROP TABLE IF EXISTS test_policy_001;

-- 删除用户
DROP USER IF EXISTS s_usr1;