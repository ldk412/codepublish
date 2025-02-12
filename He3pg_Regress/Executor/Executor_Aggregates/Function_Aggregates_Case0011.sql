-- @testpoint: Regress, Function, Aggregates
-- @owner: zhangwenlin
-- 创建表tenk1
DROP TABLE IF EXISTS tenk1;
CREATE TABLE tenk1 (
                       unique1		int4,
                       unique2		int4,
                       two			int4,
                       four		int4,
                       ten			int4,
                       twenty		int4,
                       hundred		int4,
                       thousand	int4,
                       twothousand	int4,
                       fivethous	int4,
                       tenthous	int4,
                       odd			int4,
                       even		int4,
                       stringu1	name,
                       stringu2	name,
                       string4		name
);


-- 测试子查询中的聚合函数，成功
select
  (select max((select i.unique2 from tenk1 i where i.unique1 = o.unique1)))
from tenk1 o;


-- 清理测试数据
DROP TABLE IF EXISTS tenk1;