-- @testpoint: Regress, Function, Aggregates
-- @owner: zhangwenlin 
-- 计算表 onek 中列 four 的总和，成功
SELECT sum(four) AS sum_1500 FROM onek;

-- 计算表 aggtest 中列 a 的总和，成功
SELECT sum(a) AS sum_198 FROM aggtest;

-- 计算表 aggtest 中列 b 的总和，成功
SELECT sum(b) AS avg_431_773 FROM aggtest;

-- 计算表 student 中列 gpa 的总和，成功
SELECT sum(gpa) AS avg_6_8 FROM ONLY student;