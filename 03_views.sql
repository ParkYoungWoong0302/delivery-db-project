-- =========================
-- Views
-- Delivery Service Project
-- =========================

-- 1. 주문 요약 뷰 (사용자 + 가게 + 주문 정보)
CREATE VIEW order_summary AS
SELECT
    u.user_id,
    u.name AS user_name,
    s.store_id,
    s.name AS store_name,
    o.order_id,
    o.order_time,
    o.total_amount,
    o.status
FROM `USER` u
JOIN `ORDER` o ON u.user_id = o.user_id
JOIN STORE s ON o.store_id = s.store_id;

-- 2. 가게별 총 매출 요약 뷰
CREATE VIEW store_sales_summary AS
SELECT
    s.store_id,
    s.name AS store_name,
    SUM(o.total_amount) AS total_sales
FROM STORE s
JOIN `ORDER` o ON s.store_id = o.store_id
GROUP BY s.store_id, s.name;

-- 3. 라이더별 배달 실적 요약 뷰
CREATE VIEW rider_delivery_summary AS
SELECT
    r.rider_id,
    r.name AS rider_name,
    COUNT(d.delivery_id) AS delivery_count
FROM RIDER r
JOIN DELIVERY d ON r.rider_id = d.rider_id
WHERE d.status = '완료'
GROUP BY r.rider_id, r.name;
