-- @owner chenyingrui
-- @testpoint:修改函数的返回函数-修改返回行数为不合理数值

--创建返回集合的函数
drop FUNCTION if EXISTS compute (i int, out result_1 bigint, out result_2 bigint);
CREATE  FUNCTION compute(i int, out result_1 bigint, out result_2 bigint)
    returns SETOF RECORD
as $$
begin
    result_1 = i + 1;
    result_2 = i * 10;
    return next;
end;
$$language plpgsql
    rows 5;
/

--修改返回行数是0,合理报错ERROR: ROWS must be positive
alter function compute(i int, out result_1 bigint, out result_2 bigint) rows 0;

--修改返回行数是-4,合理报错ERROR: ROWS must be positive
alter function compute(i int, out result_1 bigint, out result_2 bigint) rows 0;

--修改返回行数是非数字,合理报错ERROR: syntax error at or near "$"
alter function compute(i int, out result_1 bigint, out result_2 bigint) rows 2$;

drop FUNCTION compute (i int, out result_1 bigint, out result_2 bigint);
