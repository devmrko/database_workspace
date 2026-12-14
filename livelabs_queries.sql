-- Query to get user details along with their skills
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

-- Query to get workshop progress summary for each user
SELECT 
    u.name,
    COUNT(CASE WHEN p.status = 'COMPLETED' THEN 1 END) as completed_workshops,
    COUNT(CASE WHEN p.status = 'STARTED' THEN 1 END) as in_progress_workshops,
    AVG(p.rating) as avg_rating
FROM admin.livelabs_users u
LEFT JOIN admin.user_progress p ON u.user_id = p.user_id
GROUP BY u.name
ORDER BY completed_workshops DESC;

BEGIN
    DBMS_CLOUD_AI.SET_PROFILE(profile_name => 'NYC_TAXI_AI_PROFILE');
END;

SELECT AI runsql 여행_횟수별로_가장_바쁜_픽업_장소를_보여주세요;

SELECT AI 신용카드로 결제된 건들의 평균 팁 금액을 알려줘;
SELECT AI showsql 신용카드로 결제된 건들의 평균 팁 금액을 알려줘;
SELECT AI narrate 신용카드로 결제된 건들의 평균 팁 금액을 알려줘;

SELECT AI 여행_횟수별로_가장_바쁜_픽업_장소를_보여주세요;
SELECT AI showsql 여행_횟수별로_가장_바쁜_픽업_장소를_보여주세요;
SELECT AI narrate 여행_횟수별로_가장_바쁜_픽업_장소를_보여주세요;

SELECT AI 이동 거리가 길수록 팁을 더 많이 주는 경향이 있어?;
SELECT AI showsql 이동 거리가 길수록 팁을 더 많이 주는 경향이 있어?;
SELECT AI narrate 이동 거리가 길수록 팁을 더 많이 주는 경향이 있어?;

SELECT AI 맨해튼 혼잡 할증료가 부과된 운행 중에서, 현금으로 결제된 건들의 평균 요금을 알려줘;
SELECT AI showsql 맨해튼 혼잡 할증료가 부과된 운행 중에서, 현금으로 결제된 건들의 평균 요금을 알려줘;
SELECT AI narrate 맨해튼 혼잡 할증료가 부과된 운행 중에서, 현금으로 결제된 건들의 평균 요금을 알려줘;

