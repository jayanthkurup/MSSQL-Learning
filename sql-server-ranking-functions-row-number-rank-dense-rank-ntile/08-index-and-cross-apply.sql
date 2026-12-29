/* 08-index-and-cross-apply.sql
   Shows:    what the video names for large tables: an index on AgeGroup and FinishTime,
             including Runner, so the ranking needs no Sort; and the top 3 per group
             written with CROSS APPLY and TOP, which reads only the first rows of each group.
   Requires: SQL Server 2005+ (series: SQL Server 2008+ or Azure SQL)
   Video:    5:55

   Run 01-setup-race-results.sql first, in the same query window. Turn on the actual
   execution plan (Ctrl+M in SSMS): in 06 a Sort comes before the ranking; here the
   rows come from the index already in order. The small Sort left at the end of each
   plan is the final ORDER BY of the six result rows. */

CREATE INDEX IX_Results_Group_Time ON #Results (AgeGroup, FinishTime) INCLUDE (Runner);

-- 1. The query from 06, now with the rows read in order from the index.
-- Expected 6 rows: Masters Eli 1, Fay 2, Gus 2; Open Ana 1, Ben 1, Cara 3
WITH Ranked AS
(
    SELECT AgeGroup, Runner, FinishTime,
           RANK() OVER (PARTITION BY AgeGroup
                        ORDER BY FinishTime) AS Medal
    FROM #Results
)
SELECT AgeGroup, Runner, FinishTime, Medal
FROM Ranked
WHERE Medal <= 3
ORDER BY AgeGroup, Medal, Runner;

-- 2. Top 3 per group with CROSS APPLY and TOP: for each age group, read its
-- fastest runners from the index. WITH TIES keeps a runner who ties with the
-- third place, as RANK does in 06.
-- Expected 6 rows: Masters Eli 12.05, Fay 12.30, Gus 12.30; Open Ana 11.42, Ben 11.42, Cara 11.58
SELECT g.AgeGroup, t.Runner, t.FinishTime
FROM (SELECT DISTINCT AgeGroup FROM #Results) AS g
CROSS APPLY (SELECT TOP (3) WITH TIES r.Runner, r.FinishTime
             FROM #Results AS r
             WHERE r.AgeGroup = g.AgeGroup
             ORDER BY r.FinishTime) AS t
ORDER BY g.AgeGroup, t.FinishTime, t.Runner;

DROP INDEX IX_Results_Group_Time ON #Results;   -- #Results is back as 01 made it
