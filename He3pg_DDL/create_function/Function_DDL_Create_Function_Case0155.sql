-- @testpoint: 含有 inout 类型参数的函数,在另一个函数中调用该函数,调用 inout 参数
-- @owner: lvweijie

-- step01: 创建一个函数 inout 的函数,调用该函数 expect: 成功
DROP FUNCTION IF EXISTS t_ddl_create_fun_0155;
CREATE OR REPLACE FUNCTION t_ddl_create_fun_0155(i int, inout result_1 bigint, out result_2 bigint)
RETURNS SETOF RECORD
AS $$
BEGIN
    result_1 = result_1 + 1;
    result_2 = i * 10;
    RETURN NEXT;
END;
$$ LANGUAGE plpgsql;


-- 调用 t_ddl_create_fun_0155 函数
SELECT t_ddl_create_fun_0155(1, 2);


-- step02: 创建另一个函数,调用函数 1,调用 inout 参数,调用该函数 expect: 成功
DROP FUNCTION IF EXISTS t_ddl_create_fun_0155_01;
CREATE OR REPLACE FUNCTION t_ddl_create_fun_0155_01(i int)
RETURNS void
AS $$
DECLARE
    -- 用于存储 t_ddl_create_fun_0155 的 INOUT 和 OUT 参数结果
    local_result_1 bigint := 0;
    local_result_2 bigint;
BEGIN
    -- 调用 t_ddl_create_fun_0155 并存储结果
    SELECT INTO local_result_1, local_result_2 t_ddl_create_fun_0155(i, local_result_1);
END;
$$ LANGUAGE plpgsql;

-- step03: 清理环境 expect: 成功
DROP FUNCTION t_ddl_create_fun_0155;