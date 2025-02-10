-- @testpoint: Regress, Function, Tsrf
-- @owner: lijing3 
-- SRF 在子查询中，预期成功
SELECT sum((3 = ANY(SELECT generate_series(1,4)))::int);
SELECT sum((3 = ANY(SELECT lag(x) over(order by x)
                    FROM generate_series(1,4) x))::int);