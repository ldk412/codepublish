-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- 测试 \if ... \endif（\elif 在 \else 之后）
\if false
\else
\elif
-- 预期结果：失败，提示 \elif: cannot occur after \else
\endif