-- @testpoint: Regress, Function, Subselect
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

-- 测试 IN-join 处理与子查询提升的交互，成功
select count(distinct ss.ten) from
    (select ten from tenk1 a
     where unique1 IN (select distinct hundred from tenk1 b)) ss;



-- 清理测试数据
DROP TABLE IF EXISTS tenk1;
