-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例78：测试 RETURNING 元组，成功
ALTER TABLE mlparted DROP CONSTRAINT check_b;

CREATE TABLE mlparted12 PARTITION OF mlparted1 FOR VALUES FROM (5) TO (10);
CREATE TABLE mlparted2 (b int NOT NULL, a int NOT NULL);
ALTER TABLE mlparted ATTACH PARTITION mlparted2 FOR VALUES FROM (1, 10) TO (1, 20);
CREATE TABLE mlparted3 PARTITION OF mlparted FOR VALUES FROM (1, 20) TO (1, 30);
CREATE TABLE mlparted4 (LIKE mlparted);
ALTER TABLE mlparted4 DROP a;
ALTER TABLE mlparted4 ADD a int NOT NULL;
ALTER TABLE mlparted ATTACH PARTITION mlparted4 FOR VALUES FROM (1, 30) TO (1, 40);

WITH ins (a, b, c) AS
  (INSERT INTO mlparted (b, a) SELECT s.a, 1 FROM generate_series(2, 39) s(a) RETURNING tableoid::regclass, *)
SELECT a, b, min(c), max(c) FROM ins GROUP BY a, b ORDER BY 1;
-- 预期结果：
--     a      | b | min | max 
-- ------------+---+-----+-----
-- mlparted11 | 1 |   2 |   4
-- mlparted12 | 1 |   5 |   9
-- mlparted2  | 1 |  10 |  19
-- mlparted3  | 1 |  20 |  29
-- mlparted4  | 1 |  30 |  39
-- (5 rows)

