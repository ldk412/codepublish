-- @testpoint: Regress, Function, DML_create_type
-- @owner: xuhaixia 
-- 创建已存在的类型 text_w_default 的壳类型，失败
-- 预期失败：类型 "text_w_default" 已经存在
CREATE TYPE text_w_default;
ERROR:  type "text_w_default" already exists