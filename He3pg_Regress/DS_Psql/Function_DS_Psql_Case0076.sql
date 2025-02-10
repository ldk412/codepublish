-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- 测试 \if ... \endif（重复的 \else）
\if true
\else
\else
-- 预期结果：失败，提示 \else: cannot occur after \else
\endif