-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- 测试 \if ... \endif（未匹配的 \else）
\else
-- 预期结果：失败，提示 \else: no matching \if