-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- 测试 \if ... \endif（未匹配的 \elif）
\elif
-- 预期结果：失败，提示 \elif: no matching \if