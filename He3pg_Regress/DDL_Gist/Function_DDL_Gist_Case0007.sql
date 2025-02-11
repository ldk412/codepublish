-- @testpoint: Regress, Function, DDL_Gist
-- @owner: zhangwenlin

-- 测试用例7：创建表并插入数据用于索引测试
-- 用例描述：创建一个包含box、point和circle类型的表，并插入测试数据。
create table gist_tbl (b box, p point, c circle);
insert into gist_tbl
select box(point(0.05*i, 0.05*i), point(0.05*i, 0.05*i)),
       point(0.05*i, 0.05*i),
       circle(point(0.05*i, 0.05*i), 1.0)
from generate_series(0,10000) as i;
vacuum analyze gist_tbl;
-- 预期结果：表和数据插入成功。
测试用例8：验证point类型的GiST索引的Index-only扫描

