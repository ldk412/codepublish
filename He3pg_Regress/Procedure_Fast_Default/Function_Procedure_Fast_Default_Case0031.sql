-- @testpoint: Regress, Function, Procedure_Fast_Default
-- @owner: huangwei
-- 测试 ALTER TABLE ... ALTER TYPE（无重写），预期成功
CREATE TABLE vtype2 (a int);
INSERT INTO vtype2 VALUES (1);
ALTER TABLE vtype2 ADD COLUMN b varchar(10) DEFAULT 'xxx';
ALTER TABLE vtype2 ALTER COLUMN b SET DEFAULT 'yyy';
INSERT INTO vtype2 VALUES (2);
ALTER TABLE vtype2 ALTER COLUMN b TYPE varchar(20) USING b::varchar(20);
SELECT * FROM vtype2;
DROP TABLE vtype2;