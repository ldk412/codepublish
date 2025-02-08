-- @testpoint: Regress, Function, Aggregates
-- @owner: zhangwenlin
-- 数据准备
DROP TABLE IF EXISTS onek;
DROP TABLE IF EXISTS aggtest;
DROP TABLE IF EXISTS student;
DROP TABLE IF EXISTS person;

CREATE TABLE onek (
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
CREATE TABLE aggtest (
                         a 			int2,
                         b			float4
);
CREATE TABLE person (
                        name 		text,
                        age			int4,
                        location 	point
);
CREATE TABLE student (
                         gpa 		float8
) INHERITS (person);


-- 计算表 onek 中列 four 的最大值，成功
SELECT max(four) AS max_3 FROM onek;

-- 计算表 aggtest 中列 a 的最大值，成功
SELECT max(a) AS max_100 FROM aggtest;

-- 计算表 aggtest 中列 b 的最大值，成功
SELECT max(aggtest.b) AS max_324_78 FROM aggtest;

-- 计算表 student 中列 gpa 的最大值，成功
SELECT max(student.gpa) AS max_3_7 FROM student;

-- 清理环境
DROP TABLE IF EXISTS student;
DROP TABLE IF EXISTS person;
