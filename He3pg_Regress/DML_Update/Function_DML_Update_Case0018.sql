-- @testpoint: Regress, Function, DML_Update
-- @owner: huangwei
-- 使用 EXCLUDED.* 别名与 ON CONFLICT DO UPDATE
INSERT INTO upsert_test VALUES (1, 'Bat'), (3, 'Zot') ON CONFLICT(a)
  DO UPDATE SET (b, a) = (SELECT b || ', Excluded', a from upsert_test i WHERE i.a = excluded.a)
  RETURNING *;

-- 预期结果：
--  a |             b             
-- ---+---------------------------
--  1 | Foo, Correlated, Excluded
--  3 | Zoo, Correlated, Excluded
-- (2 rows)