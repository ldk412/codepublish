-- @testpoint: Regress, Function, DDL_create_cast
-- @owner: xuhaixia 
-- 创建测试函数，成功
CREATE FUNCTION casttestfunc(casttesttype) RETURNS int4 LANGUAGE SQL AS
$$ SELECT 1; $$;

-- 测试函数调用，预期失败（没有类型转换）
SELECT casttestfunc('foo'::text);
-- 预期错误：ERROR: function casttestfunc(text) does not exist
-- 预期提示：HINT: No function matches the given name and argument types. You might need to add explicit type casts.