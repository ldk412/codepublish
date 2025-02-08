-- @testpoint: Regress, Function, SQL_Join, 外连接测试
-- @owner: sunhuiying 
--step1: 创建临时表 a、b 和 c；expect: 成功
CREATE TEMP TABLE a (code CHAR NOT NULL, CONSTRAINT a_pk PRIMARY KEY (code));
CREATE TEMP TABLE b (a CHAR NOT NULL, num INTEGER NOT NULL, CONSTRAINT b_pk PRIMARY KEY (a, num));
CREATE TEMP TABLE c (name CHAR NOT NULL, a CHAR, CONSTRAINT c_pk PRIMARY KEY (name));

--step2: 插入数据；expect: 成功
INSERT INTO a (code) VALUES ('p'), ('q');
INSERT INTO b (a, num) VALUES ('p', 1), ('p', 2);
INSERT INTO c (name, a) VALUES ('A', 'p'), ('B', 'q'), ('C', NULL);

--step3: 查询数据；expect: 返回 3 行
SELECT c.name, ss.code, ss.b_cnt, ss.const
FROM c LEFT JOIN
  (SELECT a.code, COALESCE(b_grp.cnt, 0) AS b_cnt, -1 AS const
   FROM a LEFT JOIN
     (SELECT a, COUNT(1) AS cnt FROM b GROUP BY a) AS b_grp
     ON a.code = b_grp.a
  ) AS ss
  ON (c.a = ss.code)
ORDER BY c.name;

--step4: 清理临时表和视图；expect: 成功
DROP TABLE a;
DROP TABLE b;
DROP TABLE c;