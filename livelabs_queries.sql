SELECT 
    u.user_id,
    u.name,
    u.email,
    LISTAGG(s.skill || ' (' || s.experience_level || ')', ', ') 
        WITHIN GROUP (ORDER BY s.skill) as skills
FROM admin.livelabs_users u
LEFT JOIN admin.livelabs_users_skill s ON u.user_id = s.user_id
GROUP BY u.user_id, u.name, u.email
ORDER BY u.user_id;

