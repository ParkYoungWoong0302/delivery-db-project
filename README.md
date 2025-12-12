# 배달 서비스 데이터베이스 설계 프로젝트

## 1. 프로젝트 개요
본 프로젝트는 배달 서비스 플랫폼을 가정하여  
사용자, 가게, 메뉴, 주문, 결제, 배달, 리뷰 등  
주요 데이터를 효율적으로 관리하기 위한  
관계형 데이터베이스를 설계하고 구현하는 것을 목표로 한다.

ER 다이어그램을 기반으로 테이블을 설계하였으며,  
MySQL을 사용하여 실제 데이터베이스를 구현하고  
VIEW, FUNCTION, TRIGGER, TRANSACTION 등의 고급 SQL 기능을 적용하였다.

---

## 2. 개발 환경
- DBMS: MySQL 8.0
- OS: Linux (학교 실습 서버)
- 사용 언어: SQL
- 형상 관리: Git / GitHub

---

## 3. 데이터베이스 구조
본 데이터베이스는 다음과 같은 주요 테이블로 구성된다.

- USER: 사용자 정보
- STORE: 가게 정보
- MENU: 가게별 메뉴 정보
- ORDER: 주문 정보
- ORDERITEM: 주문 상세 항목
- PAYMENT: 결제 정보
- DELIVERY: 배달 정보
- RIDER: 배달원 정보
- REVIEW: 리뷰 정보

각 테이블은 기본키(PK)와 외래키(FK)를 통해 관계를 맺으며  
제3정규형(3NF)을 만족하도록 설계되었다.

---

## 4. 구현 기능 요약

### 4.1 테이블 및 제약조건
- 기본키 / 외래키를 통한 참조 무결성 유지
- CHECK, UNIQUE 제약조건을 통한 데이터 유효성 보장
- 인덱스 생성으로 조회 성능 향상

### 4.2 VIEW
- 주문 요약 조회 (order_summary)
- 가게별 매출 요약 (store_sales_summary)
- 라이더 배달 실적 요약 (rider_delivery_summary)

### 4.3 FUNCTION
- 가게별 평균 별점 계산 함수
- 사용자별 총 주문 금액 계산 함수

### 4.4 TRIGGER
- 주문 완료 시 배달 상태 자동 갱신
- 리뷰 작성 시 주문 상태 자동 변경
- 주문 항목 추가 시 총 금액 자동 계산

### 4.5 TRANSACTION
- 주문 + 결제 작업을 하나의 트랜잭션으로 처리
- 오류 발생 시 ROLLBACK을 통해 데이터 무결성 유지

---

## 5. 파일 구성 설명

| 파일명 | 설명 |
|------|------|
| 01_schema.sql | 테이블 생성 및 제약조건 정의 |
| 02_sample_data.sql | 샘플 데이터 삽입 |
| 03_views.sql | VIEW 정의 |
| 04_functions.sql | 사용자 정의 함수 |
| 05_triggers.sql | 트리거 정의 |
| 06_transactions.sql | 트랜잭션 예제 |

---

## 6. 실행 방법
1. MySQL에서 데이터베이스 생성
2. `01_schema.sql` 실행
3. `02_sample_data.sql` 실행
4. 이후 VIEW / FUNCTION / TRIGGER / TRANSACTION 파일 순차 실행

---

## 7. GitHub 저장소
https://github.com/ParkYoungWoong0302/delivery-db-project

---

## 8. 작성자
- 이름: 박영웅
- 학번: 2020111999
