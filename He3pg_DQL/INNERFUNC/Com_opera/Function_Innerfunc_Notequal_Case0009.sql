-- @owner: yuchen
-- @testpoint: 比较操作符<>，数值类型
-- 数值类型
SELECT 222::int <> 221::int;
SELECT -222::SMALLINT <> 221::SMALLINT;
SELECT -222::INTEGER <> 221::INTEGER;
SELECT -222::bigint <> 221::bigint;
SELECT -222::INTEGER <> 221::INTEGER;
SELECT 0::BIGINT <> -1::BIGINT;