-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例73：添加约束并测试触发器，成功
ALTER TABLE mlparted ADD CONSTRAINT check_b CHECK (b = 3);

CREATE FUNCTION mlparted11_trig_fn() RETURNS TRIGGER AS $$
BEGIN
  NEW.b := 4;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER mlparted11_trig BEFORE INSERT ON mlparted11
  FOR EACH ROW EXECUTE PROCEDURE mlparted11_trig_fn();

