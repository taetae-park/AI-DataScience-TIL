/*
============================================================
[1장 4강] 테이블 생성과 데이터 입력 문법 - 실습문제
환경: PostgreSQL + DBeaver
============================================================

[실습 목표]
1. DDL과 DML을 구분할 수 있다.
2. CREATE TABLE 문법으로 테이블을 생성할 수 있다.
3. PRIMARY KEY / NOT NULL / UNIQUE / DEFAULT / REFERENCES를 적용할 수 있다.
4. DROP TABLE 사용 시 테이블 간 참조 관계를 고려할 수 있다.
5. INSERT INTO로 단일 행과 여러 행을 입력할 수 있다.
6. 잘못된 데이터 타입 입력 시 오류 원인을 해석할 수 있다.

[진행 방식]
- 문제를 읽고 빈칸 또는 TODO 부분에 SQL을 직접 작성하세요.
- 실행은 PostgreSQL + DBeaver 환경을 기준으로 합니다.
- 테이블 생성 후 DBeaver의 Tables를 새로고침하여 구조를 확인하세요.
- 데이터 입력 후에는 SELECT * FROM 테이블명; 으로 결과를 확인하세요.
- 정답 SQL을 보기 전에 반드시 직접 작성해 보세요.

실무 시나리오

지금까지 데이터베이스의 구조와 테이블 간 관계를 이해했다면, 이제 실제 업무에 필요한 테이블을 데이터베이스에 만들어야 합니다. 
예를 들어 새로운 상품 관리 기능을 개발한다면 상품 정보를 저장할 테이블을 만들고, 각 컬럼의 데이터 타입과 필수 입력 여부, 중복 가능 여부 등을 결정해야 합니다.
테이블 구조를 만든 이후에는 실제 상품이나 고객 데이터를 입력하고, 입력한 값이 정해진 규칙에 맞는지도 확인해야 합니다. 
이번 실습에서는 PostgreSQL과 DBeaver를 사용하여 DDL과 DML을 구분하고, CREATE TABLE과 제약조건으로 테이블을 생성한 뒤 INSERT INTO를 이용해 실제 데이터를 입력하는 과정을 직접 수행해봅니다.

주의:
이번 차시는 실제 SQL 실행형 실습입니다.
*/


-- =========================================================
-- 필수 1. DDL과 DML 구분
-- =========================================================

/*
[문제 1-1]
아래 명령어를 DDL 또는 DML로 구분하고,
각 명령어가 어떤 역할을 하는지 주석으로 작성하세요.

대상 명령어:
CREATE: DDL - 테이블 생성
DROP: DDL - 테이블 삭제
ALTER: DDL - 테이블 구조 변경
INSERT: DML - 행 삽입
SELECT: DML - 테이블에서 조회
UPDATE: DML - 행 수정
DELETE: DML - 행 삭제

작성 예시:
-- CREATE : DDL / __________________________
*/


-- CREATE :
-- DROP   :
-- ALTER  :
-- INSERT :
-- SELECT :
-- UPDATE :
-- DELETE :



-- =========================================================
-- 필수 2. CREATE TABLE 기본 문법
-- =========================================================

/*
[문제 2-1]
상품 정보를 저장하는 ddl_test_products 테이블을 생성하세요.

조건:
- product_id   : INT
- product_name : VARCHAR(100)
- list_price   : DECIMAL(10, 2)

이번 문제에서는 제약 조건을 추가하지 않아도 됩니다.

작성 후 DBeaver의 Tables를 새로고침하여
ddl_test_products 테이블이 생성되었는지 확인하세요.
*/

-- TODO: CREATE TABLE 작성
CREATE TABLE ddl_test_products (
	product_id INT,
	product_name VARCHAR(100),
	list_price DECIMAL(10, 2)
);



-- =========================================================
-- 필수 3. 제약 조건 적용
-- =========================================================

/*
[문제 3-1]
고객 정보를 저장하는 ddl_test_customers 테이블을 생성하세요.

조건:
- customer_id : INT, PRIMARY KEY
- first_name  : VARCHAR(50), NOT NULL
- last_name   : VARCHAR(50), NOT NULL
- email       : VARCHAR(100), 제약 없음

확인:
- customer_id가 PK인지 확인
- first_name, last_name이 NOT NULL인지 확인
*/

-- TODO: CREATE TABLE 작성
create table ddl_test_customers (
	customer_id INT primary key,
	first_name VARCHAR(50) not null,
	last_name VARCHAR(50) not null,
	email VARCHAR(100)
);


/*
[문제 3-2]
사용자 정보를 저장하는 ddl_test_users 테이블을 생성하세요.

조건:
- user_id  : INT, PRIMARY KEY
- username : VARCHAR(50), NOT NULL
- email    : VARCHAR(100), UNIQUE

동일한 email이 중복 저장되지 않도록 설계하세요.
*/

-- TODO: CREATE TABLE 작성
create table ddl_test_users (
	user_id INT primary key,
	username VARCHAR(50),
	email VARCHAR(100) UNIQUE
);


-- =========================================================
-- 필수 4. DEFAULT 값 적용
-- =========================================================

/*
[문제 4-1]
회원 정보를 저장하는 ddl_test_members 테이블을 생성하세요.

조건:
- member_id   : INT, PRIMARY KEY
- member_name : VARCHAR(50), NOT NULL
- active      : BOOLEAN, 기본값 TRUE
- created_at  : DATE, 기본값 CURRENT_DATE

테이블 생성 후 아래 데이터를 입력해 보세요.

member_id = 1
member_name = '홍길동'

active와 created_at은 INSERT에서 일부러 생략하세요.

그 다음 SELECT * FROM ddl_test_members; 를 실행하여
active와 created_at에 어떤 값이 자동으로 저장되는지 확인하세요.
*/

-- TODO 1: CREATE TABLE 작성
create table ddl_test_members (
	member_id INT primary key,
	member_name VARCHAR(50) not null,
	active BOOLEAN default true,
	created_at DATE default CURRENT_DATE
	);


-- TODO 2: active, created_at을 생략한 INSERT 작성
insert into ddl_test_members (member_id, member_name)
VALUES(1, '홍길동')


-- TODO 3: SELECT로 결과 확인
select *
from ddl_test_members;


-- =========================================================
-- 필수 5. REFERENCES로 FK 관계 설정
-- =========================================================

/*
[문제 5-1]
앞에서 생성한 ddl_test_customers를 참조하는
ddl_test_orders 테이블을 생성하세요.

조건:
- order_id    : INT, PRIMARY KEY
- customer_id : INT, ddl_test_customers(customer_id) 참조
- order_date  : DATE, NOT NULL

질문:
1. order_id는 어떤 역할을 하나요?
2. customer_id는 어떤 역할을 하나요?
3. REFERENCES는 어떤 관계를 만드는 문법인가요?

답은 SQL 아래에 주석으로 작성하세요.
*/

-- TODO: CREATE TABLE 작성
create table ddl_test_orders (
	order_id INT primary key,
	customer_id INT references ddl_test_customers(customer_id),
	order_date DATE not NULL
);

-- 1. order_id 역할: ddl_test_orders 테이블의 PM
-- 2. customer_id 역할: ddl_test_customers 테이블의 customer_id를 참조
-- 3. REFERENCES 의미: 참조 (FK)




-- =========================================================
-- 필수 6. DROP TABLE과 참조 관계
-- =========================================================

/*
[문제 6-1]
다음 실습 테이블을 모두 삭제하세요.

- ddl_test_orders
- ddl_test_members
- ddl_test_users
- ddl_test_customers
- ddl_test_products

주의:
ddl_test_orders는 ddl_test_customers를 참조합니다.

따라서 참조 관계를 고려하여
삭제 순서를 결정하세요.

질문:
왜 ddl_test_customers보다 ddl_test_orders를 먼저 삭제하는 것이 안전한가요?
답을 주석으로 작성하세요.
*/

-- TODO: DROP TABLE 작성
drop table ddl_test_orders;
drop table ddl_test_members;
drop table ddl_test_users;
drop table ddl_test_customers;
drop table ddl_test_products;


-- 이유:부모 테이블 먼저 삭제하면 자식 테이블의 FK가 참조해야할 대상이 없어지는 문제가 발생



-- =========================================================
-- 필수 7. INSERT INTO - 단일 행 입력
-- =========================================================

/*
[문제 7-1]
먼저 ddl_test_products 테이블을 다시 생성하세요.

조건:
- product_id   : INT, PRIMARY KEY
- product_name : VARCHAR(100), NOT NULL
- list_price   : DECIMAL(10, 2), NOT NULL
*/

-- TODO: CREATE TABLE 작성
create table ddl_test_products(
product_id INT primary key, product_name VARCHAR(100) not null, list_price DECIMAL(10,2) not NULL
);


/*
[문제 7-2]
아래 상품 1개를 열 이름을 명시하는 방식으로 입력하세요.

product_id   = 1
product_name = 'Mountain Bike'
list_price   = 1200.00
*/

-- TODO: INSERT INTO 작성
insert into ddl_test_products(
product_id, product_name, list_price)
values (1, 'Mountain Bike', 1200.00);

-- TODO: 입력 결과 확인
-- SELECT * FROM ddl_test_products;
select * from ddl_test_products;


/*
[문제 7-3]
아래 상품을 추가로 입력하세요.

product_id   = 2
product_name = 'Road Bike'
list_price   = 1800.00

이번에도 열 이름을 직접 지정하세요.
*/

-- TODO: INSERT INTO 작성
insert into ddl_test_products(
product_id, product_name, list_price)
values (2, 'Road Bike', 1800.00);

select * from ddl_test_products;


-- =========================================================
-- 필수 8. 열 이름을 생략한 INSERT
-- =========================================================

/*
[문제 8-1]
이번에는 열 이름을 작성하지 않고 데이터를 입력하세요.

테이블 열 순서:
product_id → product_name → list_price

입력할 데이터:
product_id   = 3
product_name = 'Electric Bike'
list_price   = 2500.00

주의:
열 이름을 생략하면 테이블에 정의된 열의 순서와
VALUES의 값 순서가 정확히 일치해야 합니다.
*/

-- TODO: INSERT INTO 작성
insert into ddl_test_products
VALUES(3, 'Electric Bike', 2500.00);

select * from ddl_test_products;

-- =========================================================
-- 필수 9. 여러 행 한 번에 INSERT
-- =========================================================

/*
[문제 9-1]
다음 상품 3개를 한 번의 INSERT INTO 문으로 입력하세요.

4, 'Kids Bike',    500.00
5, 'BMX Bike',     650.00
6, 'Touring Bike', 1400.00

VALUES 뒤에 각 행을 괄호로 작성하고
행과 행 사이를 쉼표로 구분하세요.
*/

-- TODO: 여러 행 INSERT 작성
insert into ddl_test_products (
product_id, product_name, list_price)
values 
(4, 'Kids Bike', 500.00)
(5, 'BMX Bike', 650.00)
(6, 'Touring Bike', 1400.00);

/*
[문제 9-2]
다음 상품 4개를 한 번의 INSERT INTO 문으로 추가하세요.

7,  'Hybrid Bike',  800.00
8,  'City Bike',    900.00
9,  'Cruiser Bike', 750.00
10, 'Folding Bike', 1100.00
*/

-- TODO: 여러 행 INSERT 작성



-- TODO: 전체 입력 결과 확인
-- SELECT * FROM ddl_test_products;



-- =========================================================
-- 심화 1. 데이터 타입 오류 직접 확인
-- =========================================================

/*
[문제 10-1]
INT 타입인 product_id에 일부러 문자열을 입력하여
오류를 발생시켜 보세요.

아래와 같이 숫자로 변환할 수 없는 값을 사용하세요.

product_id   = '상품번호'
product_name = 'Error Bike'
list_price   = 999.00

1. 잘못된 INSERT를 실행하세요.
2. DBeaver에 표시된 오류 메시지를 확인하세요.
3. 왜 오류가 발생했는지 주석으로 설명하세요.
4. product_id를 올바른 정수 값 11로 수정하여 정상 INSERT를 작성하세요.
*/

-- TODO 1: 오류가 발생하는 INSERT 작성


-- 오류 원인:


-- TODO 2: 정상 동작하도록 수정한 INSERT 작성



-- =========================================================
-- 심화 2. 나만의 테이블 설계
-- =========================================================

/*
[문제 11-1]
아래 주제 중 하나를 선택해 직접 테이블을 설계하세요.

A. 도서 관리
   books
   - 도서ID
   - 제목
   - 저자
   - 가격
   - 출판일

B. 상품 재고
   products_inventory
   - 상품ID
   - 상품명
   - 가격
   - 카테고리
   - 재고수량

C. 강의 관리
   courses
   - 강의ID
   - 강의명
   - 강사명
   - 정원
   - 개설일

요구사항:
1. CREATE TABLE 작성
2. PRIMARY KEY를 하나 이상 적용
3. NOT NULL을 필요한 열에 적용
4. 필요하다면 UNIQUE 또는 DEFAULT를 적용
5. 한 번의 INSERT INTO로 데이터 3개 이상 입력
6. SELECT * FROM 테이블명; 으로 확인
7. 왜 해당 데이터 타입과 제약 조건을 골랐는지 주석으로 설명
*/

-- 선택 주제:


-- TODO 1: CREATE TABLE 작성



-- TODO 2: 여러 행 INSERT 작성



-- TODO 3: SELECT 작성



-- 설계 근거:



/*
============================================================
[마무리 확인]
아래 질문에 주석으로 답해 보세요.

1. DDL과 DML의 가장 큰 차이는?
-DDL은 데이터 베이스의  구조 자체를 정의, 변경, 삭제할 떄
-DML은 테이블 안에 실제 데이터를조회, 입력, 수정, 삭제할 때

2. PRIMARY KEY의 핵심 규칙 2개는?
-중복 불가, NULL 불가

3. NOT NULL과 UNIQUE의 차이는?
-NOT NULL: 값이 비어있는 것을 허용하지 않음
-UNIQUE: 동일한 값이 중복 저장되는 것을 허용하지 않음

4. DEFAULT는 언제 사용하나요?
-INSERT에서 특정 값을 입력하지 않고 자동으로 기본값을 지정할 때

5. REFERENCES는 무엇을 설정하나요?
-다른 테이블의 키를 참조하도록 FK관계 설정

6. DROP TABLE 사용 시 주의할 점은?
-테이블 및 데이터 삭제, 다른테이블과의 참조 관계가 있으면 순서 고려하여 삭제 필요

7. 열 이름을 명시한 INSERT가 더 안전한 이유는?
-어떤 값이 어떤 열에 들어가지는 지 명확

8. 여러 행 INSERT의 장점은?
-여러 INSERT 문을 반복하여 작성할 필요 없이 효율적으로 입력 가능

============================================================
*/
