-- @testpoint: Regress, Function, DML_create_type
-- @owner: xuhaixia 
-- 创建函数 base_fn_in 和 base_fn_out，成功
CREATE FUNCTION base_fn_in(cstring) RETURNS opaque AS 'boolin'
    LANGUAGE internal IMMUTABLE STRICT;

CREATE FUNCTION base_fn_out(opaque) RETURNS opaque AS 'boolout'
    LANGUAGE internal IMMUTABLE STRICT;

-- 创建类型 base_type，成功
CREATE TYPE base_type(INPUT = base_fn_in, OUTPUT = base_fn_out);

-- 尝试删除函数 base_fn_in，失败（依赖关系）
-- 预期失败：不能删除函数 base_fn_in(cstring)，因为其他对象依赖于它
DROP FUNCTION base_fn_in(cstring);
ERROR:  cannot drop function base_fn_in(cstring) because other objects depend on it
DETAIL:  type base_type depends on function base_fn_in(cstring)
function base_fn_out(base_type) depends on type base_type
HINT:  Use DROP ... CASCADE to drop the dependent objects too.

-- 尝试删除函数 base_fn_out，失败（函数不存在）
-- 预期失败：函数 base_fn_out(opaque) 不存在
DROP FUNCTION base_fn_out(opaque);
ERROR:  function base_fn_out(opaque) does not exist

-- 尝试删除类型 base_type，失败（依赖关系）
-- 预期失败：不能删除类型 base_type，因为其他对象依赖于它
DROP TYPE base_type;
ERROR:  cannot drop type base_type because other objects depend on it
DETAIL:  function base_fn_out(base_type) depends on type base_type
function base_fn_in(cstring) depends on type base_type
HINT:  Use DROP ... CASCADE to drop the dependent objects too.

-- 删除类型 base_type 及其依赖对象，成功
DROP TYPE base_type CASCADE;
NOTICE:  drop cascades to 2 other objects
DETAIL:  drop cascades to function base_fn_out(base_type)
drop cascades to function base_fn_in(cstring)