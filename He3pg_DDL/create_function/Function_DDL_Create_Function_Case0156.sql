-- @testpoint: 含有 out 类型参数的函数，在另一个函数中调用 
-- @owner: lvweijie

-- step01: 创建一个带 out 类型参数的函数,调用该函数 expect: 成功
DROP FUNCTION IF EXISTS t_ddl_create_fun_0156;
CREATE OR REPLACE FUNCTION t_ddl_create_fun_0156(i int, out result_1 bigint, out result_2 bigint)
RETURNS SETOF RECORD
AS $$
BEGIN
    result_1 = i + 1;
    result_2 = i * 10;
    RETURN NEXT;
END;
$$ LANGUAGE plpgsql;
/

-- 调用 t_ddl_create_fun_0156 函数
SELECT t_ddl_create_fun_0156(1);


-- step02: 创建一个函数调用步骤 1 中的函数,调用该函数 expect: 成功
DROP FUNCTION IF EXISTS t_ddl_create_fun_0156_01;
CREATE OR REPLACE FUNCTION t_ddl_create_fun_0156_01(i int)
RETURNS void 
AS $$
DECLARE
    local_result_1 bigint;
    local_result_2 bigint;
BEGIN
    -- 使用 SELECT 语句调用 t_ddl_create_fun_0156 并存储结果
    SELECT * INTO local_result_1, local_result_2 FROM t_ddl_create_fun_0156(i);
END;
$$ LANGUAGE plpgsql;
/

-- 调用 t_ddl_create_fun_0156_01 函数
SELECT t_ddl_create_fun_0156_01(1);


-- step03: 清理环境 expect: 成功
DROP FUNCTION t_ddl_create_fun_0156;
DROP FUNCTION t_ddl_create_fun_0156_01;