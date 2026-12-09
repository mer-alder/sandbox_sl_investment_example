 -- noqa: Should accept a string instead of a integer
    
    
    
        create transient table analytics.dbt_malder.raw_benchmarks (BENCHMARK_ID number(38,0),BENCHMARK_NAME varchar(100),BENCHMARK_CATEGORY varchar(100))
    ;
    -- dbt seed --
    
            insert overwrite into analytics.dbt_malder.raw_benchmarks (BENCHMARK_ID, BENCHMARK_NAME, BENCHMARK_CATEGORY) values
            (%s,%s,%s),(%s,%s,%s),(%s,%s,%s),(%s,%s,%s),(%s,%s,%s)
        

;
  