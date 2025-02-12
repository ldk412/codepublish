-- @owner: yuchen
-- @testpoint: 比较操作符<>，可以隐式转换的不同类型
-- 可以隐式转换的不同类型间比较
select '123'::CHAR <> '125'::varchar as result;
select '125'::CHAR <> '125'::varchar as result;
select '126'::CHAR <> '125'::varchar as result;
select '012'::CHAR <> '125'::varchar as result;
select '2129'::CHAR <> '125'::varchar as result;
select '1129'::CHAR <> '125'::varchar as result;
select '123'::CHAR <> '125'::text as result;
select '123'::varchar <> '123'::CHAR as result;
select '123'::varchar <> '123'::text as result;
select '123'::text <> '123'::CHAR as result;
select '123'::text <> '123'::varchar as result;