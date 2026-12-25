SELECT 
source_app,
(
count(
case 
when ingested_at > event_time + INTERVAL '60 minutes' then 1 
end ) :: numeric / COUNT(*)
) * 100 as pct_late
from cart_events
group by source_app
HAVING
    (COUNT(CASE WHEN ingested_at > event_time + INTERVAL '60 minutes'
                THEN 1 END)::numeric
     / COUNT(*)) * 100 > 10;  
