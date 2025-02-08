-- @testpoint: Regress, Function, DDL_Create_view
-- @owner: wuxiaofeng 
DROP TABLE IF EXISTS view_base_table;
CREATE TABLE view_base_table (key int PRIMARY KEY, data varchar(20));

DROP VIEW IF EXISTS key_dependent_view;
CREATE VIEW key_dependent_view AS
   SELECT * FROM view_base_table GROUP BY key;

ALTER TABLE view_base_table DROP CONSTRAINT view_base_table_pkey;  -- 应该失败