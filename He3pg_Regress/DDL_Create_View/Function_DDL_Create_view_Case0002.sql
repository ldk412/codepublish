-- @testpoint: Regress, Function, DDL_Create_view
-- @owner: wuxiaofeng 
DROP VIEW IF EXISTS street;
CREATE VIEW street AS
   SELECT r.name, r.thepath, c.cname AS cname
   FROM ONLY road r, real_city c
   WHERE c.outline ## r.thepath;