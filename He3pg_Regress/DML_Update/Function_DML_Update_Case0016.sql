-- @testpoint: Regress, Function, DML_Update
-- @owner: huangwei
-- 创建测试表 upsert_test
CREATE TABLE upsert_test (
    a   INT PRIMARY KEY,
    b   TEXT
);

-- 插入测试数据
INSERT INTO upsert_test VALUES(1, 'Boo'), (3, 'Zoo');

-- 使用 ON CONFLICT DO UPDATE
WITH aaa AS (SELECT 1 AS a, 'Foo' AS b) INSERT INTO upsert_test
  VALUES (1, 'Bar') ON CONFLICT(a)
  DO UPDATE SET (b, a) = (SELECT b, a FROM aaa) RETURNING *;

