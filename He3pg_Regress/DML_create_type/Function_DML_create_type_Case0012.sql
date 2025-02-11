-- @testpoint: Regress, Function, DML_create_type
-- @owner: xuhaixia 
-- 测试 format_type 函数，成功
SELECT format_type('varchar'::regtype, 42);
-- 输出：
--       format_type      
-- -----------------------
--  character varying(38)
-- (1 row)

SELECT format_type('bpchar'::regtype, null);
-- 输出：
--  format_type 
-- -------------
--  character
-- (1 row)

SELECT format_type('bpchar'::regtype, -1);
-- 输出：
--  format_type 
-- -------------
--  bpchar
-- (1 row)