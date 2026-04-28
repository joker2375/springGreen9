show tables;

drop table if exists gift_log;
drop table if exists gift_shop;

insert into gift_shop (category, product_name, price, product_image, content)
values 
('상품권', '해외여행 패키지', 3000000, 'overseas travel.jpg', '7박 9일 꿈의 여행 🦾'),
('상품권', '제주도 여행권', 1000000, 'Jeju Island.jpg', '푸른 바다 제주도 2박 3일 🌌'),
('상품권', '구글 기프트카드', 50000, 'GooglePlay.jpg', '구글 플레이 5만원권 🚀'),
('상품권', 'e마트', 50000, 'Emart5.jpg', 'e마트 쿠폰 5만원'),
('편의점', 'e마트', 10000, 'Emart1.jpg', 'e마트 쿠폰 1만원'),
('편의점', '올리브영', 100000, 'Olive Young10.jpg', '올리브영 쿠폰 10만원'),
('상품권', '올리브영', 50000, 'Olive Young5.jpg', '올리브영 쿠폰 5만원'),
('상품권', '올리브영', 10000, 'Olive Young1.jpg', '올리브영 쿠폰 1만원'),
('상품권', '롯데시네마 1매', 10000, 'Lotte Cinema.jpg', '롯데시네마 영화관람권 1매'),
('상품권', 'cgv영화 관람권 1매', 10000, 'cgvMovie.jpg', 'CGV영화 관람권 1매'),
('카페', '빽다방', 30000, 'Paik’s Coffee3.jpg', '빽다방 커피쿠폰 3만원'),
('카페', '빽다방', 10000, 'Paik’s Coffee1.jpg', '빽다방 커피쿠폰 1만원'),
('카페', '메가커피', 30000, 'Mega Coffee3.jpg', '메가커피 커피쿠폰 3만원'),
('카페', '메가커피', 10000, 'Mega Coffee1.jpg', '메카커피 커피쿠폰 1만원'),
('카페', '공차', 20000, 'GongCha2.jpg', '공차 커피쿠폰 2만원'),
('카페', '공차', 10000, 'GongCha1.jpg', '공차 커피쿠폰 1만원'),
('카페', '스타벅스', 50000, 'Starbucks5.jpg', '스타벅스 커피쿠폰 5만원'),
('카페', '스타벅스', 30000, 'Starbucks3.jpg', '스타벅스 커피쿠폰 3만원'),
('카페', '스타벅스', 10000, 'Starbucks1.jpg', '스타벅스 커피쿠폰 1만원'),
('상품권', '문화상품권', 50000, 'gift card5.jpg', '문화상품권 5만원'),
('상품권', '문화상품권', 30000, 'gift card3.jpg', '문화상품권 3만원'),
('상품권', '문화상품권', 10000, 'gift card1.jpg', '문화상품권 1만원'),
('편의점', 'GS25', 50000, 'gsGift5.jpg', 'GS25편의점 쿠폰 5만원'),
('편의점', 'GS25', 10000, 'gsGift1.jpg', 'GS25편의점 쿠폰 1만원'),
('편의점', 'GS25', 5000, 'gsGift05.jpg', ''),
('편의점', 'CU', 50000, 'cuGift5.jpg', 'CU편의점 쿠폰 5만원'),
('편의점', 'CU', 10000, 'cuGift1.jpg', 'CU편의점 쿠폰 1만원'),
('편의점', 'CU', 5000, 'cuGift05.jpg', 'CU편의점 쿠폰 5천원'),
('상품권', '배달의민족', 10000, 'Baemin1.jpg', '배달의 민족 쿠폰 1만원'),
('상품권', '배달의민족', 100000, 'Baemin10.jpg', '배달의 민족 쿠폰 10만원'),
('상품권', '배달의민족', 50000, 'Baemin5.jpg', '배달의 민족 쿠폰 5만원'),
('상품권', '배달의민족', 30000, 'Baemin3.jpg', '배달의 민족 쿠폰 3만원');

select * from gift_shop;

/* 2. 기프트샵 상품 테이블 생성 (소문자 버전) 🌌 */
create table gift_shop (
  idx  int not null auto_increment primary key, -- 고유 일련번호
  category varchar(20) not null,                -- 상품 종류
  product_name varchar(50) not null,            -- 상품 이름
  price int not null,                           -- 필요 포인트
  product_image varchar(100),                   -- 사진 파일명
  content text                                  -- 상세 설명
);

/* 3. 기프티콘 구매 내역 테이블 생성 🦾 */
create table gift_log (
  idx int not null auto_increment primary key,
  mid varchar(20) not null,                     -- 회원 아이디
  gift_idx int not null,                        -- 상품 번호
  buy_date datetime default now(),              -- 구매 일시
  
  /* 외래키 연결 🌌 */
  foreign key (mid) references member(mid),
  foreign key (gift_idx) references gift_shop(idx)
);

/* 4. 초기 샘플 데이터 입력 (테스트용 ㅋㅋㅋ) 🦾 */
insert into gift_shop (category, product_name, price, product_image, content)
values ('편의점', '바나나우유', 1700, 'banana.jpg', '달콤한 단지 우유 🦾');

/* 5. (필요 시) 번호만 다시 1번으로 초기화하고 싶을 때 쓰는 명령어 🌌 */
-- delete from gift_shop;
-- alter table gift_shop auto_increment = 1;

/* 6. 결과 확인 🦾 */
show tables;
desc gift_shop;
select * from gift_shop;