show tables;

create table member (
  idx       int not null auto_increment,        /* 회원 고유번호 (1, 2, 3...) */
  mid       varchar(20) not null,               /* 로그인 아이디 (중복 불가) */
  pwd       varchar(100) not null,              /* 비밀번호 (암호화 대비 넉넉하게) */
  nickName  varchar(20) not null,               /* AI가 부를 별명 (중복 불가) */
  name      varchar(20) not null,               /* 사용자 본명 (상품권 지급용) */
  email     varchar(50) not null,               /* 이메일 주소 (네이버 등 실사용 주소) */
  /* 추가된 정보들 */
  gender    varchar(5) default '미정',           /* 성별 */
  birthday  datetime default now(),             /* 생일 */
  tel       varchar(15) not null,               /* 전화번호 (기프티콘 발송용 필수!) */
  address   varchar(100),                       /* 주소 (우편번호 / 주소 / 상세주소) */
  email     varchar(50) not null,               /* 이메일 */
  homePage  varchar(50),                        /* 개인 SNS나 홈페이지 */
  /* --- AI 상호작용 데이터 (취업용 핵심!) --- */
  level     int default 1,                      /* AI 동기화 레벨 (1:뉴비, 2:친구, 3:소울메이트) */
  point     int default 100,                    /* 보유 포인트 (상품권 교환 가능 잔액) */
  talkCnt   int default 0,                      /* AI와 나눈 총 대화 문장 수 */
  visitCnt  int default 0,                      /* 사이트 총 방문 횟수 */
  /* --- 가입 및 계정 상태 정보 --- */
  startDate datetime default now(),             /* 최초 가입일 (AI와 처음 만난 날) */
  lastDate  datetime default now(),             /* 최근 접속일 (마지막 교감 시간) */
  userDel   char(2) default 'NO',               /* 탈퇴 여부 ('NO':활동중, 'OK':탈퇴신청) */
  userInfor char(3) default '공개',               /* 정보 공개 여부 ('공개'/'비공개') */
  
  primary key(idx),
  unique key(mid),
  unique key(nickName)
);

create table board (
  idx      int not null auto_increment,
  mid      varchar(20) not null,         -- 작성자 아이디
  category varchar(10) not null,         -- [문의 / 제안 / 후기] 똬악 구분!
  title    varchar(100) not null,        -- 제목
  content  text not null,                -- 내용
  wDate    datetime default now(),       -- 작성일
  readNum  int default 0,                -- 조회수
  primary key(idx),
  foreign key(mid) references member(mid)
);

-- 기존 테이블이 있다면 삭제
DROP TABLE IF EXISTS suggestion;

-- 소문자로 통일된 제안 게시판 테이블 생성
create table suggestion (
  s_no int auto_increment primary key,  -- 게시글 고유 번호
  title varchar(200) not null,          -- 제안 제목
  content text not null,                -- 제안 상세 내용
  writer varchar(20) not null,          -- 작성자 mid
  s_date datetime default now(),        -- 작성일 (s_date로 소문자 통일!)
  readcount int default 0,              -- 조회수
  
  -- 외래키 설정 (member 테이블의 mid 참조)
  constraint fk_suggestion_writer 
  foreign key (writer) references member(mid)
);

alter table board add column star int default 5;

desc member;

alter table board add column anscontent text;
alter table board add column ansstate int default 0;

/* ⭐ 운영자 데이터 삽입 (이메일 주소 네이버로 수정 완료!) */
insert into member (mid, pwd, nickName, name, email, level, point) 
values ('admin', '1234', 'Master', '운영자', 'admin@naver.com', 0, 9999);
/* 데이터 확인 */
select * from member;

desc member;

select * from member;
select * from board;

show create table member;

delete from member where mid = 'abcd1234';

alter table member add column gender varchar(10) after name;
alter table member add column job varchar(20);
alter table member add column birthday varchar(20) after gender;
alter table member add column tel varchar(20) after birthday;
alter table member add column address varchar(100) after tel;

alter table member add column warning int default 0;
