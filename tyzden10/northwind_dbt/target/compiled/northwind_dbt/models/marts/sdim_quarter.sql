SELECT
    gs.q AS quarter_id,
    gs.q AS quarter,
    'Q' || gs.q AS quarter_label
FROM GENERATE_SERIES(1, 4) AS gs(q)