-- @owner: linruichao
-- @testpoint: 创建gin索引，验证参数gin_fuzzy_search_limit是否生效

--step1:建表并插入数据
drop table if exists warehouse;
create table warehouse (no int, name text); 
insert into warehouse select id, 'China ' || random()::text from (SELECT * FROM generate_series(1,2000000) AS id) AS x;

--step2:创建索引
drop index if exists i_test_0262;
create index i_test_0262 on warehouse using gin(to_tsvector('english', name)); 

--step3:手动执行vacuum，将暂存在pending list的索引合并到主索引
vacuum full warehouse;

--step4:设置gin_fuzzy_search_limit，表示期望返回结果集大小在10条左右，关闭顺序扫描，强制查询走gin索引
set gin_fuzzy_search_limit=10; 
set enable_seqscan=off;

--step5:查询表数据
select * from warehouse where to_tsvector('english', name) @@ to_tsquery('english', 'China') limit 1;

--step6:清理环境
drop table warehouse cascade;
reset gin_fuzzy_search_limit;
reset enable_seqscan;