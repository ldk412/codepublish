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

-- 测试函数是否正常工作
SELECT sp_parallel_restricted(10); -- 预期返回 10