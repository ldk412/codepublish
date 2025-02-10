-- @testpoint: Regress, Function, Tsrf
-- @owner: lijing3 
-- SRF 在窗口函数后计算，预期成功
SELECT id,lag(id) OVER(), count(*) OVER(), generate_series(1,3) FROM few;
-- 除非引用 SRF
SELECT SUM(count(*)) OVER(PARTITION BY generate_series(1,3) ORDER BY generate_series(1,3)), generate_series(1,3) g FROM few GROUP BY g;