-- @testpoint: Regress, Function, DML_copy2
-- @owner: xuhaixia 
-- 测试 COPY 输出，成功
COPY x TO stdout;
COPY x (c, e) TO stdout;
COPY x (b, e) TO stdout WITH NULL 'I''m null';