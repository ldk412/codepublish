-- @testpoint: Regress, Function, DDL_Alter_Table2
-- @owner: lidiankun

-- 测试用例86: 测试ALTER TABLE重写时保留聚簇索引
-- Step1: 创建表并添加主键
CREATE TABLE alttype_cluster (a int);
ALTER TABLE alttype_cluster ADD PRIMARY KEY (a);
-- 预期结果：成功

-- Step2: 创建索引并聚簇
CREATE INDEX alttype_cluster_ind ON alttype_cluster (a);
ALTER TABLE alttype_cluster CLUSTER ON alttype_cluster_ind;
-- 预期结果：成功

-- Step3: 检查索引聚簇状态
SELECT indexrelid::regclass, indisclustered FROM pg_index
WHERE indrelid = 'alttype_cluster'::regclass
ORDER BY indexrelid::regclass::text;
-- 预期结果：成功

-- Step4: 修改列类型并检查聚簇状态
ALTER TABLE alttype_cluster ALTER a TYPE bigint;
SELECT indexrelid::regclass, indisclustered FROM pg_index
WHERE indrelid = 'alttype_cluster'::regclass
ORDER BY indexrelid::regclass::text;
-- 预期结果：成功

-- Step5: 清理测试环境
DROP TABLE alttype_cluster;
-- 预期结果：成功



