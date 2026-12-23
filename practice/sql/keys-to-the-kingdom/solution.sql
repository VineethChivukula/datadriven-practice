SELECT
  u.user_id,
  u.username,
  u.email,
  a.token_id,
  a.scope
FROM
  users u
INNER JOIN
  api_tokens a
ON u.user_id = a.owner_id
WHERE REGEXP_LIKE(a.scope, 'admin')
GROUP BY 1, 2, 3, 4, 5
ORDER BY u.user_id, a.issued
