/*
============================================================
[2장 1강] 데이터 조회하기 - 실습문제
데이터셋: Olist 브라질 전자상거래 데이터
환경: PostgreSQL + DBeaver
============================================================

[실습 목표]
1. SELECT / FROM으로 원하는 컬럼을 조회할 수 있다.
2. DISTINCT로 중복값을 제거할 수 있다.
3. WHERE와 비교·논리·범위·패턴·NULL 연산자를 사용할 수 있다.
4. CASE WHEN으로 조건에 따라 새로운 분류 컬럼을 만들 수 있다.
5. ORDER BY로 단일/다중 정렬을 할 수 있다.

[사용 테이블]
- customers
- orders
- order_items
- products
- order_reviews

[중요]
- 강의에서 본 예제와 동일한 조건을 복사하지 않고,
  같은 문법을 다른 Olist 데이터와 조건으로 적용하는 실습입니다.
- 아직 JOIN / GROUP BY / 집계함수는 사용하지 않습니다.
*/

/*
실무 시나리오

전자상거래 서비스의 고객지원팀과 운영팀에서는 특정 조건에 해당하는 주문이나 고객, 상품 정보를 자주 요청합니다. 
예를 들어 취소된 주문만 확인하거나, 특정 가격대의 상품을 찾고, 배송이 완료되지 않은 주문이나 특정 지역의 고객을 조회해야 하는 상황이 발생합니다.
이러한 업무에서는 전체 데이터를 모두 확인하기보다 필요한 컬럼과 조건을 지정하여 원하는 데이터만 빠르게 조회하는 능력이 중요합니다. 
이번 실습에서는 SELECT, WHERE, BETWEEN, IN, LIKE, NULL, CASE WHEN, ORDER BY 등을 활용하여 실제 업무 요청에 맞는 데이터를 직접 조회해봅니다.
*/

-- =========================================================
-- 사전 확인
-- =========================================================

-- 아래 쿼리로 테이블이 정상적으로 적재되어 있는지 확인하세요.
SELECT COUNT(*) AS customer_count FROM customers;
SELECT COUNT(*) AS order_count FROM orders;
SELECT COUNT(*) AS order_item_count FROM order_items;
SELECT COUNT(*) AS product_count FROM products;
SELECT COUNT(*) AS review_count FROM order_reviews;



-- =========================================================
-- 필수 1. SELECT / FROM
-- =========================================================

/*
[문제 1-1]
상품 데이터 구조를 먼저 확인하고 싶습니다.

1. products 테이블의 모든 컬럼을 10행만 조회하세요.
2. 그 다음 아래 3개 컬럼만 따로 10행 조회하세요.
   - product_id
   - product_category_name
   - product_weight_g
3. SELECT * 와 필요한 컬럼만 명시하는 방식의 차이를 주석으로 한 줄 작성하세요.
*/

-- TODO 1
select *
from products limit 10; 

-- TODO 2
select product_id, product_category_name, product_weight_g
from products limit 10; 

-- 차이: 행과 컬럼을 지정하면 보고싶은 행과 컬럼만 골라서 조회 가능



-- =========================================================
-- 필수 2. DISTINCT
-- =========================================================

/*
[문제 2-1]
주문 운영 현황을 빠르게 파악하려고 합니다.

1. orders 테이블에서 order_status의 고유값만 조회하세요.
2. customers 테이블에서 customer_state의 고유값을 조회하고
   customer_state 오름차순으로 정렬하세요.
3. customers 테이블에서 customer_state와 customer_city의
   고유 조합을 조회하고,
   주 오름차순 → 도시 오름차순으로 정렬하세요.
*/

-- TODO 1
select distinct order_status from orders;

-- TODO 2
select distinct customer_state from customers;

-- TODO 3



-- =========================================================
-- 필수 3. WHERE - 비교 / 범위 / IN / NULL
-- =========================================================

/*
[문제 3-1]
고객지원팀에서 배송 상태를 점검하려고 합니다.

orders 테이블에서 order_status가 'canceled'인 주문 중
다음 컬럼만 20건 조회하세요.

- order_id
- customer_id
- order_status
- order_purchase_timestamp
*/

-- TODO



/*
[문제 3-2]
order_items 테이블에서
상품 가격(price)이 80 이상 150 이하인 주문상품을 조회하세요.

다음 컬럼을 조회하고 price 내림차순으로 정렬하세요.

- order_id
- product_id
- price
- freight_value
*/

-- TODO



/*
[문제 3-3]
customers 테이블에서
고객 주가 MG, PR, SC 중 하나인 고객만 조회하세요.

다음 컬럼만 조회하세요.

- customer_id
- customer_city
- customer_state

IN 연산자를 사용하세요.
*/

-- TODO



/*
[문제 3-4]
products 테이블에서
product_category_name이 비어 있지 않은 상품만 조회하세요.

다음 컬럼만 조회하세요.
- product_id
- product_category_name

IS NOT NULL을 사용하세요.
*/

-- TODO



-- =========================================================
-- 필수 4. LIKE / NOT / AND / OR 조건 조합
-- =========================================================

/*
[문제 4-1]
상품 카테고리명에 'casa'라는 문자열이 포함된 상품을 찾으세요.

products 테이블에서 아래 컬럼을 조회하세요.

- product_id
- product_category_name

LIKE와 % 와일드카드를 사용하세요.
*/

-- TODO



/*
[문제 4-2]
주문 상태가 'canceled'도 아니고 'unavailable'도 아닌 주문을 조회하세요.

orders 테이블에서 아래 컬럼만 30건 조회하세요.

- order_id
- order_status
- order_purchase_timestamp

NOT IN을 사용하세요.
*/

-- TODO



/*
[문제 4-3]
다음 조건을 모두 만족하는 주문상품을 조회하세요.

- price가 100 이상
- price가 300 미만
- freight_value가 20 이하

조회 컬럼:
- order_id
- product_id
- price
- freight_value

AND를 사용하고 price 내림차순으로 정렬하세요.
*/

-- TODO



/*
[문제 4-4]
customers 테이블에서
customer_state가 'BA' 또는 'PE'인 고객을 조회하세요.

이번에는 IN이 아니라 OR를 사용하세요.

조회 컬럼:
- customer_id
- customer_city
- customer_state
*/

-- TODO



-- =========================================================
-- 필수 5. 날짜와 NULL 조건 조합
-- =========================================================

/*
[문제 5-1]
orders 테이블에서
2017년 7월 1일 이후 구매된 주문 중
실제 고객 배송완료 시각(order_delivered_customer_date)이
비어 있는 주문을 조회하세요.

조회 컬럼:
- order_id
- order_status
- order_purchase_timestamp
- order_delivered_customer_date

구매 시각 오름차순으로 정렬하고 50건만 조회하세요.
*/

-- TODO



-- =========================================================
-- 필수 6. CASE WHEN - 가격 분류
-- =========================================================

/*
[문제 6-1]
order_items의 price를 아래 기준으로 분류해
price_level이라는 새 컬럼을 만드세요.

- 40 미만       : '보급형'
- 40 이상 150 미만 : '일반형'
- 150 이상      : '고가형'

조회 컬럼:
- order_id
- product_id
- price
- price_level

price 내림차순으로 정렬하고 50건만 조회하세요.
*/

-- TODO



-- =========================================================
-- 필수 7. CASE WHEN - 리뷰 점수 분류
-- =========================================================

/*
[문제 7-1]
order_reviews의 review_score를 아래처럼 분류하세요.

- 1~2점 : '개선필요'
- 3점   : '보통'
- 4~5점 : '긍정'

새 컬럼 이름은 review_level로 하세요.

조회 컬럼:
- review_id
- order_id
- review_score
- review_level

50건만 조회하세요.
*/

-- TODO



-- =========================================================
-- 필수 8. ORDER BY - 단일/다중 정렬
-- =========================================================

/*
[문제 8-1]
order_items에서 가격이 높은 주문상품부터 확인하세요.

조회 컬럼:
- order_id
- product_id
- price
- freight_value

price 내림차순으로 30건 조회하세요.
*/

-- TODO



/*
[문제 8-2]
customers 테이블을 아래 순서로 정렬하세요.

1순위: customer_state 오름차순
2순위: customer_city 내림차순

조회 컬럼:
- customer_id
- customer_city
- customer_state

30건만 조회하세요.
*/

-- TODO



-- =========================================================
-- 심화 1. 여러 문법을 조합한 업무형 조회
-- =========================================================

/*
[문제 9-1]
고객지원팀에서 "상대적으로 최근에 생성되었지만
정상 완료되지 않았을 가능성이 있는 주문"을 확인하려고 합니다.

다음 조건을 모두 만족하도록 조회하세요.

- order_purchase_timestamp가 2018-01-01 이상
- order_status가 'delivered'가 아님
- order_status가 'canceled' 또는 'unavailable' 중 하나
- 최신 구매순으로 정렬

조회 컬럼:
- order_id
- customer_id
- order_status
- order_purchase_timestamp

최대 50건만 조회하세요.

사용 문법:
WHERE + AND + IN 또는 OR + ORDER BY
*/

-- TODO



-- =========================================================
-- 심화 2. 직접 조회 시나리오 만들기
-- =========================================================

/*
[문제 10-1]
아래 테이블 중 하나를 선택하여
직접 조회 질문을 하나 만드세요.

- customers
- orders
- order_items
- products
- order_reviews

조건:
1. 어떤 데이터를 왜 보고 싶은지 한 문장으로 작성
2. 필요한 컬럼을 직접 선택
3. WHERE / LIKE / IN / BETWEEN / CASE WHEN / ORDER BY 중
   2가지 이상을 조합
4. 결과가 질문에 어떻게 답하는지 주석으로 1~2줄 설명

주의:
JOIN / GROUP BY / 집계함수는 아직 사용하지 않습니다.
*/

-- 분석 질문:


-- TODO: SQL 작성


-- 결과 해석:



/*
============================================================
[마무리 확인]

1. SELECT * 보다 컬럼명을 직접 쓰는 방식이 권장되는 이유는?
2. DISTINCT는 어떤 값을 제거하나요?
3. BETWEEN은 양 끝값을 포함하나요?
4. IN과 LIKE의 가장 큰 차이는?
5. NULL을 = NULL로 비교하면 안 되는 이유는?
6. CASE WHEN은 어떤 순서로 조건을 평가하나요?
7. ORDER BY에서 여러 컬럼을 쓰면 어떤 컬럼이 우선되나요?
============================================================
*/
