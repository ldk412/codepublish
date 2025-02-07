-- @testpoint: 嵌套函数使用
-- @owner: fanfada

-- 创建被嵌套的函数
drop function if exists array_union(arr1 ANYARRAY, arr2 ANYARRAY);
CREATE FUNCTION array_union(arr1 anyarray, arr2 anyarray)
    RETURNS anyarray AS $$
BEGIN
    RETURN array(SELECT DISTINCT unnest(arr1) UNION SELECT DISTINCT unnest(arr2));
END;
$$ LANGUAGE plpgsql;
/

--step1:创建嵌套系统函数的聚合函数 expect:成功
drop aggregate if exists a_aggregate_case0028(anyarray) cascade;
create aggregate a_aggregate_case0028(anyarray)
(
  sfunc = array_union,
  stype = anyarray,
  initcond= '{}'
);

--step2:创建表并插入数据 expect:成功
drop table if exists t_aggregate_case0028;
create table t_aggregate_case0028(id int);
insert into t_aggregate_case0028 values (1),(2),(3);

--step3:调用函数 expect:成功
select a_aggregate_case0028(array[id]) from t_aggregate_case0028;

--step4:清理环境 expect:成功
drop table if exists t_aggregate_case0028;
drop aggregate if exists a_aggregate_case0028(anyarray) cascade;
drop function array_union(arr1 ANYARRAY, arr2 ANYARRAY);
