-- @testpoint: Regress, Function, DDL_Gist
-- @owner: zhangwenlin

-- 测试用例1：创建表并添加GiST索引
-- 用例描述：创建一个包含点类型数据的表，并为其添加GiST索引。
create table gist_point_tbl(id int4, p point);
create index gist_pointidx on gist_point_tbl using gist(p);
-- 预期结果：表和索引创建成功``。
`

### 测试用例2：验证GiST索引的fillfactor和buffering选项
```sql
