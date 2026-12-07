
  
    

  create  table "northwind_dbt"."dbt_gold"."sdim_quarter__dbt_tmp"
  
  
    as
  
  (
    SELECT
    gs.q AS quarter_id,
    gs.q AS quarter,
    'Q' || gs.q AS quarter_label
FROM GENERATE_SERIES(1, 4) AS gs(q)
  );
  