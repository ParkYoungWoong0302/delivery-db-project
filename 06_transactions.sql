-- =========================
-- Transactions
-- Delivery Service Project
-- =========================

-- 1. 정상 주문 + 결제 트랜잭션 (COMMIT)
START TRANSACTION;

INSERT INTO `ORDER`
VALUES (100, 1, 1, NOW(), 4500, '주문 접수');

INSERT INTO PAYMENT
VALUES (100, 100, 4500, '카드', NOW());

COMMIT;

-- 2. 결제 오류 발생 시 트랜잭션 롤백 (ROLLBACK)
START TRANSACTION;

INSERT INTO `ORDER`
VALUES (101, 2, 2, NOW(), 6900, '주문 접수');

-- 결제 금액 오류 (CHECK 제약조건 위반)
INSERT INTO PAYMENT
VALUES (101, 101, -1000, '카드', NOW());

ROLLBACK;
