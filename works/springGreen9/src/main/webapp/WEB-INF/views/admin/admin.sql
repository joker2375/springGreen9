show tables;

create table sys_log (
  idx int not null auto_increment primary key, -- 고유 번호
  category varchar(20) not null,               -- 분류 (shop, gift, ai, member)
  activity_type varchar(20) not null,          -- 유형 (insert, delete, buy, create)
  mid varchar(20),                             -- 활동 주체 (아이디)
  content text,                                -- 상세 내용 (한글 메시지)
  log_date datetime default now()              -- 발생 일시
);

select * from sys_log;