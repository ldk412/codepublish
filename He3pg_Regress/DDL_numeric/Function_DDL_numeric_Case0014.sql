-- @testpoint: Regress, Function, DDL_numeric
-- @owner:jiamin
-- 检查ceil()、floor()和round()函数，成功
CREATE TABLE ceil_floor_round (a numeric);
INSERT INTO ceil_floor_round VALUES ('-5.5');
INSERT INTO ceil_floor_round VALUES ('-5.499999');
INSERT INTO ceil_floor_round VALUES ('9.5');
INSERT INTO ceil_floor_round VALUES ('9.4999999');
INSERT INTO ceil_floor_round VALUES ('0.0');
INSERT INTO ceil_floor_round VALUES ('0.0000001');
INSERT INTO ceil_floor_round VALUES ('-0.000001');
SELECT a, ceil(a), ceiling(a), floor(a), round(a) FROM ceil_floor_round;
-- 预期结果：
--      a     | ceil | ceiling | floor | round 
-- -----------+------+---------+-------+-------
--       -5.5 |   -5 |      -5 |    -6 |    -6
--  -5.499999 |   -5 |      -5 |    -6 |    -5
--        9.5 |   10 |      10 |     9 |    10
--  9.4999999 |   10 |      10 |     9 |     9
--        0.0 |    0 |       0 |     0 |     0
--  0.0000001 |    1 |       1 |     0 |     0
-- -0.000001 |    0 |       0 |    -1 |     0
-- (7 rows)
DROP TABLE ceil_floor_round;