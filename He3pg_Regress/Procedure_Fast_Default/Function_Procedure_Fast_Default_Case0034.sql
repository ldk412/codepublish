-- @testpoint: Regress, Function, Procedure_Fast_Default
-- @owner: huangwei
-- 为 pg_upgrade 测试保留表，预期成功
SET search_path = public;
CREATE TABLE has_fast_default(f1 int);
INSERT INTO has_fast_default VALUES(1);
ALTER TABLE has_fast_default ADD COLUMN f2 int DEFAULT 42;
SELECT * FROM has_fast_default;