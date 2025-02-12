-- @testpoint: Regress, Function, DML_create_view
-- @owner: xuhaixia 
-- 创建视图 toyemp，成功
CREATE VIEW toyemp AS
   SELECT name, age, location, 12*salary AS annualsal
   FROM emp;