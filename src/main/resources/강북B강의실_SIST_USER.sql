
-- >>>> ==== XEPDB1 이라는 PDB 에서만 사용 가능한 오라클 사용자 계정 SIST_USER 생성하기 (Local User) ====  <<<< --
   
--- 오라클 계정 생성을 위해서 SYS 또는 SYSTEM 으로 연결하여 작업을 해야 합니다. [SYS 시작]  ---

--> 강북B강의실_SYS
show user; 
-- USER이(가) "SYS"입니다.

-- >> == 현재 컨테이너 확인 하기 == << --
show con_name;

/*
CON_NAME
------------------------------
XEPDB1
*/


-- >> == 현재 존재하는 PDB 목록 확인 하기 == << --
show pdbs;

/*
    CON_ID CON_NAME                       OPEN MODE  RESTRICTED
---------- ------------------------------ ---------- ----------
         3 XEPDB1                         READ WRITE NO        

● XEPDB1    → 실제 사용용 PDB

Oracle Instance 안에
CDB$ROOT
 └─ XEPDB1
이러한 공간 구조로 되어있음.
*/


-- >> == 현재 컨테이너 확인 하기 == << --
show con_name;

/*
CON_NAME
------------------------------
XEPDB1
*/


-- >> == 현재 컨테이너(XEPDB1) 에서만 사용가능한 계정명이 SIST_USER 이고 암호가 qwer1234$ 인 오라클 사용자 계정 생성 하기 == << --
create user SIST_USER identified by qwer1234$ default tablespace users; 
-- User SIST_USER이(가) 생성되었습니다.

-- 위에서 생성되어진 SIST_USER 이라는 오라클 일반사용자 계정에게 오라클 서버에 접속이 되어지고,
-- 테이블 생성 등등을 할 수 있도록 여러가지 권한을 부여해주겠습니다.
grant connect, resource, create view, unlimited tablespace to SIST_USER;
-- Grant을(를) 성공했습니다.


----- **** ===== 오라클 계정 SIST_USER 생성하기 끝 ===== **** ------

/*
   Oracle SQL Developer 에서
   상단 좌측의 접속에 들어간다.
   초록색 + 버튼을 클릭한다.
   Name 에는 강북B강의실_SIST_USER
   사용자명 : SIST_USER
   비밀번호 : qwer1234$
   롤 : 기본값
   비밀번호 체크박스에 체크클릭
   호스트 이름 : 211.238.142.54 
   포트 : 1521
   서비스 이름 : XEPDB1

   밑에 "테스트" 버튼을 클릭하면 "성공" 이라고 나오면 "저장" 버튼을 클릭한다.
*/

-----------------------------------------------------------------------

--> local_sys
show user;
-- USER이(가) "SYS"입니다.


------ **** 데이터베이스 링크(database link) 만들기 **** -------
   1. 탐색기에서 C:\oraclexe\app\oracle\product\11.2.0\server\network\ADMIN 에 간다.
   1. DB클라이언트 컴퓨터의 탐색기에서 C:\OracleXE18C\product\18.0.0\dbhomeXE\network\admin 에 간다.
   1. DB클라이언트 컴퓨터의 탐색기에서 C:\OracleXE21C\product\21c\homes\OraDB21Home1\network\admin 에 간다.
   
   2. tnsnames.ora 파일을 메모장으로 연다.
   
   3. 
     BCLASS =
      (DESCRIPTION =
        (ADDRESS = (PROTOCOL = TCP)(HOST = 211.238.142.54)(PORT = 1521))
        (CONNECT_DATA =
          (SERVER = DEDICATED)
          (SERVICE_NAME = XEPDB1)
        )
      )
   

     을 추가한다.
     HOST = 211.238.142.54 은 연결하고자 하는 원격지 오라클서버의 IP 주소이다.
     그런데 전제조건은 원격지 오라클서버(211.238.142.54)의 방화벽에서 포트번호 1521 을 허용으로 만들어주어야 한다.
     
     그리고 BCLASS 를 'Net Service Name 네트서비스네임(넷서비스명)' 이라고 부른다.
     
     CHAESAM =
      (DESCRIPTION =
        (ADDRESS = (PROTOCOL = TCP)(HOST = 211.238.142.22)(PORT = 1521))
        (CONNECT_DATA =
          (SERVER = DEDICATED)
          (SERVICE_NAME = XE)
        )
      )

      을 추가한다.
     
   4. 명령프롬프트를 열어서 원격지 오라클서버(211.238.142.54)에 연결이 가능한지 테스트를 한다. 
      C:\Users\w2krg>tnsping BCLASS 5

        TNS Ping Utility for 64-bit Windows: Version 21.0.0.0.0 - Production on 26-10월-2026 21:43:05
        
        Copyright (c) 1997, 2021, Oracle.  All rights reserved.
        
        사용된 매개변수 파일:
        C:\OracleXE21C\product\21c\homes\OraDB21Home1\network\admin\sqlnet.ora
        
        
        별칭 분석을 위해 TNSNAMES 어댑터 사용
        (DESCRIPTION = (ADDRESS = (PROTOCOL = TCP)(HOST = 211.238.142.54)(PORT = 1521)) (CONNECT_DATA = (SERVER = DEDICATED) (SERVICE_NAME = XEPDB1)))에 접속하려고 시도하는 중
        확인(30밀리초)
        확인(50밀리초)
        확인(50밀리초)
        확인(40밀리초)
        확인(40밀리초)
      
      C:\Users\w2krg>tnsping CHAESAM 5

        TNS Ping Utility for 64-bit Windows: Version 21.0.0.0.0 - Production on 01-2월 -2026 00:35:28
        
        Copyright (c) 1997, 2021, Oracle.  All rights reserved.
        
        사용된 매개변수 파일:
        C:\OracleXE21C\product\21c\homes\OraDB21Home1\network\admin\sqlnet.ora
        
        
        별칭 분석을 위해 TNSNAMES 어댑터 사용
        (DESCRIPTION = (ADDRESS = (PROTOCOL = TCP)(HOST = 211.238.142.22)(PORT = 1521)) (CONNECT_DATA = (SERVER = DEDICATED) (SERVICE_NAME = XE)))에 접속하려고 시도하는 중
        확인(40밀리초)
        확인(50밀리초)
        확인(50밀리초)
        확인(40밀리초)
        확인(50밀리초)   
        
        
    5.  데이터베이스 링크(database link) 만들기
    
    create database link chaesamServer
    connect to hr identified by happy   -- 이때 hr 과 암호 happy 는 연결하고자 하는 원격지 오라클서버(211.238.142.22)의 계정명과 암호 이다. 
    using 'CHAESAM';  -- CHAESAM 는 Net Service Name 네트서비스네임(넷서비스명) 이다.
    -- Database link CHAESAMSERVER이(가) 생성되었습니다.
    
 -- drop database link bclassServer;
 /*
    create database link bclassServer
    connect to SIST_USER identified by qwer1234$
    using 'BCLASS';
 */   
    create database link bclassServer
    connect to SIST_USER identified by qwer1234$   -- 이때 SIST_USER 과 암호 qwer1234$ 는 연결하고자 하는 원격지 오라클서버(211.238.142.54)의 계정명과 암호 이다. 
    using 'BCLASS';  -- BCLASS 는 Net Service Name 네트서비스네임(넷서비스명) 이다.
    -- Database link BCLASSSERVER이(가) 생성되었습니다.
    
    
    ---- *** 생성되어진 데이터베이스 링크를 조회해봅니다. *** -----
    select *
    from user_db_links;
    /*
        --------------------------------------------------------------
         DB_LINK        USERNAME   PASSWORD      HOST        CREATED
        -------------------------------------------------------------- 
         SIXCLASSSERVER  SISTUSER                SIXCLASS    26/02/01
                                              -- SIXCLASS 는 Net Service Name 네트서비스네임(넷서비스명) 이다.
         CHAESAMSERVER   HR                      CHAESAM     26/02/01
         BCLASSSERVER	 SIST_USER				 BCLASS	     26/10/26
                                              -- BCLASS 는 Net Service Name 네트서비스네임(넷서비스명) 이다.
    */
    
    select * 
	from genie_music@chaesamServer;  --- 원격지 오라클서버(211.238.142.22)
	
    create table genie_music
    as
    select * 
	from genie_music@chaesamServer;
    
    select * 
	from genie_music;
    
    select count(*) 
	from genie_music;
    -- 699
    
    desc genie_music;


--> 강북B강의실_SIST_USER
show user;
-- USER이(가) "SIST_USER"입니다.
        
create table genie_music
(NO        NUMBER  NOT NULL      
,CNO       NUMBER        
,RANK      NUMBER  NOT NULL      
,TITLE     VARCHAR2(200) NOT NULL 
,SINGER    VARCHAR2(100) NOT NULL 
,ALBUM     VARCHAR2(200) NOT NULL 
,POSTER    VARCHAR2(260) NOT NULL 
,STATE     CHAR(6)       
,IDCREMENT NUMBER        
,KEY       VARCHAR2(100) 
,HIT       NUMBER        
,LIKECOUNT NUMBER
);

select *
from genie_music;


------------- >>>>>>> 제품관리 시작 <<<<<<< -----------------------
create table tbl_products  
(prodno number
,prodname Nvarchar2(40)
,description Nvarchar2(500)
,orgfilename Nvarchar2(100)
,filename    Nvarchar2(300)
,constraint PK_tbl_products_prodno primary key(prodno)
);
-- Table TBL_PRODUCTS이(가) 생성되었습니다.

select *
from tbl_products
order by prodno desc;

create sequence seq_prodno;
-- Sequence SEQ_PRODNO이(가) 생성되었습니다.


select prodno, prodname, description, orgfilename, filename
from tbl_products
order by prodno desc;

------------- >>>>>>> 제품관리 끝 <<<<<<< -----------------------
    

--> local_sys
show user;
-- USER이(가) "SYS"입니다.

select *
from genie_music@bclassServer;

insert into genie_music@bclassServer
select * 
from genie_music
order by no asc;
-- 699개 행 이(가) 삽입되었습니다.

commit;

select * 
from sistuser.genie_music;


    
    ---- *** 데이터베이스 링크 삭제하기 *** ----
     drop database link TEACHERSERVER;
  -- Database link TEACHERSERVER이(가) 삭제되었습니다.
    
    
    
    
-- >>>> ==== XEPDB1 이라는 PDB 에서만 사용 가능한 오라클 사용자 계정 FINAL_ORAUSER 생성하기 (Local User) ====  <<<< --
   
--- 오라클 계정 생성을 위해서 SYS 또는 SYSTEM 으로 연결하여 작업을 해야 합니다. [SYS 시작]  ---

--> 강북B강의실_SYS
show user; 
-- USER이(가) "SYS"입니다.

-- >> == 현재 컨테이너 확인 하기 == << --
show con_name;

/*
CON_NAME
------------------------------
XEPDB1
*/


-- >> == 현재 존재하는 PDB 목록 확인 하기 == << --
show pdbs;

/*
    CON_ID CON_NAME                       OPEN MODE  RESTRICTED
---------- ------------------------------ ---------- ----------
         3 XEPDB1                         READ WRITE NO        

● XEPDB1    → 실제 사용용 PDB

Oracle Instance 안에
CDB$ROOT
 └─ XEPDB1
이러한 공간 구조로 되어있음.
*/


-- >> == 현재 컨테이너 확인 하기 == << --
show con_name;

/*
CON_NAME
------------------------------
XEPDB1
*/


-- >> == 현재 컨테이너(XEPDB1) 에서만 사용가능한 계정명이 FINAL_ORAUSER 이고 암호가 bclass 인 오라클 사용자 계정 생성 하기 == << --
create user FINAL_ORAUSER identified by bclass default tablespace users; 
-- User FINAL_ORAUSER이(가) 생성되었습니다.

-- 위에서 생성되어진 FINAL_ORAUSER 이라는 오라클 일반사용자 계정에게 오라클 서버에 접속이 되어지고,
-- 테이블 생성 등등을 할 수 있도록 여러가지 권한을 부여해주겠습니다.
grant connect, resource, create view, unlimited tablespace to FINAL_ORAUSER;
-- Grant을(를) 성공했습니다.


----- **** ===== 오라클 계정 FINAL_ORAUSER 생성하기 끝 ===== **** ------

/*
   Oracle SQL Developer 에서
   상단 좌측의 접속에 들어간다.
   초록색 + 버튼을 클릭한다.
   Name 에는 강북B강의실_FINAL_ORAUSER
   사용자명 : FINAL_ORAUSER
   비밀번호 : bclass
   롤 : 기본값
   비밀번호 체크박스에 체크클릭
   호스트 이름 : 211.238.142.54 
   포트 : 1521
   서비스 이름 : XEPDB1

   밑에 "테스트" 버튼을 클릭하면 "성공" 이라고 나오면 "저장" 버튼을 클릭한다.
*/

-----------------------------------------------------------------------

--> local_sys
show user;
-- USER이(가) "SYS"입니다.    
    
    
    
    
    
    
    
    
    
    
    
    
    
    