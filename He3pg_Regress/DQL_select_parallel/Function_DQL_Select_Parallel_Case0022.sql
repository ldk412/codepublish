-- @testpoint: Regress, Function, Select_Parallel
-- @owner: ruanxiaodong

-- 测试并行节点的统计信息累积
-- 恢复默认的顺序扫描设置
reset enable_seqscan;

-- 禁用表 tenk2 的并行工作进程，以测试其对查询计划的影响
alter table tenk2 set (parallel_workers = 0);

-- 使用 EXPLAIN 分析查询计划，关闭时间、摘要和成本信息
-- 查询两个表 tenk1 和 tenk2，计算满足条件的行数
explain (analyze, timing off, summary off, costs off)
   select count(*) from tenk1, tenk2 where tenk1.hundred > 1
        and tenk2.thousand=0;

-- 恢复表 tenk2 的并行工作进程设置
alter table tenk2 reset (parallel_workers);

-- 恢复默认的工作内存设置
reset work_mem;

-- 创建一个函数，用于获取并行排序的统计信息
-- 函数返回查询计划的文本信息，并隐藏内存使用细节
create function explain_parallel_sort_stats() returns setof text
language plpgsql as
$$
declare ln text;
begin
    -- 遍历查询计划的每一行
    for ln in
        explain (analyze, timing off, summary off, costs off)
          select * from
          (select ten from tenk1 where ten < 100 order by ten) ss
          right join (values (1),(2),(3)) v(x) on true
    loop
        -- 替换内存使用信息为 "Memory: xxx"，隐藏具体数值
        ln := regexp_replace(ln, 'Memory: \S*',  'Memory: xxx');
        return next ln;
    end loop;
end;
$$;

-- 调用函数，获取并行排序的统计信息
select * from explain_parallel_sort_stats();

-- 恢复默认的索引扫描设置
reset enable_indexscan;

-- 恢复默认的哈希连接设置
reset enable_hashjoin;

-- 恢复默认的合并连接设置
reset enable_mergejoin;

-- 恢复默认的物化设置
reset enable_material;

-- 恢复默认的有效 I/O 并发设置
reset effective_io_concurrency;

-- 删除测试表 bmscantest（如果存在）
drop table bmscantest;

-- 删除之前创建的函数 explain_parallel_sort_stats
drop function explain_parallel_sort_stats();