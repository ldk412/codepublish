-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例21：验证表结构和规则，成功
\d+ inserttest2
-- 预期结果：
--                                Table "public.inserttest2"
--  Column |  Type  | Collation | Nullable | Default | Storage  | Stats target | Description 
-- --------+--------+-----------+----------+---------+----------+--------------+-------------
--  f1     | bigint |           |          |         | plain    |              | 
--  f2     | text   |           |          |         | extended |              | 
-- Rules:
--     irule1 AS
--     ON INSERT TO inserttest2 DO  INSERT INTO inserttest (f3.if2[1], f3.if2[2])
--   VALUES (new.f1, new.f2)
--     irule2 AS
--     ON INSERT TO inserttest2 DO  INSERT INTO inserttest (f4[1].if1, f4[1].if2[2]) VALUES (1,'fool'::text), (new.f1,new.f2)
--     irule3 AS
--     ON INSERT TO inserttest2 DO  INSERT INTO inserttest (f4[1].if1, f4[1].if2[2])  SELECT new.f1,
--             new.f2

-- 清理测试表和规则，成功
DROP TABLE inserttest2;
DROP TABLE inserttest;
DROP TYPE insert_test_type;


