-- @testpoint: Regress, Function, Tsrf
-- @owner: lijing3 
-- SRF 在条件表达式中，预期失败
SELECT q1, case when q1 > 0 then generate_series(1,3) else 0 end FROM int8_tbl;
SELECT q1, coalesce(generate_series(1,3), 0) FROM int8_tbl;