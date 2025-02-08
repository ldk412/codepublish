-- @testpoint: Regress, Function, DDL_Create_view
-- @owner: wuxiaofeng 
DROP VIEW IF EXISTS toyemp;
CREATE VIEW toyemp AS
   SELECT name, age, location, 12*salary AS annualsal
   FROM emp;