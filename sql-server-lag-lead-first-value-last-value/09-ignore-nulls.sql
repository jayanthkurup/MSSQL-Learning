/* 09-ignore-nulls.sql
   Shows:    SQL Server 2022: IGNORE NULLS in LAG and LAST_VALUE (fill a missing reading).
   Requires: SQL Server 2022+, or Azure SQL Database / Managed Instance
   Video:    9:25

   Standalone: uses its own table variable.
   Expected results are in the comments. */

-- A sensor dropout leaves a NULL reading. IGNORE NULLS skips it.
DECLARE @Beats TABLE (BeatNo int PRIMARY KEY, Bpm int NULL);
INSERT INTO @Beats (BeatNo, Bpm) VALUES (1, 72), (2, 75), (3, NULL), (4, 90);

-- Expected PrevBeat:    NULL, 72, 75, NULL  (plain LAG sees the NULL)
-- Expected PrevKnown:   NULL, 72, 75, 75    (IGNORE NULLS skips it)
-- Expected FilledBpm:   72, 75, 75, 90      (carry the last reading forward)
SELECT BeatNo, Bpm,
       LAG(Bpm) OVER (ORDER BY BeatNo)              AS PrevBeat,
       LAG(Bpm) IGNORE NULLS OVER (ORDER BY BeatNo) AS PrevKnown,
       LAST_VALUE(Bpm) IGNORE NULLS OVER (ORDER BY BeatNo
                                          ROWS UNBOUNDED PRECEDING) AS FilledBpm
FROM @Beats
ORDER BY BeatNo;
GO
