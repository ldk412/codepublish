-- @testpoint: Regress, Function, DQL_Select_view, 创建角色和函数
-- @owner: sunhuiying

--step1：创建角色和函数；expect：成功
CREATE ROLE regress_alice;

CREATE FUNCTION f_leak(text)
RETURNS bool LANGUAGE 'plpgsql' COST 0.0000001
AS $$
BEGIN
    RAISE NOTICE 'f_leak => %', $1;
    RETURN true;
END
$$;

-- expect：创建角色和函数成功

--step2：清理环境；expect：成功
DROP FUNCTION f_leak(text);
DROP ROLE regress_alice;