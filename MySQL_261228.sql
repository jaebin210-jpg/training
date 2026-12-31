-- 12.28 DB

-- 현재 MySQL 이라는 이름의 DBMS 에 만들어져 있는 DATABASE 목록 보기
show databases;

/* 
	특정 table 에 저장된 모든 열의 데이터들 조회(검색)
	작성 문법
			select 조회할 데이터가_세로방향으로_저장된_열명1, 열명2, 열명3
            form 조회할_table명;
	작성 문법2
			select *(스타 - 모든 열을 조회)
            form 조회할_테이블명;
*/
-- member 테이블에서 회원아이디(member_id), 회원주소(member_addr) 조회
select member_id, member_name, member_addr
from member;

select *
from member;

-- 회원테이블에 저장된 데이터들 중에서 이름이 아이유(조건) 회원의 모든 열 데이터 조회 (*)
select *
from member
where member_name = '아이유';
-- where 조건열명=조건값; where member_name = '아이유';

-- 맛보기 끝
-- --------------------------------------------------------------------------------

-- 12.29 DB
/* 
	개체(객체) ? 데이터로 표현하고자 하는 데이터베이스의 구성요소
	
	개체 종류 : table, 인덱스, 뷰, 스토어드프로시저, 트리거, 함수, 커서 등
    
    1.인덱스(index) 개체
	- 데이터베이스 table 에 저장된 데이터의 검색속도를 향상시키기 위한 개체.
*/
-- 인덱스 개체를 사용 하지 않고 member table에 저장되어 있는 이름이 아이유인 한사람의 정보를 조회.
select * from member
where member_name = '아이유';

/*
	1-1. 인덱스 개체 만들기 문법
			create index 인덱스 개체명 on tlble명 (열명);
*/

-- member table의 member_name 열에 대한 빠른속도로 데이터를 조회 하기 위해 index 개체를 생성
create index idx_member_name on member(member_name);
-- idx_member_name 이라는 이름의 index 개체를 생성하고 나서

-- member table에 저장되어 있는 이름이 아이유인 한 사람의 정보를 조회
select * from member
where member_name = '아이유';			-- 커서가 있는 줄의 코드 실행 ctrl + enter

--  ----------------------------------------------------------------------

/*
	뷰 개체 ? 가상의 table(가짜 table)
    
	뷰 개체 생성 문법
		create view 생성할view명
        as select * from table명;
*/
-- member table과 연결되는 회원 뷰 개체(member_view 개체) 생성
create view member_view
as select * from member;

-- member table명이 아닌~~ 회원 뷰 개체(memeber_view 개체)명으로 member table 데이터 조회
select * from member_view;

/*
	table명을 사용하지 않고, 굳이 view명을 사용하여 조회한 이유는?
		1. member table을 직접 조작하면 데이터가 변경되거나 삭제 될 수 있어 보안에 좋지않음.
		   그래서 view명으로 조회하면 member table을 직접 만져서 조회하지 않기 떄문에 보안에 좋음
		2. 길이가 긴 select sql문장을 간략하게 뷰 개체로 만들 수 있음.
*/
-- --------------------------------------------------------------------------

/*
	스토어드 프로시저 개체 ? 	프로그램 코드를 묶어 놓은 함수와 같은 개체
*/

-- 회원 table(member)의 저장된 member_name 열에 저장된 값이 '나훈아'인 행에 관한 모든 열의 값을 조회.
-- member_name열의 특정 칸에 저장된 값이 '나훈아' 갑과 같은 값의 행에 관한 모든 열의 값을 조회
-- 의미 : 이름이 '나훈아'인 회원 정보 조회.
select * from member
where member_name ='나훈아';

-- 상품 table(product)에 저장된 prodict_name 열에 값이 '삼각김밥'인 행에 관한 모든 열의 값을 조회.
-- 의미 : 이름이 '삼각김밥'인 상품 정보 조회.
select * from product
where product_name = '삼각김밥';


# 참고 -> 조회 결과를 보면 매번 두 줄 SQL을 입력해야 한다면 상당히 불편할 것이고
#		 SQL의 문법을 잊어버리거나 오타를 입력 할수도 있습니다.
#		 두 줄의 select SQL문을 하나로 묶어서 관리 하는 스토어드 프로시저 개체를 만들어 사용 합시다.

/*
	스토어드 프로시저 개체 생성 문법
		DELIMITER // 
		
			create procedure 스토어드 프로시저 이름()
            begin
					프로그래밍 할 SQL문장1;
                    프로그래밍 할 SQL문장2;
            
			end //


		DELIMITER ;
	참고. 위 첫 행과 마지막 행에 구분 문자라는 의미의 delimiter // 와
		 delimiter ; 문을 작성 하였는데..
         일단 이것은 스토어드 프로시저를 만들기 위해 묶어 주는 약속의 문법
*/
-- 위 두 select 문을 하나의 기능인 스토어드 프로시저 개체로 만들어 보겠습니다.

delimiter //
	create procedure myProc()
	begin
			select * from member where member_name = '나훈아';
            select * from product where product_name = '삼각김밥';
            
	end //
delimiter ;    

/* 바로 윗 줄에서 만든 myproc 라는 이름의 스토어드 프로시저 개체를 호출해서 실행하기 위한 문법
	
    call 스토어드프로시저명();
*/
call myProc();

-- -----------------------------------------------
-- 기본 중에 기본 select ~ from ~ where
-- ----------------------------------------------

-- 주제 : 기본 조회문 select ~ from 절 배우기

/*
	use 문
		- select 문으로 테이블에 저장된 데이터를 조회 하기 전에
		  먼저 사용할 데이터베이스를 선택할때 작성하는 예약어
          
	-작성 방법
		use 데이터베이스명;
*/
-- market_db 데이터베이스 선택
use market_db;

/*
	select 문 ?
		- 특정 테이블에 저장되어 있는 행 데이터를 조회하여 사용되는 구문.
        
	select 전체 작성 문법
		
			select 조회할_데이터가_저장되어있는_열명
            from   조회할_데이터가_저장된_테이블명
            where  조건값으로_사용될_데이터가_저장된_열명 = 조건값;
            grop by 그룹으로_묶을_데이터들이_저장된_열명
			having 조건식
            order by 정렬할_데이터가_저장된_열명 asc(오름차순) 또는 desc(내림차순)
            limit  숫자;


	select 전체 작성 문법 짧게
			
			select 열명
            from   테이블명
            where  조건열명 = 조건값
            grop by 그룹열명
            having  조건식
            order by 열명 asc(오름차순) 또는 desc(내림차순)
            limit  숫자;

-- ----------------------------------------------------------------

select 핵심 문법1.
			select 조회할_데이터가_저장되어있는_열명1, 열명2, 열명3
            from   조회할_데이터가_저장된_테이블명
            where  조건값으로_사용될_데이터가_저장된_열명 = 조건값;

*/

-- 1번문
-- 실습0. member 테이블의 모든 열의 세로칸에 저장된 데이터를 조회
select mem_id, mem_name, mem_number, addr, phone1, phone2, height, debut_date
from member;

-- select -> 테이블에서 데이터를 조회해서 가져올떄 사용하는 예약어.
-- *      -> 조회에 모든 데이터가 저장된 모든열명을 의미하는 기호.
-- form   -> 테이블에서 데이터를 조회해 온다는 의미의 예약어.
-- member -> 조회할 데이터가 저장된 테이블명.

-- 2번문
select *
from member;
-- 해석 : member 테이블에 저장된 모든 열의 데이터들으 조회해서 가져온다
-- 1번문과 2번문의 내용이 같음

-- 실습1. 회원테이블(member)에 그룹이름이 저장된 mem_name열의 데이터들만 조회
-- 작성 문법
-- select 조회할_데이터가_저장된_열명 from 조회할_테이블명;
   select         mem_name      from member;
   
-- 실습2. 회원테이블(member)에 주소addr, 입사년도debut_date, 그룹이름mem_name 열의 데이터만 조회
   select                    addr,       debut_date,         mem_name from member;

-- 실습3. 회원테이블(member)에 조회할 열명 대신 별칭을 지어서 조회된 결과창에 보여주기 위해서는
-- 		 다음 문법을 사용해서 조회 해 오자.
-- 			select 열명 as 별칭명1, 열명2 as 별칭명2
-- 		 	from 테이블명;
-- 	또는
-- 			select 열명1 별칭명1, 열명2 별칭명2
-- 			from 테이블명;
select mem_name "그룹명", addr as "주소", debut_date as "데뷔일자"
from member;  
-- 실습4. 회원(member)에서 회원그룹명(mem_name 열에 저장된 데이터들)이
-- 		 '블랙핑크'와 같은 행이 있는 모든 열의 데이터를 조회
-- 작성방법
-- 		 select 조회할_데이터가_칸에_저장된_열명
-- 		 from 	조회할_테이블명
-- 		 where	조건에서_사용할_데이터가_저장된_열명 = '같은지_비교할_조건값';

select * 
from member
where mem_name = '블랙핑크';
-- 실습5. member 테이블에서 회원그룹인원(mem_number열의 데이터)이 4명인 그룹의 모든 열의 데이터 조회
select * from member where mem_number = 4;


-- 연산자들

-- 피연산자	<--- 계산하기 위한 비교대상의 데이터
-- 연산자		<--- 피연산자를 통해 계산하기 위한 기호

-- EX.	1(피연산자)+(연산자)3(피연산자)   => 1+3		해석 : 1 과 3을 더해라
-- EX.	1 >  3									해석 : 1이 3보다 크냐?
-- EX. 	1 <= 3 									해석 : 1이 3보다 작거나 같냐?
-- EX.	1 >= 3									해석 : 1이 3보다 더 크거나 같냐?
-- EX.	1 <	 3									해석 : 1이 3보다 더 작냐?
	
-- 실습6. 관계(비교) 연산자 기호들   <= 같거나 작은거 / >= 같거나 큰거 / < 보다 작은거 / > 보다 큰거
-- 		 member테이블에서 회원 그룹 평균키들(height) 중에서 데이터가 162이상인 회원그룹 아이디들과, 회원그룹명들 조회

select mem_id, mem_name, height 
from member
where height >= 162; 

-- -----------------------------------------------------------------------------------

-- 12.30 DB

-- 실습7. 관계(비교) 연산자 기호들   <= 같거나 작은거 / >= 같거나 큰거 / < 보다 작은거 / > 보다 큰거
-- 		 논리 연산자 기호들 			AND(포함)				OR(또는)
-- 	AND는 두 조건을 모두 만족해야 하고 OR는 하나만 맞아도 됨. ( 섞어 쓸떄는 괄호로 묶기 )
-- 	예를 들어 (서울 또는(OR) 경기) AND 4인조라면 두 지역 모두 인원수 조건을 적용


-- 조건1. member 테이블에서 회원그룹 평균키(height 열에 저장된 데이터들) 가 165이상이면서
-- 조건2. 그룹인원 (mem_number 열에 저장된 데이터들)이 6명 초과인 회원그룹들 조회

-- 회원 그룹명(mem_name 열에 저장된 데이터들),
-- 그룹 평균키(height 열에 저장된 데이터들),
-- 그룹인원 (mem_number 열에 저장된 데이터들) 조회

select mem_name, height, mem_number
from member
where height >= 165 and mem_number > 6;


-- member 테이블에서 평균키가 165 이상 이거나 또는 그룹 인원이 6명 초과인 그룹회원의
-- 회원그룹명, 회원평균키, 회원그룹_인원수 조회

select mem_name, height, mem_number
from member
where height >= 165 or mem_number > 6;

-- 실습 7-1-1. BETEEN AND 절 미사용 해서 조회한 경우
-- 회원그룹의 평균키가 163이상 그리고 165이하인 회원그룹의 그룹명,평균키,그룹인원수 조회

select mem_name, height, mem_number
from member
where height >= 163 and height <= 165;


/*
	BETWEEN AND 절 작성 문법  * 필수 사용 *
		
        where 비교할 조건 값들이 저장된 열명 between  범위의 최솟값 and 범위의 최댓값;
	ex. where height between 163 and 165
*/

-- 실습 7-1-2. BETWEEN AND 절 사용한 경우
-- 그룹의 평균키가 163 이상 그리고 165 이하인 회원그릅의 그룹명, 평균키, 그룹 인원수 조회

select mem_name, height, mem_number
from member
where height between 163 and 165;

-- 실습 8. 그룹 평균키가 165 이상이거나 또는 그룹인원이 6명 초과인
-- 		  회원그룹명, 그룹평균키, 그룹인원 데이터 조회

select mem_name, height, mem_number
from member
where height >= 165 or mem_number > 6;

-- 실습 8-1. 회원그릅이 사는 지역(addr열에 저장된 값들)이
-- 			경기 또는 전남 또는 경남 중 한곳이라도 해당되는 그룹의 이름, 주소 조회

-- 	IN()절을 사용하지 않고 조회 
select mem_name, addr
from member
where addr = '경기' or addr = '전남' or addr = '경남';


-- 실습 8-2. 회원그릅이 사는 지역(addr열에 저장된 값들)이
-- 			경기 또는 전남 또는 경남 중 한곳이라도 해당되는 그룹의 이름, 주소 조회

-- IN()절을 사용하여 조회  *필수 사용법*
select mem_name, addr
from member
where addr in ('경기', '전남', '경남');


/*
	Like
    - 문자열 데이터의 일부 글자가 열의 데이터로 포함되어 있는 행에 대한 열값 조회 하는 예약어
	  예를 들어 그룹명(mem_name열에 저장된 값)의 첫글자가 '우'로 시작하는 단어를 포함하는
      데이터가 있는 행에 관한 열의 데이터를 조회할수 있습니다.
      
	-문법
		where 조건열명 LIKE '우%';

*/

-- 실습 9. member테이블에서 회원그룹명 중에서 '우' 단어로 시작하는 단어가 포함된 데이터가
-- 		  저장되어 있으면 그 행에 관한 모든 열의 데이터 조회
select *
from member
where mem_name like '우%';

-- 실습 9-1. LIKE절에 _언더바 기호 사용
-- member 테이블에서 그룹명 중에서 앞 두글자는 상관없고 뒷 단어가 
-- '핑크'인 그룹 회원의 이름이 있으면 회원이름이 있는 행에 관한 모든 열의 데이터 조회
select *
from member
where mem_name like '__핑크';


-- 실습 9-2. LIKE 절에 %단어% 사용
-- member 테이블에서 그룹명 중에서 '마' 문자를 포함하고 있는 그룹명이 있으면?
-- 그 그룹의 행에 관한 모든 열의 데이터를 조회.
select *
from member
where mem_name like '%마%';


-- 실습 9-2-1. LIKE 절에 %단어 사용
-- member테이블에서 그룹명 중에서 '친구'단어로 끝나는 그룹명이 있으면?
-- 그 해당 그룹의 행에 관한 모든 열의 데이터 조회
select *
from member
where mem_name like '%친구';


/*
	서브 쿼리 구문
		-	안쪽 select구문을 이용하여 조회한 결과 데이터들을
			바깥쪽 select구문을 이용해 다시 조회하는 전체 구문을 말함
	
    -문법
		
			select * from 조회할 테이블명
            where 조건열명 > (select * from 조회할 테이블명
							where 조건열명 = 조건열과 비교할 값);
					
*/

-- 실습 10-1. 서브쿼리를 사용하지 않고 두개의 select문장을 사용한 예

-- 문제. 회원 그룹명이 에이핑크인 회원그룹의 평균키보다 큰~ 그룹회원의 정보를 조회

-- 순서1. 일단! 회원 그룹명이 에이핑크인 그룹의 평균키 164를 조회
select height
from member
where mem_name = '에이핑크';

-- 순서2. 에이핑크 그룹의 평균키는 순서1.에서 조회 했으므로 164 입니다.
-- 		 where 조건절의 조건값 자리에 164를 대입해서 164보다 큰! 그룹의 이름과 평균키를 조회
select mem_name, height
from member
where height > 164;

-- 실습 10-2. 서브 쿼리 사용

-- 문제. 회원 그룹명이 에이핑크인 회원그룹의 평균키보다 큰~ 그룹회원의 정보를 조회
select mem_name, height
from member
where height > (select height from member
				where mem_name = '에이핑크');

/*
서브쿼리의 중요성

동적 필터링 : 서브쿼리를 사용하면, 바깥 쪽 select의 조건값을 동적으로 설정할 수 있음
		  이로 인해 쿼리(select문)가 더 유연해진다.

복잡한 조건 처리 : 서브 쿼리는 복잡한 조건을 쉽게 처리 할 수 있게 해주며,
			   특정 값을 기준으로 다른 값을 조회 할 수 있다.
*/

-- --------------------------------------------------------------------
-- 12.30 
-- 03-2 좀 더 깊게 알아보는 select 문
-- --------------------------------------------------------------
/*

	ORDER BY 절
	 - 최종 조회 시 어떤 특정 열의 값을 기준으로 해서 내림차순 또는 오름차순 정렬해서 조회
     
     - 문법

			select * form 조회할 테이블명
            where 조건식
            ORDER BY 정렬할 데이터가 저장된 열명 ASC 또는 DESC;
            
	- 참고.
			
			ASC	 -> Ascending의 약자로 오름차순 정렬
            DESC -> Descending의 약자로 내림차순 정렬
*/

select * from member;

-- 실습1. 그룹 회원의 데뷔일자(debut_date 열에 저장된 날짜들)를 기준으로
-- 		 오름차순 정렬(데뷔일자가 빠른 날짜순) 하여 조회시 order by 를 사용한다.

select * from member
order by debut_date asc;


-- 실습2. 데뷔일자데이터(debut_date 열에 저장된 날짜들)을 기준으로
-- 		 내림차순 정렬(데뷔일자가 늦은순)하여 조회시 order by를 사용한다.

select * from member
order by debut_date desc;

-- 실습3. order by 절과 where 조건절 함께 사용하기

-- 그룹 평균키(height열에 저장된 데이터들)가 164 이상인 
-- 									그룹 회원들의 평균키가 큰 순서대로(내림차순) 정렬
-- 그룹명(mem_name 열에 저장된 데이터들), 
-- 그룹아이디(mem_id 열에 저장된 데이터들), 
-- 그릅평균키(height 열에 저장된 데이터들),
-- 데뷔날짜(debut_date 열에 저장된 데이터들) 조회

select mem_name, mem_id, height, debut_date
from member
where height >= 164
order by height desc;


-- 실습4. order by 절과 where 조건절 함께 사용하기2
-- 		 (정렬 조건 하나 이상 설정가능)

-- 그룹 평균키(height열에 저장된 데이터들)가 큰(내림차순) 순서대로 정렬해서 조회하되,
-- 같은 평균키를 가진 그룹들이 있으면 데뷔일자가 빠른순서(오름차순)로 최종 정렬해서 조회

select mem_name, mem_id, height, debut_date
from member
where height >= 164
order by height desc, debut_date asc;


-- ------------------------------------------------------------------
-- LIMIT 예약어 :	
-- 				테이블에 저장된 전체 행 들 중에서
-- 				조회를 원하는 행의 갯수를 정해서 조회할때 사용하는 예약어.

/*
	작성 문법
			select * from 조회할 테이블명
            where 조건식
            order by 정렬할 데이터가 저장된 열명 asc 또는 desc
            limit 조회할 행의 갯수를 숫자로 작성;
            
            select * from 테이블명
            where 조건식
            order by 열명 asc 또는 desc
            limit 조회할 행 갯수;
            
*/

-- 실습5. member 테이블에서 전체 행 데이터(레코드)를 중에서 3개의 행만 조회
select * from member
limit 0,3; 	-- 3은 0,	3과 같은 의미
			-- 	  0 index 행의 번호 위치의 행부터 3개의 행을 잘라서 조회해 옴

-- limt 작성 문법
-- 		limit 조회할 행의 index 위치번호, 몇개의 행을 조회 할건지 행 갯수;
-- 		limit 0,3; 

-- 실습6. member테이블에서 전체 행 데이터들 중에서
-- 		 데뷔일자가 빠른순(asc)으로  회원정보 3건만 조회하려면?
-- 		 order by절과 limit 시작행 인덱스 위치번호, 조회할 행의 갯수;

select * from member
order by debut_date asc
limit 0,3;

-- 실습7. member테이블에서 회원그룹 평균키가 큰 순(desc)으로 정렬해서 조회하되,
-- 		 정렬해서 조회한 결과 데이터들 중에서
-- 		 3 index 위치 행의 레코드 부터 2개의 행(레코그)만 조회

select * from member
order by height desc
limit 3,2;

-- -----------------------------------------------------------------------
-- DISTINCT 예약어 : 조회할 열의 데이터들이 중복되면 중복된 데이터를 1개만 남기고 조회시키는 예약어.
-- 			요약	 : 중복된 열의 데이터가 저장되어 있으면 하나로 조회하는 예약어.

/*
	작성 문법
			select disinct 열명
            from 테이블명
            where 조건식
            order by 열명 정렬방식의 값(오름,내림)
            limit 행번호, 행갯수;

*/

-- 실습8. 모든 그룹회원의 사는 지역(addr열에 저장된 데이터들), 그룹이름 조회

select mem_name, addr from member;

-- 실습8-1. order by 절을 사용해 같은 지역에 사는 주소들을 오름차순 정렬해 사는지역과 그룹이름 조회

select mem_name, addr from member
order by addr asc;

-- 실습8-2. distinct 사용해서 열의 중복된 데이터를 하나로 통일해서 하나의 데이터만 조회

select distinct addr
from member
order by addr asc;

-- --------------------------------------------------------------------------

/*
	GROUP BY 절
	- group by 절은 데이터베이스에서 데이터를 그굷으로 묶는 데 사용되는 예약어
	- 예를 들어, 같은 날짜에 해당되는 데이터들을 하나의 그룹으로 묶어 관리 할수 있다.
    - group by 절은 보통 sum, count, avg 같은 집계 함수와 함께 사용해야 한다.
    - 예를 들어, 각 카테고리별로 판매량의 합계를 구할때 사용합니다.
    
    -작성 문법
    
    SELECT 열명1, 집계함수명(열명2)
            FROM 조회할테이블명
            GROUP BY 그룹으로묶을_같은데이터가_저장된_열명
            HAVING 조건식
            ORDER BY 정렬기준열명 정렬방식
            LIMIT 숫자;
    
    
		-제공해 주는 집계함수들
        
        sum() : 열명을 sum(열명)로 지정하면 열에 저장된 데이터들을 합계를 하여 변환
        avg() : 열명을 avg(열명)로 지정하면 열의 저장된 데이터들을 평균을 구해서 변환
        min() : 열명을 min(열명)로 지정하면 열의 저장된 데이터들을 최솟값을 구해서 변환
        max() : 열명을 max(열명)로 지정하면 열의 저장된 데이터들을 최댓값을 구해서 변환
        count() : 열명을 count(열명)로 지정하면 열의 저장된 데이터들의 행의 개수를 센다
        count(distinct) : 열명을 count(distinct)로 지정하면 열의 저장된 데이터들의 
						  행의 개수를 세지만 중복된 것은 1개만 표시한다.
*/

select * from buy;
-- 실습9.
-- 'buy'테이블에서 각 mem_id(회원 아이디) 별로 총 구매 수량을 계산해서
-- 	계산한 총 구매 수량과 각 회원그룹 아이디를 같이 조회

-- 순서1. 각 회원 그룹단위로 한번 상품 구매시 구매한 수량 조회
select mem_id as "그룹아이디", amount as "한번구매시 구매한 수량"
from buy;

-- 순서2. 각 회원 그룹 아이디 단위로 묶어서 한번만 조회된 그룹아이디로 표시 하되
-- 		 (group by 그룹으로 묶을 같은 데이터가 저장된 열명)을 이용해서
-- 		그룹 아이디 별로 조회 해보자

/* 
select mem_id as '그룹아이디' from buy;

로  조회 하면 아래와 같이 조회 결과 가 나온다.  
그런데 그룹 아이디가 중복 조회되어 나온다.
이유는 각 회원 그룹들은 상품 구매를 한번만 한것이 아니기 때문에 
여러 행의 정보중 그룹아이디 만 각각 조회되서 나온것이기때문에
만약  회원그룹 아이디 단위로  구매한 상품 가격들을 합쳐서  
구매한 총상품 구매 수량 구해서  회원 그룹 아이디별로 ~ 총구매 수량만 조회돼서 나오게 해야 한다면? 
group by mem_id; 를 끝에 작성해  
mem_id열에 세로 방향으로 저장된 아이디들을 하나의 회원그룹아이디 단위로 묶어서 하나만 조회되게 시켜야 
각 행의 각각 구매한 상품 수량을 합계한 총상품 구매수량 또한 같이 조회되서 나오게 할수 있을 것이다.
   
그룹아이디
APN
APN
APN
APN
BLK
BLK
BLK
GRL
MMU
MMU
MMU
MMU
*/

-- 순서3. group by mem_id;를 끝에 작성해
-- 		 mem_id열에 세로 방향으로 저장된 아이디들을 하나의 그룹으로 묵어서 하나만 조회되게 시켜라

select mem_id as "그룹아이디"
from buy
group by mem_id;

-- 순서4. 'buy' 테이블에서 각 mem_id(회원 아이디) 별로 총 구매 수량을 계산해서
-- 		 계산한 총 구매 수량과 같이 조회하기 위해 추가
--       이때 sum이라는 집계함수를 작성하여 amount 열에 조회되는 모든 행 위치의 열값들을 추출해
--       + 모두 합계한 회원 그룹 아이디 별 총 구매 수량을 조회 화면에 같이 보여줄수 있음

select mem_id as '그룹아이디', sum(amount) as '총 구매수량'
from buy
group by mem_id;

-- 실습10.
-- buy테이블에서 조회하는데...
-- 그룹아이디별로 묵은 후
-- 그룹아이디별로 구매한 상품들의 총 구매 금액을 계산하여
-- 그룹아이디, 총구매수량, 총구매 금액 을 조회하자

select mem_id, sum(amount)as '총구매수량', sum(amount * price)as '총구매 금액'
from buy
group by mem_id;

-- 실습11. 전체 회원그룹이 구매한 총 구매 수량의 평균을 구해서 조회된 결과를 조회

select avg(amount) as '전체회원 그룹들이 구매한 상품 수량의 평균'
from buy;

-- 실습12. 각~ 회원그룹들(mem_id)이 한번 구매시 몇개의 상품을 각각 구매했는지 평균 구매 갯수 조회

-- 참고. 각~ 회원그룹들을 식별할 유일한 교유값은 mem_id열에 저장된 그룹id를 그룹으로 묵어주자

select mem_id as '회원 그룹아이디', avg(amount) as '평균 구매 개수'
from buy
group by mem_id; 

-- 실습13. member테이블에 저장된 그룹회원의 전체 행의 갯수 조회

select count(*) as '전체 행 개수' from member;

-- 실습13-1. member테이블에서 연락처(phone1,phone2 열에 저장된 데이터)가
-- 		  저장되어 있는 그룹회원의 레코드(행) 갯수만 조회

select count(phone1) '연락처가 있는 그룹 행의 수' from member;





