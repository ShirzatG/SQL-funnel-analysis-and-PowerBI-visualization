-- ============================================================
-- E-Commerce Funnel Analysis
-- schema.sql — Table definitions and views
-- ============================================================


-- ------------------------------------------------------------
-- STEP 1: Event stage tables
-- Each table captures users who reached that funnel stage
-- ------------------------------------------------------------

CREATE TABLE home_page (
    user_id INT,
    page    TEXT
);

CREATE TABLE search_page (
    user_id INT,
    page    TEXT
);

CREATE TABLE payment_page (
    user_id INT,
    page    TEXT
);

CREATE TABLE payment_confirmation (
    user_id INT,
    page    TEXT
);


-- ------------------------------------------------------------
-- STEP 2: User metadata table
-- ------------------------------------------------------------

CREATE TABLE users (
    user_id INT PRIMARY KEY,
    date    DATE,
    device  TEXT,
    sex     TEXT
);


-- ------------------------------------------------------------
-- STEP 3: Events view
-- Unions all four stage tables into a single event-level log
-- ------------------------------------------------------------

CREATE VIEW events AS
SELECT
    h.user_id,
    u.date,
    u.device,
    u.sex,
    'home'  AS event,
    1       AS step
FROM home_page h
LEFT JOIN users u ON h.user_id = u.user_id

UNION ALL

SELECT
    s.user_id,
    u.date,
    u.device,
    u.sex,
    'search' AS event,
    2        AS step
FROM search_page s
LEFT JOIN users u ON s.user_id = u.user_id

UNION ALL

SELECT
    p.user_id,
    u.date,
    u.device,
    u.sex,
    'payment' AS event,
    3         AS step
FROM payment_page p
LEFT JOIN users u ON p.user_id = u.user_id

UNION ALL

SELECT
    pc.user_id,
    u.date,
    u.device,
    u.sex,
    'confirmation' AS event,
    4              AS step
FROM payment_confirmation pc
LEFT JOIN users u ON pc.user_id = u.user_id;


-- ------------------------------------------------------------
-- STEP 4: Funnel view
-- Pivots events into one row per user with binary stage flags
-- ------------------------------------------------------------

CREATE VIEW funnel AS
SELECT
    user_id,
    MAX(CASE WHEN event = 'home'         THEN 1 ELSE 0 END) AS home,
    MAX(CASE WHEN event = 'search'       THEN 1 ELSE 0 END) AS search,
    MAX(CASE WHEN event = 'payment'      THEN 1 ELSE 0 END) AS payment,
    MAX(CASE WHEN event = 'confirmation' THEN 1 ELSE 0 END) AS confirmation,
    MAX(date)   AS date,
    MAX(device) AS device,
    MAX(sex)    AS sex
FROM events
GROUP BY user_id;
