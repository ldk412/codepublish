-- @testpoint: Regress, Function, Enum
-- @owner: zhangtao

-- 设置搜索路径
SET search_path = collate_tests;

-- 创建新的枚举类型，成功
CREATE TYPE planets AS ENUM ('venus', 'earth', 'mars');



