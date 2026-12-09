 -- noqa: Should accept a string instead of a integer
    
    
    
        create transient table analytics.dbt_malder.raw_advisors (ADVISOR_ID number(38,0),ADVISOR_NAME varchar(100),REGION varchar(100),TEAM varchar(100))
    ;
    -- dbt seed --
    
            insert overwrite into analytics.dbt_malder.raw_advisors (ADVISOR_ID, ADVISOR_NAME, REGION, TEAM) values
            (%s,%s,%s,%s),(%s,%s,%s,%s),(%s,%s,%s,%s),(%s,%s,%s,%s),(%s,%s,%s,%s),(%s,%s,%s,%s),(%s,%s,%s,%s),(%s,%s,%s,%s),(%s,%s,%s,%s),(%s,%s,%s,%s),(%s,%s,%s,%s),(%s,%s,%s,%s),(%s,%s,%s,%s),(%s,%s,%s,%s),(%s,%s,%s,%s),(%s,%s,%s,%s),(%s,%s,%s,%s),(%s,%s,%s,%s),(%s,%s,%s,%s),(%s,%s,%s,%s)
        

;
  