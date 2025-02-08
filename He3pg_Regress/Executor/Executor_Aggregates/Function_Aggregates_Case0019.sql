-- @testpoint: Regress, Function, Aggregates
-- @owner: zhangwenlin 
-- 创建视图 agg_view1，成功
create view agg_view1 as
  select aggfns(a,b,c)
    from (values (1,3,'foo'),(0,null,null),(2,2,'bar'),(3,1,'baz')) v(a,b,c);

-- 查询视图 agg_view1，成功
select * from agg_view1;

-- 查询视图定义，成功
select pg_get_viewdef('agg_view1'::regclass);

-- 替换视图 agg_view1，成功
create or replace view agg_view1 as
  select aggfns(distinct a,b,c)
    from (values (1,3,'foo'),(0,null,null),(2,2,'bar'),(3,1,'baz')) v(a,b,c),
         generate_series(1,3) i;

-- 查询视图 agg_view1，成功
select * from agg_view1;

-- 查询视图定义，成功
select pg_get_viewdef('agg_view1'::regclass);

-- 替换视图 agg_view1，成功
create or replace view agg_view1 as
  select aggfns(distinct a,b,c order by b)
    from (values (1,3,'foo'),(0,null,null),(2,2,'bar'),(3,1,'baz')) v(a,b,c),
         generate_series(1,3) i;

-- 查询视图 agg_view1，成功
select * from agg_view1;

-- 查询视图定义，成功
select pg_get_viewdef('agg_view1'::regclass);

-- 替换视图 agg_view1，成功
create or replace view agg_view1 as
  select aggfns(a,b,c order by b+1)
    from (values (1,3,'foo'),(0,null,null),(2,2,'bar'),(3,1,'baz')) v(a,b,c);

-- 查询视图 agg_view1，成功
select * from agg_view1;

-- 查询视图定义，成功
select pg_get_viewdef('agg_view1'::regclass);

-- 替换视图 agg_view1，成功
create or replace view agg_view1 as
  select aggfns(a,a,c order by b)
    from (values (1,3,'foo'),(0,null,null),(2,2,'bar'),(3,1,'baz')) v(a,b,c);

-- 查询视图 agg_view1，成功
select * from agg_view1;

-- 查询视图定义，成功
select pg_get_viewdef('agg_view1'::regclass);

-- 替换视图 agg_view1，成功
create or replace view agg_view1 as
  select aggfns(a,b,c order by c using ~<~)
    from (values (1,3,'foo'),(0,null,null),(2,2,'bar'),(3,1,'baz')) v(a,b,c);

-- 查询视图 agg_view1，成功
select * from agg_view1;

-- 查询视图定义，成功
select pg_get_viewdef('agg_view1'::regclass);

-- 替换视图 agg_view1，成功
create or replace view agg_view1 as
  select aggfns(distinct a,b,c order by a,c using ~<~,b)
    from (values (1,3,'foo'),(0,null,null),(2,2,'bar'),(3,1,'baz')) v(a,b,c),
         generate_series(1,2) i;

-- 查询视图 agg_view1，成功
select * from agg_view1;

-- 查询视图定义，成功
select pg_get_viewdef('agg_view1'::regclass);

-- 删除视图 agg_view1，成功
drop view agg_view1;