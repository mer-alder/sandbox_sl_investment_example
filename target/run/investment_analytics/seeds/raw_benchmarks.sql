 -- noqa: Should accept a string instead of a integer
    
    
    ;
    -- dbt seed --
    
            insert overwrite into analytics.dbt_malder.raw_benchmarks (BENCHMARK_ID, BENCHMARK_NAME, BENCHMARK_CATEGORY) values
            (%s,%s,%s),(%s,%s,%s),(%s,%s,%s),(%s,%s,%s),(%s,%s,%s)
        

;
  