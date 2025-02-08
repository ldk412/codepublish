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

-- 测试涉及 PARAM_EXEC 参数和最小/最大索引优化的测试用例，成功
select * from (
                  select max(unique1) from tenk1 as a
                  where exists (select 1 from tenk1 as b where b.thousand = a.unique2)
              ) ss;



-- 清理测试数据
DROP TABLE IF EXISTS tenk1;

