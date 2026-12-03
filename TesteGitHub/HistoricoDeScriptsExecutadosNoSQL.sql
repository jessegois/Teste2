--Use baalbek

--Alteração 1

SELECT distinct convert(date, execquery.last_execution_time) AS [Data], 
execsql.text AS [Script] FROM sys.dm_exec_query_stats AS execquery
CROSS APPLY sys.dm_exec_sql_text(execquery.sql_handle) AS execsql
where convert(date,execquery.last_execution_time) = '2026-09-28'
and execsql.text not like '%CREATE%' 
ORDER BY [Data] DESC


-- select top 1000 * from sys.dm_exec_query_stats