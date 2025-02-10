-- @testpoint: Regress, Function, DML_copy2
-- @owner: xuhaixia 
-- 使用 COPY 的各种选项，成功
COPY x (b, c, d, e) from stdin with oids delimiter ',' null 'x';
COPY x from stdin WITH DELIMITER AS ';' NULL AS '';
COPY x from stdin WITH DELIMITER AS ':' NULL AS E'\\X' ENCODING 'sql_ascii';