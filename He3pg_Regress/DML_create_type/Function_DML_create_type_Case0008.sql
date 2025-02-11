-- @testpoint: Regress, Function, DML_create_type
-- @owner: xuhaixia 
-- 创建类型 not_existing_type，失败（输入/输出函数不兼容）
-- 预期失败：函数 array_out(not_existing_type) 不存在
CREATE TYPE not_existing_type (INPUT = array_in,
    OUTPUT = array_out,
    ELEMENT = int,
    INTERNALLENGTH = 32);
ERROR:  function array_out(not_existing_type) does not exist