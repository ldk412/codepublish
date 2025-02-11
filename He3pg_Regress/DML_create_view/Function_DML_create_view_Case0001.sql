-- @testpoint: Regress, Function, DML_create_view
-- @owner: xuhaixia 
-- 创建视图 street，成功
CREATE VIEW street AS
   SELECT r.name, r.thepath, c.cname AS cname
   FROM ONLY road r, real_city c
   WHERE c.outline ## r.thepath;