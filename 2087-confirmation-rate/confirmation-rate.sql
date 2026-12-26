-- Write your PostgreSQL query statement below
select sgn.user_id,COALESCE(
  ROUND(
    COUNT(*) FILTER (WHERE snf.action = 'confirmed')::numeric
    / NULLIF(COUNT(snf.action), 0),
    2
  ),
  0
) AS confirmation_rate from Signups sgn
left join  Confirmations snf on snf.user_id = sgn.user_id
group by sgn.user_id