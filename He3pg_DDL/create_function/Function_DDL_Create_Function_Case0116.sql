-- @testpoint:创建函数，移除错误的 ROWS 关键字;合理报错
-- @owner: lvweijie
-- 先删除可能存在的同名函数
DROP FUNCTION IF EXISTS compute;
-- 创建函数
CREATE FUNCTION compute(i int, out result_1 bigint, out result_2 bigint)
returns SETOF RECORD
as $$
begin
    result_1 := i + 1;
    result_2 := i * 10;
    return next;
end;
$$language plpgsql;

/
-- 调用函数，仅传递两个参数
SELECT compute(8);


-- 删除函数
DROP FUNCTION compute;