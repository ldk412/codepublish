-- @testpoint: Regress, Function, DML_create_type
-- @owner: xuhaixia 
-- 创建自定义类型 widget，成功
CREATE TYPE widget (
   internallength = 24,
   input = widget_in,
   output = widget_out,
   typmod_in = numerictypmodin,
   typmod_out = numerictypmodout,
   alignment = double
);

-- 创建自定义类型 city_budget，成功
CREATE TYPE city_budget (
   internallength = 16,
   input = int44in,
   output = int44out,
   element = int4,
   category = 'x',   -- just to verify the system will take it
   preferred = true  -- ditto
);