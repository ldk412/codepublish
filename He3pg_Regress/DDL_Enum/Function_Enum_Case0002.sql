-- @testpoint: Regress, Function, Enum
-- @owner: zhangtao

-- 设置搜索路径
SET search_path = collate_tests;


-- 验证创建的枚举类型是否正确，成功
SELECT COUNT(*) FROM pg_enum WHERE enumtypid = 'rainbow'::regtype;
