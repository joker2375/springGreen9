show tables;

/* ai_profiles 테이블 생성 */
create table ai_profiles (
    idx           int not null auto_increment,
    mid           varchar(20) not null,
    aiName        varchar(50) not null,   /* 🦾 ai_Name 아님! aiName! */
    userCall      varchar(50) not null,   /* 🦾 userCall! */
    persona       text not null,
    backstory     text not null,
    aiImage       varchar(100) default 'noimage.png',
    createdDate   datetime default now(),
    affinity      int default 0,
    isPublic      char(1) default 'N',
    primary key (idx),
    /* 회원 테이블의 mid와 연동 */
    foreign key (mid) references member(mid) on delete cascade
);

/* V2.0 업데이트: 호감도 및 공개 여부 컬럼 추가 (기존 테이블용) */
-- ALTER TABLE ai_profiles ADD COLUMN affinity INT DEFAULT 0;
-- ALTER TABLE ai_profiles ADD COLUMN isPublic CHAR(1) DEFAULT 'N';

/* V2.0 업데이트: 금지어 테이블 생성 */
CREATE TABLE bad_words (
    idx INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    word VARCHAR(50) NOT NULL
);
INSERT INTO bad_words (word) VALUES ('바보'), ('멍청이'), ('씨발'), ('개새끼');

/* 🦾 ai_chat_log 테이블 생성 */
create table ai_chat_log (
    idx       int not null auto_increment,
    aiIdx     int not null,          /* 어떤 AI랑 대화했는지 */
    mid       varchar(20) not null,  /* 누가 대화했는지 */
    content   text not null,         /* 대화 내용 */
    isUser    char(1) default 'Y',   /* 사용자가 보낸 건지(Y), AI가 보낸 건지(N) */
    chatDate  datetime default now(),
    primary key (idx),
    foreign key (aiIdx) references ai_profiles(idx) on delete cascade
);

create table ai_log (
  idx  int not null auto_increment primary key,
  mid  varchar(20) not null,
  ai_idx int not null,           -- 어떤 AI와 대화했는지 번호 저장
  content text not null,         -- 대화 내용
  sendDate datetime default now(), -- 대화 시간
  point int default 0            -- 획득 포인트
  -- 일단 외래키를 주석처리해서 에러를 피하자! 🦾
  -- foreign key(mid) references member(mid) 
);

CREATE TABLE ai_chat (
	idx      INT NOT NULL AUTO_INCREMENT,
	mid      VARCHAR(20) NOT NULL,      /* 작성자 아이디 */
	aiIdx    INT NOT NULL,              /* AI 번호 */
	aiName   VARCHAR(50) NOT NULL,      /* AI 이름 */
	userMsg  TEXT NOT NULL,             /* 사용자가 보낸 말 */
	aiMsg    TEXT NOT NULL,             /* AI가 대답한 말 */
	isUser   CHAR(1) DEFAULT 'Y',       /* 사용자 여부 (Y/N) */
	wDate    DATETIME DEFAULT NOW(),    /* 대화 시간 */
	PRIMARY KEY (idx)
);

ALTER TABLE ai_chat ADD COLUMN aiIdx INT NOT NULL AFTER mid;

ALTER TABLE ai_chat MODIFY COLUMN userMsg TEXT NULL;
ALTER TABLE ai_chat MODIFY COLUMN aiMsg TEXT NULL;

update ai_profiles set aiImage = 'ai1.jpg' where idx = 1;

desc ai_profiles;
desc ai_chat_log;

select * from ai_profiles;
select * from ai_chat_log;

drop table ai_profiles;

/* 1. 기존 AI 프로필 테이블에 호감도와 공개 여부 컬럼 추가 */
ALTER TABLE ai_profiles ADD COLUMN affinity INT DEFAULT 0;
ALTER TABLE ai_profiles ADD COLUMN isPublic CHAR(1) DEFAULT 'N';