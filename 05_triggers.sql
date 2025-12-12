-- =========================
-- Triggers
-- Delivery Service Project
-- =========================

DELIMITER $$

-- 1. 주문 상태가 '완료'로 변경되면 배달 상태도 자동 완료
CREATE TRIGGER trg_order_complete
AFTER UPDATE ON `ORDER`
FOR EACH ROW
BEGIN
    IF NEW.status = '완료' THEN
        UPDATE DELIVERY
        SET status = '완료'
        WHERE order_id = NEW.order_id;
    END IF;
END$$

-- 2. 리뷰가 작성되면 주문 상태를 '리뷰 완료'로 변경
CREATE TRIGGER trg_review_insert
AFTER INSERT ON REVIEW
FOR EACH ROW
BEGIN
    UPDATE `ORDER`
    SET status = '리뷰 완료'
    WHERE order_id = NEW.order_id;
END$$

-- 3. 주문 항목이 추가되면 주문 총 금액 자동 갱신
CREATE TRIGGER trg_orderitem_insert
AFTER INSERT ON ORDERITEM
FOR EACH ROW
BEGIN
    UPDATE `ORDER`
    SET total_amount = total_amount + (NEW.quantity * NEW.price)
    WHERE order_id = NEW.order_id;
END$$

DELIMITER ;
