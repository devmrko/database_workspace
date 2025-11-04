
-- search profile for dbms_cloud_ai package
SELECT *
FROM USER_CLOUD_AI_PROFILES;

-- search profile attributes for dbms_cloud_ai package
SELECT * FROM USER_CLOUD_AI_PROFILE_ATTRIBUTES;

-- create credential for cohere ai service via OCI
BEGIN 
  DBMS_CLOUD.CREATE_CREDENTIAL(
    credential_name => 'COHERE_CRED',
    user_ocid => 'ocid1.user.oc1..aaaaaaaabezhmtxdqakpleu4mrcuivzn75hsi3wvkyn6wmbeg7afg6kfqnnq',
    tenancy_ocid => 'ocid1.tenancy.oc1..aaaaaaaa6ma7kq3bsif76uzqidv22cajs3fpesgpqmmsgxihlbcemkklrsqa',
    private_key => '-----BEGIN PRIVATE KEY-----
-----END PRIVATE KEY-----',
    fingerprint => '19:00:36:28:f0:cf:e8:ff:3f:f2:ef:.....'
  );
END;

-- create profile for dbms_cloud_ai package including credential and object list(schema and table names)
BEGIN
  DBMS_CLOUD_AI.CREATE_PROFILE(
    profile_name => 'AI_PROFILE',
    attributes   => '{
      "provider": "openai",
      "credential_name": "OPENAI_CRED",
      "object_list": [
        {"owner": "WKSP_CLOUDDEALS", "name": "ACCOUNT"},
        {"owner": "WKSP_CLOUDDEALS", "name": "ACCOUNT_HISTORY"}
      ]
    }'
  );
END;

BEGIN
  DBMS_CLOUD_AI.CREATE_PROFILE(
    profile_name => 'DISCOVERYDAY_AI_PROFILE',
    attributes   => '{
      "provider": "openai",
      "credential_name": "OPENAI_CRED",
      "object_list": [
        {"owner": "ADMIN", "name": "LIVELABS_USERS"},
        {"owner": "ADMIN", "name": "LIVELABS_USERS_SKILL"},
        {"owner": "ADMIN", "name": "USER_PROGRESS"},
        {"owner": "ADMIN", "name": "AI_RECOMMENDATIONS"},
        {"owner": "ADMIN", "name": "LIVELABS_WORKSHOPS2"}

      ]
    }'
  );
END;

-- run the generate function from dbms_cloud_ai package via the created profile
SELECT DBMS_CLOUD_AI.GENERATE(
    prompt => 'what table do you have',
    profile_name => 'AI_PROFILE'
) AS ai_response
FROM DUAL;

-- set the profile for dbms_cloud_ai package to run subsequent commands from dbdf0q9672liizzd DB
BEGIN
    DBMS_CLOUD_AI.SET_PROFILE('AI_PROFILE');
END;

SELECT AI runsql how many workshops;   
SELECT AI narrate how many workshops;   
SELECT AI showsql how many workshops;       

BEGIN
    DBMS_CLOUD_AI.SET_PROFILE('DISCOVERYDAY_AI_PROFILE');
END;

SELECT AI showsql Who are the Python developers?;     
SELECT AI runsql Who are the Python developers?;     
SELECT AI narrate Who are the Python developers?;    