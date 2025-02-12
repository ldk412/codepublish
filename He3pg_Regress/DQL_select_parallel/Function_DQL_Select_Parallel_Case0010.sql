-- @testpoint: Regress, Function, Select_Parallel
-- @owner: ruanxiaodong

-- 创建一个受限并行函数，返回输入值
DROP FUNCTION IF EXISTS sp_parallel_restricted(int);
CREATE FUNCTION sp_parallel_restricted(int) RETURNS int AS
$$
BEGIN
  RETURN $1;
END
$$ LANGUAGE plpgsql PARALLEL RESTRICTED;

-- 测试受限并行函数是否不会在工作进程中运行
-- 预期：成功

alter table tenk1 set (parallel_workers = 4);
explain (verbose, costs off)
select sp_parallel_restricted(unique1) from tenk1
  where stringu1 = 'GRAAAA' order by 1;

-- 预期输出
-- Sort
--   Output: (sp_parallel_restricted(unique1))
--   Sort Key: (sp_parallel_restricted(tenk1.unique1))
--   ->  Seq Scan on public.tenk1
--         Output: sp_parallel_restricted(unique1)
--         Filter: (tenk1.stringu1 = 'GRAAAA'::name)