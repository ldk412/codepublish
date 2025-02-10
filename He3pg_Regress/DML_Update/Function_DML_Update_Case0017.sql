-- @testpoint: Regress, Function, DML_Update
-- @owner: huangwei
-- 使用相关子查询与 ON CONFLICT DO UPDATE
INSERT INTO upsert_test VALUES (1, 'Baz'), (3, 'Zaz') ON CONFLICT(a)
  DO UPDATE SET (b, a) = (SELECT b || ', Correlated', a from upsert_test i WHERE i.a = upsert_test.a)
  RETURNING *;

-- 预期结果：
--  a |        b        
-- ---+-----------------
--  1 | Foo, Correlated
--  3 | Zoo, Correlated
-- (2 rows)