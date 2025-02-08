-- @testpoint: Regress, Function, DML_copy2
-- @owner: xuhaixia 
-- 成功执行 COPY 操作
COPY x (a, b, c, d, e) from stdin;
COPY x (b, d) from stdin;
COPY x (b, d) from stdin;
COPY x (a, b, c, d, e) from stdin;

-- 预期失败：列 "xyz" 不存在
COPY x (xyz) from stdin;
ERROR:  column "xyz" of relation "x" does not exist

-- 预期失败：列 "d" 重复指定
COPY x (a, b, c, d, e, d, c) from stdin;
ERROR:  column "d" specified more than once

-- 预期失败：缺少数据
COPY x from stdin;
ERROR:  invalid input syntax for integer: ""
CONTEXT:  COPY x, line 1, column a: ""

COPY x from stdin;
ERROR:  missing data for column "e"
CONTEXT:  COPY x, line 1: "2000	230	23	23"

COPY x from stdin;
ERROR:  missing data for column "e"
CONTEXT:  COPY x, line 1: "2001	231	\N	\N"

-- 预期失败：多余数据
COPY x from stdin;
ERROR:  extra data after last expected column
CONTEXT:  COPY x, line 1: "2002	232	40	50	60	70	80"