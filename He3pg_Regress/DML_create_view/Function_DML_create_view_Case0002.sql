-- @testpoint: Regress, Function, DML_create_view
-- @owner: xuhaixia 
-- 创建视图 iexit，成功
CREATE VIEW iexit AS
   SELECT ih.name, ih.thepath,
	interpt_pp(ih.thepath, r.thepath) AS exit
   FROM ihighway ih, ramp r
   WHERE ih.thepath ## r.thepath;