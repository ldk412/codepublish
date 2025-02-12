-- @owner: yuchen
-- @testpoint: 函数svals(hstore)，获取hstore中的值，不支持，合理报错

select svals('"aa"=>"bb"');
select svals('a=>1,b=>2');
select svals('a=>1,b=>2,c=>3');

