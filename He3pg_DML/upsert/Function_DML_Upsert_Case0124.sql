-- @owner: huangwei
-- @testpoint: upsert子查询表权限验证，没有权限，合理报错

-- 创建子查询表，插入数据
DROP TABLE IF EXISTS t_dml_upsert_sub0124;
CREATE TABLE t_dml_upsert_sub0124 (a INT, b TEXT);
INSERT INTO t_dml_upsert_sub0124 (a, b)
SELECT generate_series(1, 10), 'name' || generate_series(1, 10);

-- 创建普通用户并切换至该用户;expect:ERROR: role "u_dml_upsert0124" cannot be dropped because some objects depend on it
DROP USER IF EXISTS u_dml_upsert0124;

--expect:ERROR: role "u_dml_upsert0124" already exists
CREATE USER u_dml_upsert0124 PASSWORD 'Test@123';

-- 切换到普通用户
SET ROLE u_dml_upsert0124;

-- 普通用户没有子查询表的读权限，合理报错
SELECT * FROM t_dml_upsert_sub0124;

-- 普通用户创建 upsert 表并插入数据
DROP TABLE IF EXISTS t_dml_upsert0124;
CREATE TABLE t_dml_upsert0124 (a INT PRIMARY KEY, b INT, c INT);
INSERT INTO t_dml_upsert0124 VALUES (1, 1, 1), (2, 2, 2), (3, 3, 3), (4, 4, 4);

SELECT * FROM t_dml_upsert0124;

-- 普通用户进行 upsert 子查询语句执行，报错没有权限
INSERT INTO t_dml_upsert0124 (a, b)
VALUES (1, 5)
ON CONFLICT (a)
    DO UPDATE SET b = (SELECT MIN(a) FROM t_dml_upsert_sub0124 WHERE a > EXCLUDED.b);

-- 进行普通用户子查询表读权限赋权
RESET ROLE;
GRANT SELECT ON TABLE t_dml_upsert_sub0124 TO u_dml_upsert0124;

-- 切换回普通用户
SET ROLE u_dml_upsert0124;

-- 普通用户进行 upsert 子查询语句执行，操作成功
SELECT * FROM t_dml_upsert_sub0124;

-- 存在冲突
INSERT INTO t_dml_upsert0124 (a, b)
VALUES (1, 5)
ON CONFLICT (a)
    DO UPDATE SET b = (SELECT MIN(a) FROM t_dml_upsert_sub0124 WHERE a > EXCLUDED.b);

SELECT * FROM t_dml_upsert0124;

-- 不存在冲突
INSERT INTO t_dml_upsert0124 (a, b, c)
VALUES (5, 5, 5)
ON CONFLICT (a)
    DO UPDATE SET b = (SELECT MIN(a) FROM t_dml_upsert_sub0124 WHERE a > EXCLUDED.b);

SELECT * FROM t_dml_upsert0124;

-- 清理测试数据
DROP TABLE IF EXISTS t_dml_upsert0124;

-- 切换回超级用户
RESET ROLE;

-- 删除用户之前，确保删除所有依赖对象
DROP TABLE IF EXISTS t_dml_upsert_sub0124;
DROP USER IF EXISTS u_dml_upsert0124;