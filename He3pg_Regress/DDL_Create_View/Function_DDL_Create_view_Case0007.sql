-- @testpoint: Regress, Function, DDL_Create_view
-- @owner: wuxiaofeng 
DROP VIEW IF EXISTS key_dependent_view_no_cols;
CREATE VIEW key_dependent_view_no_cols AS
   SELECT FROM view_base_table GROUP BY key HAVING length(data) > 0;