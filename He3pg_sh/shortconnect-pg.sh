#!/bin/bash

while /bin/true; do
    PGPASSFILE=/root/zwtest/pgpass psql -h 10.175.15.123 -p 32054 -U admin zwtest << EOF
INSERT INTO public.mytest (id, val) VALUES (1, now());
SELECT * FROM public.mytest order by val desc LIMIT 1;
EOF
    sleep 1
done