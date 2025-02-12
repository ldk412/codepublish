-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例3: 测试COPY操作对域的约束。预期结果：失败
--Step1: 测试COPY失败（varchar超长）
COPY basictest (testvarchar) FROM stdin; -- 应失败
notsoshorttext
\.


--Step2: 查询表数据
SELECT * FROM basictest;



