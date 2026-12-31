-- 계정 생성  SPRING/1234
PS C:\> docker exec -it oracle21c bash
bash-4.4$ sqlplus / as sysdba
SQL> ALTER SESSION SET "_ORACLE_SCRIPT"=true;
SQL> CREATE USER SPRING IDENTIFIED BY 1234;
SQL> GRANT CONNECT, RESOURCE TO SPRING;
SQL> ALTER USER SPRING DEFAULT TABLESPACE USERS QUOTA UNLIMITED ON USERS;

-- USERS 테이블 생성
-- 회원정보
-- 사용자 아이디     문자(12)       기본키
-- 사용자 비밀번호   문자(12)       필수입력
-- 사용자 이름       문자(30)       필수입력
-- 이메일            문자(320)      EMAIL
-- 포인트            숫자(10)       기본값 1000
-- 가입일            날짜           기본값 SYSDATE



-- USERS 테이블 생성
CREATE TABLE TUSER 
(
USER ID           VARCHAR2(12)   PRIMARY KEY
,PASSWD           VARCHAR2(12)   NOT NULL 
,USER NAME        VARCHAR2(30)   NOT NULL 
,EMAIL            VARCHAR2(320)   
,UPOINT           NUMBER(10)     DEFAULT 1000
,REGDATE          DATE           DEFAULT SYSDATE
)

--한줄 추가
INSERT INTO TUSER (
    USERID,
    PASSWD,
    USERNAME,
    EMAIL    
) VALUES ( 'ADMIN',
           '1234',
           '관리자',
           'admin@green.com'
            );
COMMIT;

-- 목록 조회 : 정렬포함
SELECT
    USERID,
    PASSWD,
    USERNAME,
    EMAIL,
    UPOINT,
    REGDATE
FROM
    TUSER
ORDER BY REGDATE DESC;

-- 한명만 조회 -PRIMARY KEY 로 조회
SELECT
    USERID,
    PASSWD,
    USERNAME,
    EMAIL,
    UPOINT,
    REGDATE
FROM
    TUSER
WHERE 
  USERID  = 'ADMIN';
  
  
UPDATE TUSER
SET
    PASSWD ='1234',
    EMAIL  ='admin@green.com',
    UPOINT  = UPOINT + 10
WHERE
    USERID = 'ADMIN'
    AND PASSWD = '1234'
   ;


--------------------------------------------------------------------------------
-- 멀티 게시판
--------------------------------------------------------------------------------


CREATE TABLE BOARD (
  
   IDX           NUMBER(8, 0)      PRIMARY KEY  --글번호 자동증가 , 기본키
  ,MENU_ID       VARCHAR2(6)       
      REFERENCES MENUS( MENU_ID )
  ,TITLE         VARCHAR2(300)     NOT NULL      
  ,CONTENT       VARCHAR2(400)
  ,WRITER        VARCHAR2(12)
  ,REGDATE       DATE              DEFAULT SYSDATE
  ,HIT           NUMBER(6,0)       DEFAULT0
  
)


-- 번호 자동증가 
--1) SEQUENCE 객체를 사용한다. : ORACLE, MSSQL
-- SEQUENCE는 번호 자동발급기 
MYSQL,MARIADB : IDX INT AUTO_INCREMENT
MSSQL         : IDX INT IDENTITY
    
    
--2) SQL 문으로 처리 - 서브 쿼리를 이용 
INSERT BOARD
VALUES ((SELECT NVL(MAX(IDX),0) +1 FROM BOARD,),'제목');



CREATE SEQUENCE SEQ_IDX;


값을 가져올때 
SELECT SEQ_IDX.NEXTVAL FROM DUAL; -- 새번호
SELECT SEQ_IDX.CURRVAL FROM DUAL; -- 현재번호
  
---------------------------------------------------------------------------------


  
  
















