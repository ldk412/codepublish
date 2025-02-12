-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例82：创建触发器，成功
CREATE OR REPLACE FUNCTION mlparted5abrtrig_func() RETURNS TRIGGER AS $$
BEGIN
  NEW.c = 'b';
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER mlparted5abrtrig BEFORE INSERT ON mlparted5a
FOR EACH ROW EXECUTE PROCEDURE mlparted5abrtrig_func();

