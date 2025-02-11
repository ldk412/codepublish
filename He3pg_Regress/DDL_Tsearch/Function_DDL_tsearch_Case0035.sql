-- @testpoint: Regress, Function, DDL_tsearch
-- @owner: chaiziqi

-- 测试用例35：测试websearch_to_tsquery函数的引号，预期成功
select websearch_to_tsquery('english', '"pg_class pg');
-- select websearch_to_tsquery('english', 'pg_class pg"');
-- select websearch_to_tsquery('english', '"pg_class pg"');
-- select websearch_to_tsquery('english', 'abc "pg_class pg"');
-- select websearch_to_tsquery('english', '"pg_class pg" def');
-- select websearch_to_tsquery('english', 'abc "pg pg_class pg" def');
-- select websearch_to_tsquery('english', ' or "pg pg_class pg" or ');
-- select websearch_to_tsquery('english', '""pg pg_class pg""');
-- select websearch_to_tsquery('english', 'abc """"" def');
-- select websearch_to_tsquery('english', 'cat -"fat rat"');
-- select websearch_to_tsquery('english', 'cat -"fat rat" cheese');
-- select websearch_to_tsquery('english', 'abc "def -"');
-- select websearch_to_tsquery('english', 'abc "def :"');
--
-- select websearch_to_tsquery('english', '"A fat cat" has just eaten a -rat.');
-- select websearch_to_tsquery('english', '"A fat cat" has just eaten OR !rat.');
-- select websearch_to_tsquery('english', '"A fat cat" has just (+eaten OR -rat)');
--
-- select websearch_to_tsquery('english', 'this is ----fine');
-- select websearch_to_tsquery('english', '(()) )))) this ||| is && -fine, "dear friend" OR good');
-- select websearch_to_tsquery('english', 'an old <-> cat " is fine &&& too');
--
-- select websearch_to_tsquery('english', '"A the" OR just on');
-- select websearch_to_tsquery('english', '"a fat cat" ate a rat');

-- select to_tsvector('english', 'A fat cat ate a rat') @@
-- 	websearch_to_tsquery('english', '"a fat cat" ate a rat');

select to_tsvector('english', 'A fat grey cat ate a rat') @@
	websearch_to_tsquery('english', '"a fat cat" ate a rat');

