-- @testpoint: Regress, Function, DML_copy2
-- @owner: xuhaixia 
-- 创建表和角色，成功
CREATE ROLE regress_rls_copy_user;
CREATE ROLE regress_rls_copy_user_colperms;
CREATE TABLE rls_t1 (a int, b int, c int);

-- 插入数据，成功
COPY rls_t1 (a, b, c) from stdin;

-- 创建行级安全策略，成功
CREATE POLICY p1 ON rls_t1 FOR SELECT USING (a % 2 = 0);
ALTER TABLE rls_t1 ENABLE ROW LEVEL SECURITY;
ALTER TABLE rls_t1 FORCE ROW LEVEL SECURITY;
GRANT SELECT ON TABLE rls_t1 TO regress_rls_copy_user;
GRANT SELECT (a, b) ON TABLE rls_t1 TO regress_rls_copy_user_colperms;

-- 测试行级安全策略，成功
SET SESSION AUTHORIZATION regress_rls_copy_user;
COPY rls_t1 TO stdout;
COPY rls_t1 (a, b, c) TO stdout;
COPY rls_t1 (a) TO stdout;
COPY rls_t1 (a, b) TO stdout;
COPY rls_t1 (b, a) TO stdout;

-- 测试列权限，成功
SET SESSION AUTHORIZATION regress_rls_copy_user_colperms;
COPY rls_t1 (a) TO stdout;
COPY rls_t1 (a, b) TO stdout;

-- 预期失败：没有权限访问表
COPY rls_t1 TO stdout;
ERROR:  permission denied for table rls_t1
COPY rls_t1 (a, b, c) TO stdout;
ERROR:  permission denied for table rls_t1

-- 预期失败：没有权限访问列
COPY rls_t1 (c) TO stdout;
ERROR:  permission denied for table rls_t1