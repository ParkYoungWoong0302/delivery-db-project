-- =========================
-- Functions
-- Delivery Service Project
-- =========================

DELIMITER $$

-- 1. 가게별 평균 별점 계산 함수
CREATE FUNCTION avg_store_rating(p_store_id INT)
RETURNS DECIMAL(3,2)
DETERMINISTIC
BEGIN
    DECLARE avg_rating DECIMAL(3,2);

    SELECT AVG(r.rating)
    INTO avg_rating
    FROM REVIEW r
    JOIN `ORDER` o ON r.order_id = o.order_id
    WHERE o.store_id = p_store_id;

    RETURN avg_rating;
END$$

-- 2. 사용자별 총 주문 금액 계산 함수
CREATE FUNCTION user_total_spent(p_user_id INT)
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE total INT;

    SELECT SUM(total_amount)
    INTO total
    FROM `ORDER`
    WHERE user_id = p_user_id;

    RETURN IFNULL(total, 0);
END$$

DELIMITER ;
