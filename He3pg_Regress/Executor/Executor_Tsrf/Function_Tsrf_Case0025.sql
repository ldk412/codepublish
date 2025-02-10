-- @testpoint: Regress, Function, Tsrf
-- @owner: lijing3 
-- SRF 在窗口函数参数中，预期失败
SELECT min(generate_series(1, 3)) OVER() FROM few;