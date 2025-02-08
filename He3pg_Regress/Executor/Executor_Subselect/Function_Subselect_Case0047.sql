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


-- 测试涉及 PARAM_EXEC 参数的查询，成功
SELECT * FROM (
                  SELECT max(unique1) FROM tenk1 AS a
                  WHERE EXISTS (SELECT 1 FROM tenk1 AS b WHERE b.thousand = a.unique2)
              ) ss;


-- 清理测试数据
DROP TABLE IF EXISTS tenk1
