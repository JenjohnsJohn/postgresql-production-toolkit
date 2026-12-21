BEGIN;
SET LOCAL lock_timeout = '2s';
SET LOCAL statement_timeout = '10s';
SELECT pid, wait_event, pg_blocking_pids(pid) AS blockers
FROM pg_stat_activity
WHERE datname=current_database() AND wait_event_type='Lock'
ORDER BY pid;
CREATE TEMP TABLE demo_queue(id integer PRIMARY KEY, ready boolean NOT NULL);
INSERT INTO demo_queue SELECT i, i%10=0 FROM generate_series(1,1000) AS i;
SAVEPOINT maintenance;
CREATE INDEX demo_ready ON demo_queue(id) WHERE ready;
ANALYZE demo_queue;
EXPLAIN SELECT id FROM demo_queue WHERE ready ORDER BY id LIMIT 5;
DO $$
BEGIN
    IF (SELECT count(*) FROM demo_queue WHERE ready) <> 100 THEN
        RAISE EXCEPTION 'unexpected queue size';
    END IF;
END $$;
ROLLBACK TO maintenance;
DO $$
BEGIN
    IF to_regclass('pg_temp.demo_ready') IS NOT NULL THEN
        RAISE EXCEPTION 'index rollback failed';
    END IF;
END $$;
ROLLBACK;
