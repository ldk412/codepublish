-- @testpoint: minus�ؼ��֣��ɹ�
-- @owner: fanfada

set compatible_mode to oracle;
show compatible_mode;
select * from generate_series(1, 3) g(i) minus select * from generate_series(1, 3) g(i) where i = 1;
select * from generate_series(1, 3) g(i) minus select * from generate_series(3, 5) g(i);
set compatible_mode to pg;
