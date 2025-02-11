-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例120：检查 "do nothing" BR 触发器、元组是否正常，成功
CREATE TABLE donothingbrtrig_test (a int, b text) PARTITION BY LIST (a);
CREATE TABLE donothingbrtrig_test1 (b text, a int);
CREATE TABLE donothingbrtrig_test2 (c text, b text, a int);
ALTER TABLE donothingbrtrig_test2 DROP COLUMN c;

CREATE OR REPLACE FUNCTION donothingbrtrig_func() RETURNS TRIGGER AS $$
BEGIN
  RAISE NOTICE 'b: %', NEW.b;
  RETURN NULL;
END
$$ LANGUAGE plpgsql;

CREATE TRIGGER donothingbrtrig1 BEFORE INSERT ON donothingbrtrig_test1
FOR EACH ROW EXECUTE PROCEDURE donothingbrtrig_func();

CREATE TRIGGER donothingbrtrig2 BEFORE INSERT ON donothingbrtrig_test2
FOR EACH ROW EXECUTE PROCEDURE donothingbrtrig_func();

ALTER TABLE donothingbrtrig_test ATTACH PARTITION donothingbrtrig_test1 FOR VALUES IN (1);
ALTER TABLE donothingbrtrig_test ATTACH PARTITION donothingbrtrig_test2 FOR VALUES IN (2);

