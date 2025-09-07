use ddl;
/*
 * 회원 테이블
 *  
 * 회원 번호
 * 회원 아이디
 * 회원 비밀번호
 * 회원 나이
 * 
 */
create table tbl_member(
	id bigint primary key,
	member_id varchar(255),
	member_password varchar(255),
	member_age int
);

/*
 * 동물원 테이블
 * 
 * 고유 번호
 * 동물원 이름
 * 동물원 주소
 * 동물원 상세 주소
 * 동물 최대 수용치
 * */
create table tbl_zoo(
	id bigint primary key,
	zoo_name varchar(255) not null,
	zoo_address varchar(255) not null,
	zoo_address_detail varchar(255) not null,
	zoo_max_animal int check (zoo_max_animal > 0)
);

/*
 * 동물 테이블
 * 
 * 고유 번호
 * 동물 이름
 * 동물 종류
 * 동물 나이
 * 동물 키
 * 동물 몸무게
 * 동물원 번호
 * 
 * */


create table tbl_animal(
	id bigint primary key,
	animal_name varchar(255) not null,
	animal_type varchar(255) not null,
	animal_age int default 0,
	animal_height decimal(3, 2) check(animal_height > 0),
	animal_weight decimal(3, 2) check(animal_weight > 0),
	zoo_id bigint,
	constraint fk_animal_zoo foreign key(zoo_id)
	references tbl_zoo(id)
);

/*
 * 회사  
 * 번호 
 * 회사 이름 
 * 회사 주소 
 * 
 */

create table tbl_company(
	id bigint unsigned primary Key,
	company_name varchar(255) not null,
	company_address varchar(255) not null
);


/*
 * 
 * 직원 
 * 번호 
 * 이름 
 * 
 */

create table tbl_employee(
	id bigint unsigned primary Key,
	employee_name varchar(255) not null,
	company_id bigint unsigned,
	constraint fk_employee_company foreign key(company_id)
	references tbl_company(id) 
);

/*
 *    회원         주문         상품
   -------------------------------
   번호P         번호P         번호P
   -------------------------------
   이메일U NN   날짜 D(CT)   이름 NN
   비밀번호 NN   회원번호    F   가격 D(0)
   이름 NN      상품번호   F   재고 D(0)
   주소 NN
   생일   
   
 * */

create table tbl_user(
   id bigint unsigned primary key,
   user_email varchar(255) unique not null,
   user_password varchar(255) not null,
   user_name varchar(255) not null,
   user_address varchar(255) not null,
   user_birth date
);

create table tbl_product(
   id bigint unsigned primary key,
   product_name varchar(255) not null,
   product_price int default 0,
   product_stock int default 0
);

create table tbl_order(
   id bigint unsigned primary key,
   order_date datetime default current_timestamp(),
   user_id bigint unsigned,
   product_id bigint unsigned,
   constraint fk_order_user foreign key(user_id)
   references tbl_user(id),
   constraint fk_order_product foreign key(product_id)
   references tbl_product(id)
);

/*
 * 1. 요구사항 분석
 *       꽃 테이블과 화분 테이블 2개가 필요하고,
 *     꽃을 구매할 때 화분도 같이 구매합니다.
 *     꽃은 이름과 색상, 가격이 있고
 *     화분은 제품번호, 색상, 모양이 있습니다.
 *       화분은 모든 꽃을 담을 수 없고 정해진 꽃을 담아야 합니다.
 */

create table tbl_flower(
   id bigint unsigned primary key,
   flower_name varchar(255),
   flower_color varchar(255),
   flower_price varchar(255)
);

alter table tbl_flower drop constraint id;

create table tbl_pot(
   id bigint unsigned primary key,
   pot_color varchar(255),
   pot_shape varchar(255),
   flower_id bigint unsigned,
   constraint fk_pot_flower foreign key(flower_id)
   references tbl_flower(id)
);

alter table tbl_pot drop constraint fk_pot_flower;
alter table tbl_pot drop flower_id;

create table tbl_flower_pot(
   id bigint unsigned primary key,
   flower_id bigint unsigned,
   pot_id bigint unsigned,
   constraint fk_flower foreign key(flower_id)
   references tbl_flower(id),
   constraint fk_pot foreign key(pot_id)
   references tbl_pot(id)
);

drop table tbl_flower_pot;
drop table tbl_flower;
drop table tbl_pot;

/*꽃은 이름과 색상, 가격이 있고*/
create table tbl_flower(
   flower_name varchar(255),
   flower_color varchar(255),
   flower_price varchar(255),
   constraint pk_flower primary key(flower_name, flower_color)
);

create table tbl_pot(
   id bigint unsigned primary key,
   pot_color varchar(255),
   pot_shape varchar(255)
);

create table tbl_flower_pot(
   id bigint unsigned primary key,
   flower_name varchar(255),
   flower_color varchar(255),
   pot_id bigint unsigned,
   constraint fk_flower foreign key(flower_name, flower_color)
   references tbl_flower(flower_name, flower_color),
   constraint fk_pot foreign key(pot_id)
   references tbl_pot(id)
);

/*
 * 1. 요구사항 분석
 *    안녕하세요, 동물병원을 곧 개원하는 원장입니다.
 *    동물은 보호자랑 항상 같이 옵니다. 가끔 보호소에서 오는 동물도 있습니다.
 *    보호자가 여러 마리의 동물을 데리고 올 수 있습니다.
 *    보호자는 이름, 나이, 전화번호, 주소 정보를 알려줘야 하고
 *    동물은 병명, 이름, 나이, 몸무게 정보가 필요합니다.
 * 
 */
 * 1. 요구사항 분석
 *    안녕하세요, 동물병원을 곧 개원하는 원장입니다.
 *    동물은 보호자랑 항상 같이 옵니다. 가끔 보호소에서 오는 동물도 있습니다.
 *    보호자가 여러 마리의 동물을 데리고 올 수 있습니다.
 *    보호자는 이름, 나이, 전화번호, 주소 정보를 알려줘야 하고
 *    동물은 병명, 이름, 나이, 몸무게 정보가 필요합니다.
 * 
 */
/*create table tbl_owner(
   id bigint unsigned primary key,
   owner_name varchar(255) not null,
   owner_age int default 0,
   owner_phone varchar(255) not null,
   owner_address varchar(255) not null
);

create table tbl_pet(
   id bigint unsigned primary key,
   pet_ill_name varchar(255) not null,
   pet_name varchar(255),
   pet_age int not null,
   pet_weight decimal(3, 2) not null,
   owner_id bigint unsigned,
   constraint fk_pet_owner foreign key(owner_id)
   references tbl_owner(id)
);*/

/*create table tbl_owner(
   id bigint unsigned primary key,
   owner_name varchar(255) not null,
   owner_age int default 0,
   owner_phone varchar(255) not null,
   owner_address varchar(255) not null,
   owner_type enum('owner', 'center') default 'owner'
);

create table tbl_pet(
   id bigint unsigned primary key,
   pet_ill_name varchar(255) not null,
   pet_name varchar(255),
   pet_age int not null,
   pet_weight decimal(3, 2) not null,
   owner_id bigint unsigned,
   constraint fk_pet_owner foreign key(owner_id)
   references tbl_owner(id)
);*/

create table tbl_guardian(
   id bigint unsigned primary key,
   guardian_name varchar(255) not null,
   guardian_phone varchar(255) not null,
   guardian_address varchar(255) not null
);

create table tbl_owner(
   id bigint unsigned primary key,
   owner_age int default 0,
   constraint fk_owner_guardian foreign key(id)
   references tbl_guardian(id)
);

create table tbl_center(
   id bigint unsigned primary key,
   builder_name varchar(255) not null,
   constraint fk_owner_center foreign key(id)
   references tbl_guardian(id)
);

alter table tbl_center add builder_name varchar(255) not null;

create table tbl_pet(
   id bigint unsigned primary key,
   pet_ill_name varchar(255) not null,
   pet_name varchar(255),
   pet_age int not null,
   pet_weight decimal(3, 2) not null,
   guardian_id bigint unsigned not null,
   constraint fk_pet_guardian foreign key(guardian_id)
   references tbl_guardian(id)
);

/*
1. 요구 사항
    커뮤니티 게시판을 만들고 싶어요.
    게시판에는 게시글 제목과 게시글 내용, 작성한 시간, 작성자가 있고,
    게시글에는 댓글이 있어서 댓글 내용들이 나와야 해요.
    작성자는 회원(TBL_MEMBER)정보를 그대로 사용해요.
    댓글에도 작성자가 필요해요.
*/

/*
 * 2.개념 설계 
 * 
 *  게시글 			댓글 				회원 
 * 
 *  제목 				댓글 내용 			아이디 
 * 	내용 				작성자 			비밀번호 
 * 	시간 								나이 
 * 	작성자  
 * 	
 * 
 */

create table tbl_post(
	id bigint unsigned primary key,
	post_title varchar(255) not null,
	post_comment varchar(255) not null,
	post_date datetime default current_timestamp(),
	member_id unsigned bigint,
	constraint fk_post_member foreign key(member_id)
	references tbl_member(id)
);

create table tbl_member(
	id bigint unsigned primary key,
	member_id varchar(255),
	member_password varchar(255),
	member_age int
);

create table tbl_reply(
	id bigint unsigned primary key,
	reply_comment varchar(255) not Null,
	member_id bigint,
	post_id bigint unsigned,
	constraint fk_reply_member foreign key(member_id)
	references tbl_member(id),
	constraint fk_reply_post foreign key(post_id)
	references tbl_post(id)
); 

/*
   1. 요구 사항
       마이페이지에서 회원 프로필을 구현하고 싶습니다.
       회원당 프로필을 여러 개 설정할 수 있다.
       
       *파일 테이블
       *경로
       *이름
       *크기
*/

/*
 *  2. 개념적 설계 
 *  파일 	
 * 
 *  경로 					
 * 	이름 			
 * 	크기 
 * 
 * 
 */

drop table tbl_member

create table tbl_member(
	id bigint unsigned primary key,
	member_id varchar(255),
	member_password varchar(255),
	member_age int
);

create table tbl_file(
	id bigint unsigned primary key,
	file_channel varchar(255) not null,
	file_name varchar(255) not null,
	file_path varchar(255) not null,
	file_size int default 0,
	member_id bigint,
	file_check enum('select','none') default 'none'
	constraint fk_file_member foreign key(member_id)
	references tbl_member(id)
);

/*
1. 요구 사항
    회원들끼리 좋아요를 누를 수 있습니다.
    좋아요를 *받은* 사람과 *준* 사람 둘 다 저장해야 한다.
*/

create table tbl_like(
   id bigint unsigned primary key,
   like_receiver bigint unsigned,
   like_sender bigint unsigned,
   constraint fk_like_receiver_member foreign key(like_receiver)
   references tbl_member(id),
   constraint fk_like_sender_member foreign key(like_sender)
   references tbl_member(id)
);

/*
    1. 요구사항 분석
        안녕하세요 중고차 딜러입니다.
        이번에 자동차와 차주를 관리하고자 방문했습니다.
        자동차는 여러 명의 차주로 히스토리에 남아야 하고,
        차주는 여러 대의 자동차를 소유할 수 있습니다.
        그래서 우리는 항상 등록증(Registration)을 작성합니다.
        자동차는 브랜드, 모델명, 가격, 출시날짜가 필요하고
        차주는 이름, 전화번호, 주소가 필요합니다.
*/
create table tbl_car(
   id bigint unsigned primary key,
   car_brand varchar(255),
   car_model varchar(255),
   car_price bigint,
   car_release_date date
);

create table tbl_car_owner(
   id bigint unsigned primary key,
   car_owner_name varchar(255),   
   car_owner_phone varchar(255),   
   car_owner_address varchar(255)   
);

create table tbl_registration(
   id bigint unsigned primary key,
   car_id bigint unsigned,
   car_owner_id bigint unsigned,
   constraint fk_registration_car foreign key(car_id)
   references tbl_car(id),
   constraint fk_registration_car_owner foreign key(car_owner_id)
   references tbl_car_owner(id)
);


/*
1. 요구사항
    대카테고리, 소카테고리가 필요해요.
*/
create table tbl_category_A(
   id bigint unsigned primary key,
   category_A_name varchar(255) not null
);

create table tbl_category_B(
   id bigint unsigned primary key,
   category_B_name varchar(255) not null,
   category_A_id bigint unsigned,
   constraint fk_category_B_category_A foreign key(category_A_id)
   references tbl_category_A(id)
);


/*
1. 요구사항
   회의실 예약 서비스를 제작하고 싶습니다.
   회원별로 등급이 존재하고 사무실마다 회의실이 여러 개 있습니다.
   회의실 이용 가능 시간은 파트 타임으로서 여러 시간대가 존재합니다.
   
*/
create table tbl_office(
   id bigint unsigned primary key,
   office_name varchar(255) not null,
   office_location varchar(255) not null
);

create table tbl_conference_room(
   id bigint unsigned primary key,
   office_id bigint unsigned,
   constraint fk_conference_room_office foreign key(office_id)
   references tbl_office(id)
);

create table tbl_part_time(
   id bigint unsigned primary key,
   start_time time not null,
   end_time time not null,
   conference_room_id bigint unsigned,
   constraint fk_part_time_conference_room foreign key(conference_room_id)
   references tbl_conference_room(id)
);

create table tbl_client(
   id bigint unsigned primary key,
   client_name varchar(255),
   client_level int check(client_level between 1 and 3) default 1
);

create table tbl_reservation(
   id bigint unsigned primary key,
   part_time_id bigint unsigned,
   client_id bigint unsigned,
   constraint fk_reservation_part_time foreign key(part_time_id)
   references tbl_part_time(id),
   constraint fk_reservation_client foreign key(client_id)
   references tbl_client(id)
);

/*
1. 요구사항
   유치원을 하려고 하는데, 아이들이 체험학습 프로그램을 신청해야 합니다.
   아이들 정보는 이름, 나이, 성별이 필요하고 학부모는 이름, 나이, 주소, 전화번호, 성별이 필요해요
   체험학습은 체험학습 제목, 체험학습 내용, 이벤트 이미지 여러 장이 필요합니다.
   아이들은 여러 번 체험학습에 등록할 수 있어요.
*/

create table tbl_kindergarten(
   id bigint unsigned primary key,
   member_id bigint unsigned,
   constraint fk_kindergarten_member foreign key(member_id)
   references tbl_member(id)
);

create table tbl_parent(
   id bigint unsigned primary key,
   parent_name varchar(255) not null,
   parent_age int default 0,
   parent_address varchar(255) not null,
   parent_phone varchar(255) not null,
   parent_gender varchar(255) not null
);

create table tbl_child(
   id bigint unsigned primary key,
   child_name varchar(255) not null,
   child_age int default 0,
   child_gender varchar(255) not null,
   parent_id bigint unsigned,
   constraint fk_child_parent foreign key(parent_id)
   references tbl_parent(id)
);

create table tbl_field_trip(
   id bigint unsigned primary key,
   field_trip_title varchar(255) not null,
   field_trip_content varchar(255) not null,
   field_trip_event varchar(255) not null
);

create table tbl_file(
   id bigint unsigned primary key,
   file_path varchar(255) not null
);

create table tbl_apply(
   id bigint unsigned primary key,
   child_id bigint unsigned,
   field_trip_id bigint unsigned,
   constraint fk_apply_child foreign key(child_id)
   references tbl_child(id),
   constraint fk_apply_field_trip foreign key(field_trip_id)
   references tbl_field_trip(id)
);

create table tbl_field_trip_file (
    id bigint unsigned primary key,
    field_trip_id bigint unsigned,
    file_id bigint unsigned,
  	constraint fk_trip_file_trip foreign key(field_trip_id)
   	references tbl_field_trip(id),
  	constraint fk_trip_file_file foreign key(file_id)
   	references tbl_file(id)
);

create table tbl_member(
   id bigint unsigned primary key
);



/*
1. 요구사항
   안녕하세요, 광고 회사를 운영하려고 준비중인 사업가입니다.
   광고주는 기업이고 기업 정보는 이름, 주소, 대표번호, 기업종류(스타트업, 중소기업, 중견기업, 대기업)입니다.
   광고는 제목, 내용이 있고 기업은 여러 광고를 신청할 수 있습니다.
   기업이 광고를 선택할 때에는 카테고리로 선택하며, 대카테고리, 중카테고리, 소카테고리가 있습니다.
*/

/* 개념적 설계 
 * 
 * 기업 				광고 					대카 					중카 					소카 
 * 					 
 * 이름 				제목 					이름 					이름					이름 					
 * 주소 				내용 										대카아이디 			중카 아이디 
 * 대표번호 
 * 기업 종류 
 * 
 */

create table tbl_company(
	id bigint unsigned primary key,
	company_name varchar(255) not null,
	company_address varchar(255) not null,
	company_number varchar(255) not null,
	company_type enum('스타트업', '중소기업', '중견기업', '대기업') not null
);

create table tbl_advertisement(
	id bigint unsigned primary key,
	advertisement_title varchar(255) not null,
	advertisement_content varchar(255) not null,
	company_id bigint unsigned,
	small_categorie_id bigint unsigned,
	constraint fk_advertisement_company foreign key(company_id)
	references tbl_company(id),
	constraint fk_advertisement_small foreign key(small_categorie_id)
	references tbl_small_categorie(id)
);

create table tbl_big_categorie(
	id bigint unsigned primary key,
	big_categorie_name varchar(255) not null
);

create table tbl_middle_categorie(
	id bigint unsigned primary key,
	middle_categorie_name varchar(255) not null,
	big_categorie_id bigint unsigned,
	constraint fk_middle_big foreign key(big_categorie_id)
	references tbl_big_categorie(id)
);
create table tbl_small_categorie(
	id bigint unsigned primary key,
	small_categorie_name varchar(255) not null,
	middle_categorie_id bigint unsigned,
	constraint fk_small_middle foreign key(middle_categorie_id)
	references tbl_middle_categorie(id)
);


/*
1. 요구사항
   음료수 판매 업체입니다. 음료수마다 당첨번호가 있습니다. 
   음료수의 당첨번호는 1개이고 당첨자의 정보를 알아야 상품을 배송할 수 있습니다.
   당첨 번호마다 당첨 상품이 있고, 당첨 상품이 배송 중인지 배송 완료인지 구분해야 합니다.
*/

/*개념적 설계 
 * 
 * 음료수 		당첨자 		당첨번호 		당첨상품 
 * 
 * 이름 			이름 			당첨번호 		이름 
 * 				전화번호 					배송중 배송 완료 구분 
 * 				주소 
 * 
 * 
 */

create table tbl_drink(
	id bigint unsigned primary key,
	drink_name varchar(255) not null
);

create table tbl_winner(
	id bigint unsigned primary key,
	winner_name varchar(255) not null,
	winner_phone varchar(255) not null,
	winner_address varchar(255) not null
);

create table tbl_lucky_number(
	id bigint unsigned primary key,
	lucky_number varchar(255) not null,
	drink_id bigint unsigned,
	winner_id bigint unsigned,
	prize_id bigint unsigned,
	constraint fk_number_drink foreign key(drink_id)
	references tbl_drink(id),
	constraint fk_number_winner foreign key(winner_id)
	references tbl_winner(id),
	constraint fk_number_prize foreign key(prize_id)
	references tbl_prize(id)
);

create table tbl_prize(
	id bigint unsigned primary key,
	prize_name varchar(255) not null,
	prize_delivery enum('배송중','배송완료') not null default '배송중'
);





/*
1. 요구사항
   이커머스 창업 준비중입니다. 기업과 사용자 간 거래를 위해 기업의 정보와 사용자 정보가 필요합니다.
   기업의 정보는 기업 이름, 주소, 대표번호가 있고
   사용자 정보는 이름, 주소, 전화번호가 있습니다. 결제 시 사용자 정보와 기업의 정보, 결제한 카드의 정보 모두 필요하며,
   상품의 정보도 필요합니다. 상품의 정보는 이름, 가격, 재고입니다.
   사용자는 등록한 카드의 정보를 저장할 수 있으며, 카드의 정보는 카드번호, 카드사, 회원 정보가 필요합니다.
*/

/*
 * 개념적 설계 
 * 
 * 기업 			사용자 			결제  			카드 				상품  
 *
 * 이름 			이름 				사용자 정보F		카드 번호 			이름 
 * 주소 			주소 				기업 정보 	F		카드사 			가격 
 * 대표번호 		전화번호 			카드 정보	F		회원 정보 F		재고 
 *  							상품의 정보 F
 */								


create table tbl_company(
	id bigint unsigned primary key,
	company_name varchar(255) not null,
	company_address varchar(255) not null,
	company_number varchar(255) not null
);

create table tbl_user(
	id bigint unsigned primary key,
	user_name varchar(255) not null,
	user_adress varchar(255) not null,
	user_phone varchar(255) not null
);

create table tbl_payment(
	id bigint unsigned primary key,
	user_id bigint unsigned,
	company_id bigint unsigned,
	card_id bigint unsigned,
	product_id bigint unsigned,
	constraint fk_payment_user foreign key(user_id)
	references tbl_user(id),
	constraint fk_payment_company foreign key(company_id)
	references tbl_company(id),
	constraint fk_payment_card foreign key(card_id)
	references tbl_card(id),
	constraint fk_payment_product foreign key(product_id)
	references tbl_product(id)
);

create table tbl_card(
	id bigint unsigned primary key,
	card_number varchar(255) not null,
	card_company varchar(255) not null,
	user_id bigint unsigned,
	constraint fk_card_user foreign key(user_id)
	references tbl_user(id)
);

create table tbl_product(
	id bigint unsigned primary key,
	product_name varchar(255) not null,
	product_price int default 0,
	product_stock int default 0 
);


/*
1. 요구사항
   온라인 음식 배달 서비스를 만들려고 합니다.
   사용자와 음식점(상점)의 정보가 필요합니다.
   
   사용자 정보는 이름, 휴대폰 번호, 주소가 있어야 하며,
   회원은 여러 개의 배달 주소를 등록할 수 있습니다.
   
   음식점은 이름, 주소, 전화번호, 음식점 종류(한식, 중식, 일식, 기타)를 가지고 있습니다.

   음식점은 여러 개의 메뉴를 가지고 있으며, 메뉴는 이름, 가격, 재고 정보를 가집니다.

   사용자가 음식을 주문할 경우 주문에는 사용자, 음식점, 주문 날짜가 포함되며,
   하나의 주문에는 여러 개의 메뉴가 포함될 수 있습니다.

   각 메뉴 항목마다 주문 수량이 있어야 합니다.
   위 요구사항에 따라 테이블을 정의하는 SQL DDL을 작성하시오.
*/

/*
 * 개념적 설계 
 * 
 * 사용자 			음식점 			주문  				메뉴 		
 * 
 * 이름 				이름 				사용자 				이름 
 * 전화번호 			주소 				음식점 				가격 
 * 주소 				전화번호 			주문 날짜 				재고 
 * 					음식점 종류
 * 
 * 
 */

create table tbl_user(
	id bigint unsigned primary key,
	user_name varchar(255) not null,
	user_phone varchar(255) not null,
	user_address varchar(255) not null
);

create table tbl_restaurant(
	id bigint unsigned primary key,
	restaurant_name varchar(255) not null,
	restaurant_address varchar(255) not null,
	restaurant_phone varchar(255) not null,
	restaurant_type enum('한식','중식','일식') not null
);

create table tbl_order(
	id bigint unsigned primary key,
	order_date datetime default current_timestamp,
	user_id bigint unsigned,
	restaurant_id bigint unsigned,
	constraint fk_order_user foreign key(user_id)
	references tbl_user(id),
	constraint fk_order_restaurant foreign key(restaurant_id)
	references tbl_restaurant(id)
);


create table tbl_menu(
	id bigint unsigned primary key,
	menu_name varchar(255) not null,
	menu_price int default 0,
	menu_stock int default 0,
	restaurant_id bigint unsigned,
	constraint fk_menu_restaurant foreign key(restaurant_id)
	references tbl_restaurant(id)
);


/*
1. 요구사항
   온라인 쇼핑몰을 구축하려고 합니다.

   고객(Customer)은 이름, 이메일, 주소, 전화번호 정보를 가지고 있으며,
   이메일은 중복되면 안 됩니다.

   상품(Product)은 이름, 가격, 재고를 가지고 있습니다.

   고객은 장바구니(Cart)에 여러 상품을 담을 수 있고,
   각 상품마다 수량이 달라질 수 있습니다.
   고객은 주문(Order)을 할 수 있으며,
   한 주문에는 여러 개의 상품이 포함될 수 있습니다.

   주문은 주문일자와 배송상태(결제완료, 배송중, 배송완료)를 포함해야 하며,
   각 주문에 담긴 상품들은 수량과 함께 기록되어야 합니다.

   위 요구사항에 맞춰 테이블을 정의하는 SQL DDL을 작성하시오.
*/

/*
 * 개념적 설계 
 * 
 * 고객 					상품 				장바구니 				주문 			 	주문 상세 			장바구니에 담긴 상품  
 *  
 * 이름 					이름 				고객 정보 				주문일자 			주문 정보 				장바구니 정보 
 * 이메일(중복X) 			가격 									배송상태 			상품 정보 				상품 정보 
 * 주소 					재고 									고객 정보 
 * 전화번호 
 * 
 * 
 */

create table tbl_customer(
	id bigint unsigned primary key,
	customer_name varchar(255) not null,
	customer_email varchar(255) not null unique,
	customer_address varchar(255) not null,
	customer_phone varchar(255) not null
);

create table tbl_product(
	id bigint unsigned primary key,
	product_name varchar(255) not null,
	product_price int default 0,
	product_stock int default 0
);

create table tbl_cart(
	id bigint unsigned primary key,
	customer_id bigint unsigned,
	constraint fk_cart_customer foreign key(customer_id)
	references tbl_customer(id)
);

create table tbl_order(
	id bigint unsigned primary key,
	order_date datetime default current_timestamp,
	order_delivery enum('결제완료', '배송중', '배송완료'),
	customer_id bigint unsigned,
	constraint fk_order_customer foreign key(customer_id)
	references tbl_customer(id)
);

create table tbl_order_item(
	id bigint unsigned primary key,
	order_id bigint unsigned,
	product_id bigint  unsigned,
	constraint fk_order_item_order foreign key(order_id)
	references tbl_order(id),
	constraint fk_order_item_product foreign key(product_id)
	references tbl_product(id)
);

create table tbl_cart_item(
	id bigint unsigned primary key,
	cart_id bigint unsigned,
	product_id bigint unsigned,
	constraint fk_cart_item_cart foreign key(cart_id)
	references tbl_cart(id),
	constraint fk_cart_item_product foreign key(product_id)
	references tbl_product(id)
);

/*
1. 요구사항
   축구 리그 관리 시스템을 구축하려 합니다.

   - 각 팀은 팀 이름과 연고지를 가지고 있으며,
     한 팀은 여러 명의 선수를 보유할 수 있습니다.

   - 선수는 이름, 등번호, 포지션 정보를 가지고 있으며,
     한 팀에 소속되어 있어야 하고, 포지션은 'GK', 'DF', 'MF', 'FW' 중 하나입니다.

   - 경기(Match)는 두 팀이 특정 날짜에 치른 기록입니다.
     각 경기는 홈팀, 원정팀, 경기일자를 포함합니다.

   - 경기 기록에서는 각 선수가 어떤 경기에 출전했고,
     몇 분 출전했는지, 골을 몇 개 넣었는지를 저장해야 합니다.

   위 요구사항에 맞춰 테이블을 정의하는 SQL DDL을 작성하시오.
*/
/*
 *	개념적 설계 
 * 
 *  팀 				선수 					경기 					경기기록 		
 * 
 * 	이름 				이름 					홈팀 					
 * 	연고지		 	등번호  				원정팀 				몇 분 출전 
 * 					포지션 				경기일자 				골 몇개 
 * 					팀 정보F 									선수 정보F
 * 															경기 정보F
 * 
 */


create table tbl_team(
	id bigint unsigned primary key,
	team_name varchar(255) not null,
	team_city varchar(255) not null
);

create table tbl_player(
	id bigint unsigned primary key,
	player_name varchar(255) not null,
	player_back_number int not null,
	player_position varchar(255) not null,
	team_id bigint unsigned,
	constraint fk_player_team foreign key(team_id)
	references tbl_team(id)
);

create table tbl_match(
	id bigint unsigned primary key,
	home_team_id bigint unsigned not null,
	away_team_id bigint unsigned not null,
	match_date datetime default current_timestamp,
	constraint fk_match_home_team foreign key(home_team_id)
	references tbl_team(id),
	constraint fk_match_away_team foreign key(away_team_id)
	references tbl_team(id),
	constraint different_team check (home_team_id <> away_team_id)
);

create table tbl_record(
	id bigint unsigned primary key,
	record_play_time int not null check(record_play_time >= 0),
	record_goal int default 0 check (record_goal >= 0),
	player_id bigint unsigned,
	match_id bigint unsigned,
	constraint fk_record_player foreign key(player_id)
	references tbl_player(id),
	constraint fk_record_match foreign key(match_id)
	references tbl_match(id)
);

/*
1. 요구사항

   도서관 대여 시스템을 구축하려 합니다.

   - 회원(Member)은 이름, 이메일, 전화번호 정보를 가집니다.
     이메일은 중복되면 안 됩니다.

   - 도서(Book)는 제목, 저자, 출판일, 장르를 가지고 있으며,
     장르는 '소설', '자기계발', 'IT', '역사', '기타' 중 하나입니다.

   - 회원은 도서를 여러 번 대여할 수 있으며,
     한 번에 여러 권을 빌릴 수도 있습니다.

   - 대여(Rental) 정보는 대여일, 반납일(nullable), 회원, 도서 정보를 포함해야 합니다.

   위 요구사항에 맞춰 SQL DDL 문을 작성하시오.
*/
/*
 * 개념적 설계 
 * 
 * 회원(member)				도서 (book)					대여 (rental)	
 * ------------------------------------------------------------------------------
 * 이름 						제목 							대여일 D
 * 이메일(중복X) U NN			저자 							반납일 D 
 * 전화번호 					출판일 D 						회원정보 F 
 * 							장르 							도서정보 F
 * 
 * 
 */

create table tbl_member(
	id bigint unsigned primary key,
	member_name varchar(255) not null,
	member_email varchar(255) not null unique,
	member_phone varchar(255) not null
);

create table tbl_book(
	id bigint unsigned primary key,
	book_title varchar(255) not null,
	book_author varchar(255) not null,
	book_date datetime default current_timestamp,
	book_genre enum('소설', '자기계발', 'IT', '역사', '기타') not null
);

create table tbl_rental(
	id bigint unsigned primary key,
	rental_date datetime not null default current_timestamp,
	return_date date,
	member_id bigint unsigned,
	book_id bigint unsigned,
	constraint fk_rental_member foreign key(member_id)
	references tbl_member(id),
	constraint fk_rental_book foreign key(book_id)
	references tbl_book(id)
);

/*
1. 요구사항

   영화관 예매 시스템을 만들고 있습니다.

   - 관객은 이름, 전화번호를 가지고 있습니다.
   - 영화는 제목, 장르, 상영 시간을 가지고 있습니다.
   - 하나의 영화는 여러 회차로 상영될 수 있습니다.
   - 상영관은 이름과 좌석 수를 가지고 있습니다.
   - 각 상영 회차는 상영 영화, 상영관, 상영 일시를 포함합니다.
   - 관객은 특정 상영 회차에 좌석을 예매할 수 있으며,
     한 회차에 한 좌석만 예매할 수 있습니다.

   위 요구사항을 만족하는 테이블을 설계하시오.
*/
/*
 * 개념적 설계 
 * 관객 			영화 			상영관 		상영회차 		예약테이블 
 * 
 * 이름 			제목 			이름 			상영 영화F  	관객정보 F
 * 전화번호 		장르 			좌석 			상영관 F		상영 회차 정보 F
 * 				상영시간 					상영 일시 
 * 				 
 * 
 */

create table tbl_audience(
	id bigint unsigned primary key,
	audience_name varchar(255) not null,
	audience_phone varchar(255) not null
);

create table tbl_movie(
	id bigint unsigned primary key,
	movie_title varchar(255) not null,
	movie_genre varchar(255) not null,
	movie_duraion int not null
);

create table tbl_theater(
	id bigint unsigned primary key,
	theater_name varchar(255) not null,
	theater_seat varchar(255) not null
);

create table tbl_screening(
	id bigint unsigned primary key,
	screening_date datetime default current_timestamp,
	movie_id bigint unsigned,
	theater_id bigint unsigned,
	constraint fk_screening_movie foreign key(movie_id)
	references tbl_movie(id),
	constraint fk_screening_theater foreign key(theater_id)
	references tbl_theater(id)
);

create table tbl_reservation(
	id bigint unsigned primary key,
	audience_id bigint unsigned,
	screening_id bigint unsigned,
	constraint fk_reservation_audience foreign key (audience_id)
	references tbl_audience(id),
	constraint fk_reservation_screening foreign key (screening_id)
	references tbl_screening(id)
);


/*
1. 요구사항

   호텔 예약 시스템을 설계하려고 합니다.

   - 고객은 이름, 이메일, 전화번호를 가지고 있습니다.
   - 호텔은 이름, 주소, 전화번호를 가지고 있습니다.
   - 호텔에는 여러 개의 객실이 있습니다.
   - 객실은 객실 번호, 타입(싱글, 더블, 스위트), 가격 정보를 가지고 있습니다.
   - 고객은 여러 번 객실을 예약할 수 있습니다.
   - 예약은 어떤 고객이 어떤 객실을 언제부터 언제까지 예약했는지 기록해야 합니다.

   위 요구사항에 맞게 테이블을 설계하시오.
*/
/*
 * 개념적 설계 
 * 
 * 고객 		호텔 			객실 			예약 
 * 									
 * 이름 		이름 			객실 번호		고객 정보 F
 * 이메일 	주소 			타입 			객실 정보 F
 * 전화번호	전화번호 		가격 
 * 						호텔 정보F 
 * 
 * 
 */


create table tbl_customer(
	id bigint unsigned primary key,
	customer_name varchar(255) not null,
	customer_email varchar(255) not null unique,
	customer_phone varchar(255) not null
);

create table tbl_hotel(
	id bigint unsigned primary key,
	hotel_name varchar(255) not null,
	hotel_address varchar(255) not null,
	hotel_phone varchar(255) not null
);

create table tbl_room(
	id bigint unsigned primary key,
	room_number int not null,
	room_type enum('싱글', '더블', '스위트') not null,
	room_price int default 0,
	hotel_id bigint unsigned,
	constraint fk_room_hotel foreign key(hotel_id)
	references tbl_hotel(id)
);

create table tbl_reservation(
	id bigint unsigned primary key,
	customer_id bigint unsigned,
	room_id bigint unsigned,
	constraint fk_reservation_customer foreign key(customer_id)
	references tbl_customer(id),
	constraint fk_reservation_room foreign key(room_id)
	references tbl_room(id)
);

/*
1. 요구사항

   병원 진료 예약 시스템을 설계하려고 합니다.

   - 환자는 이름, 주민등록번호, 전화번호를 가지고 있습니다.
   - 의사는 이름, 전문과목, 전화번호를 가지고 있습니다.
   - 병원에는 여러 명의 의사가 있고, 환자는 여러 번 진료 예약을 할 수 있습니다.
   - 진료 예약은 어떤 환자가 어떤 의사와 언제 예약했는지 기록되어야 합니다.
   - 진료 예약은 상태(예약 완료, 취소, 완료)를 저장해야 하며, 상태는 ENUM 타입으로 처리합니다.

   위 요구사항에 맞게 테이블을 설계하시오.
*/
/*
 * 개념적 설계 
 * 
 * 환자 			의사 			 병원 			예약 		
 * 
 * 이름 			이름 			 이름 			환자정보 
 * 주민등록번호 	전문과목 						의사정보 
 * 전화번호 		전화번호 						상태(예약 완료, 취소, 완료)
 * 				병원ID F 
 */

create table tbl_patient(
	id bigint unsigned primary key,
	patient_name varchar(255) not null,
	patient_id varchar(255) not null,
	patient_phone varchar(255) not null
);

create table tbl_doctor(
	id bigint unsigned primary key,
	doctor_name varchar(255) not null,
	doctor_specialty varchar(255) not null,
	doctor_phone varchar(255) not null,
	hospital_id bigint unsigned,
	constraint fk_doctor_hospital foreign key (hospital_id)
	references tbl_hospital(id)
);

create table tbl_hospital(
	id bigint unsigned primary key,
	hospital_name varchar(255) not null
);

create table tbl_reservation(
	id bigint unsigned primary key,
	reservation_status enum('예약 완료', '취소', '완료') not null,
	patient_id bigint unsigned,
	doctor_id bigint unsigned,
	constraint fk_reservation_patient foreign key (patient_id)
	references tbl_patient(id),
	constraint fk_reservation_doctor foreign key (doctor_id)
	references tbl_doctor(id)
);


/*
1. 요구사항

   대학 수강신청 시스템을 설계하려고 합니다.

   - 학생은 학번, 이름, 이메일, 학년 정보를 가지고 있습니다.
   - 강의는 강의 코드, 강의명, 담당 교수, 학점 정보를 가지고 있습니다.
   - 학생은 여러 강의를 수강할 수 있고, 한 강의에는 여러 학생이 수강할 수 있습니다.
   - 수강 신청은 학생과 강의의 관계를 기록해야 합니다.
   - 수강 신청 날짜와 수강 상태(수강중, 수강취소)를 저장해야 합니다.

   위 요구사항에 맞게 테이블을 설계하시오.
*/
/*
 * 개념적 설계 
 * 
 * 학생 						강의 						수강신청 
 * --------------------------------------------------------------------------------
 * 학번						강의 코드 					학생 정보 F
 * 이름 						강의명 					강의 정보 F
 * 이메일 					담당 교수 					신청 날짜 
 * 학년 정보 					학점 정보 					수강 상태 
 * 
 * 
 */

create table tbl_student(
	id bigint unsigned primary key,
	student_id varchar(255) not null,
	student_email varchar(255) not null unique,
	student_grade int check (student_grade between 1 and 4)
);

create table tbl_class(
	id bigint unsigned primary key,
	class_code varchar(255) not null,
	class_name varchar(255) not null,
	class_professor varchar(255) not null,
	class_credit int check (class_credit > 0)
);

create table tbl_registration(
	id bigint unsigned primary key,
	registration_date datetime default current_timestamp,
	registration_status enum('수강중','수강완료'),
	student_id bigint unsigned,
	class_id bigint unsigned,
	constraint fk_registration_student foreign key (student_id)
	references tbl_student(id),
	constraint fk_registration_class foreign key (class_id)
	references tbl_class(id)
);

/*
1. 요구사항

   항공권 예매 시스템을 설계하려고 합니다.

   - 승객은 이름, 여권번호, 연락처 정보를 가지고 있습니다.
   - 항공편은 항공편 번호, 출발지, 도착지, 출발 시각, 도착 시각 정보를 가집니다.
   - 각 항공편에는 여러 좌석이 있으며, 좌석은 좌석 번호와 클래스(이코노미, 비즈니스)로 구성됩니다.
   - 승객은 항공편의 특정 좌석을 예매할 수 있습니다.
   - 예매는 예매 번호, 승객, 항공편, 좌석, 예매 일자, 예매 상태(예매 완료, 취소)를 기록해야 합니다.

   위 요구사항에 맞게 테이블을 설계하시오.
*/
/*
 * 개념적 설계 
 * 
 * 승객 			항공편 			예매 				좌석 		
 * ---------------------------------------------------------------------
 * 이름 			항공편 번호		승객정보 F	 		좌석 번호 				
 * 여권번호 		출발지 			좌석 정보 F		클래스 
 * 연락처 		도착지 			예매 번호 			항공편 정보 F
 * 				출발시각			예매일자 
 * 				도착시각 			예매 상태 
 * 
 * 
 *  
 */			

create table tbl_passenger(
	id bigint unsigned primary key,
	passenger_name varchar(255) not null,
	passenger_passport_number varchar(255) not null,
	passenger_phone varchar(255) not null
);

create table tbl_flight(
	id bigint unsigned primary key,
	flight_number varchar(255) not null,
	flight_departure varchar(255) not null,
	flight_arrival varchar(255) not null,
	flight_departure_time datetime not null,
	flight_arrival_time datetime not null
);

create table tbl_reservation(
	id bigint unsigned primary key,
	reservation_number varchar(255) not null,
	reservation_date datetime default current_timestamp,
	reservation_status enum('예매완료','예매취소') not null,
	passenger_id bigint unsigned,
	seat_id bigint unsigned,
	constraint fk_reservation_passenger foreign key(passenger_id)
	references tbl_passenger(id),
	constraint fk_reservation_seat foreign key(seat_id)
	references tbl_seat(id)
);

create table tbl_seat(
	id bigint unsigned primary key,
	seat_number varchar(255) not null,
	seat_class enum('이코노미','비즈니스') not null,
	flight_id bigint unsigned,
	constraint fk_seat_flight foreign key(flight_id)
	references tbl_flight(id)
);


/*
1. 요구사항

   음악 스트리밍 서비스를 위한 데이터베이스를 설계하려고 합니다.

   - 사용자는 이름, 이메일, 생년월일을 가지고 있습니다.
   - 아티스트는 이름과 국적을 가지고 있습니다.
   - 곡은 제목, 재생 시간(초), 발매일, 소속 아티스트 정보를 가지고 있습니다.
   - 사용자는 여러 곡을 재생할 수 있고, 같은 곡을 여러 번 들을 수도 있습니다.
   - 재생 기록에는 어떤 사용자가 어떤 곡을 언제 재생했는지를 저장해야 합니다.

   위 요구사항에 맞게 테이블을 설계하시오.
*/
/*
 * 개념적 설계 
 * 
 * 사용자 			아티스트 			곡 					재생기록 	
 * ----------------------------------------------------------------------------------------
 * 이름 				이름				제목  			    사용자정보F
 * 이메일 			국적 				재생시간 				곡 정보 F
 * 생년월일 							발매일 
 * 									아티스트 정보 F
 * 
 * 
 */

create table tbl_user(
	id bigint unsigned primary key,
	user_name varchar(255) not null,
	user_email varchar(255) not null unique,
	user_birth date
);

create table tbl_artist(
	id bigint unsigned primary key,
	artist_name varchar(255) not null,
	artist_nationality varchar(255) not null
);

create table tbl_song(
	id bigint unsigned primary key,
	song_title varchar(255) not null,
	song_duration_sec int not null,
	song_release_date date,
	artist_id bigint unsigned,
	constraint fk_song_artist foreign key(artist_id)
	references tbl_artist(id)
);

create table tbl_playhistory(
	id bigint unsigned primary key,
	user_id bigint unsigned,
	song_id bigint unsigned,
	constraint fk_playhistory_user foreign key (user_id)
	references tbl_user(id),
	constraint fk_playhistory_song foreign key (song_id)
	references tbl_song(id)
);

























