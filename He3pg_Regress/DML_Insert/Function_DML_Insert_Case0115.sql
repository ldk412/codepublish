-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例115：检查 BR 约束不能使分区包含违反约束的行，成功
CREATE TABLE brtrigpartcon (a int, b text) PARTITION BY LIST (a);
CREATE TABLE brtrigpartcon1 PARTITION OF brtrigpartcon FOR VALUES IN (1);

CREATE OR REPLACE FUNCTION brtrigpartcon1trigf() RETURNS TRIGGER AS $$
BEGIN
  NEW.a := 2;
  RETURN NEW;
END
$$ LANGUAGE plpgsql;

CREATE TRIGGER brtrigpartcon1trig BEFORE INSERT ON brtrigpartcon1
FOR EACH ROW EXECUTE PROCEDURE brtrigpartcon1trigf();

