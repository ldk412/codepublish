-- @testpoint: Regress, Function, Json
-- @owner: zhangtao 
--用例描述：测试 JSON 时间戳
--to_json，成功
select to_json(timestamp '2014-05-28 12:22:35.614298');

--设置时区并测试 timestamptz，成功
BEGIN;
SET LOCAL TIME ZONE 10.5;
select to_json(timestamptz '2014-05-28 12:22:35.614298-04');
SET LOCAL TIME ZONE -8;
select to_json(timestamptz '2014-05-28 12:22:35.614298-04');
COMMIT;

--to_json，成功
select to_json(date '2014-05-28');

--to_json，成功
select to_json(date 'Infinity');

--to_json，成功
select to_json(date '-Infinity');

--to_json，成功
select to_json(timestamp 'Infinity');

--to_json，成功
select to_json(timestamp '-Infinity');

--to_json，成功
select to_json(timestamptz 'Infinity');

--to_json，成功
select to_json(timestamptz '-Infinity');