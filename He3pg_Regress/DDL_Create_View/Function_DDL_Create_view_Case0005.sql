-- @testpoint: Regress, Function, DDL_Create_view
-- @owner: wuxiaofeng 
COMMENT ON VIEW noview IS 'no view'; -- 应该失败
COMMENT ON VIEW toyemp IS 'is a view';
COMMENT ON VIEW toyemp IS NULL;