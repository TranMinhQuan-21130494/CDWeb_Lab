INSERT INTO city (id, name)
VALUES (1, 'TP Hồ Chí Minh');
INSERT INTO city (id, name)
VALUES (2, 'Hà Nội');
INSERT INTO city (id, name)
VALUES (3, 'Đà Nẵng');
INSERT INTO city (id, name)
VALUES (4, 'Huế');

INSERT INTO district (id, name, city_id)
VALUES (1, 'Quận 1', 1);
INSERT INTO district (id, name, city_id)
VALUES (2, 'Quận 2', 1);
INSERT INTO district (id, name, city_id)
VALUES (3, 'Quận Thủ Đức', 1);
INSERT INTO district (id, name, city_id)
VALUES (4, 'Quận Ba Đình', 2);
INSERT INTO district (id, name, city_id)
VALUES (5, 'Quận Hoàn Kiếm', 2);
INSERT INTO district (id, name, city_id)
VALUES (6, 'Quận Hai Bà Trưng', 2);
INSERT INTO district (id, name, city_id)
VALUES (7, 'Quận Hải Châu', 3);
INSERT INTO district (id, name, city_id)
VALUES (8, 'Quận Thanh Khê', 3);
INSERT INTO district (id, name, city_id)
VALUES (9, 'Quận Sơn Trà', 3);
INSERT INTO district (id, name, city_id)
VALUES (10, 'Quận Hương Thủy', 4);
INSERT INTO district (id, name, city_id)
VALUES (11, 'Quận Hương Trà', 4);
INSERT INTO district (id, name, city_id)
VALUES (12, 'Quận Phú Vang', 4);

INSERT INTO ward (id, name, district_id)
VALUES (1, 'Phường Bến Nghé', 1);
INSERT INTO ward (id, name, district_id)
VALUES (2, 'Phường Bến Thành', 1);
INSERT INTO ward (id, name, district_id)
VALUES (3, 'Phường Nguyễn Thái Bình', 1);
INSERT INTO ward (id, name, district_id)
VALUES (4, 'Phường Thảo Điền', 2);
INSERT INTO ward (id, name, district_id)
VALUES (5, 'Phường An Phú', 2);
INSERT INTO ward (id, name, district_id)
VALUES (6, 'Phường Bình An', 2);
INSERT INTO ward (id, name, district_id)
VALUES (7, 'Phường Linh Trung', 3);
INSERT INTO ward (id, name, district_id)
VALUES (8, 'Phường Tam Bình', 3);
INSERT INTO ward (id, name, district_id)
VALUES (9, 'Phường Hiệp Bình Chánh', 3);
INSERT INTO ward (id, name, district_id)
VALUES (10, 'Phường Phúc Xá', 4);
INSERT INTO ward (id, name, district_id)
VALUES (11, 'Phường Trúc Bạch', 4);
INSERT INTO ward (id, name, district_id)
VALUES (12, 'Phường Vĩnh Phúc', 4);
INSERT INTO ward (id, name, district_id)
VALUES (13, 'Phường Hàng Bạc', 5);
INSERT INTO ward (id, name, district_id)
VALUES (14, 'Phường Hàng Gai', 5);
INSERT INTO ward (id, name, district_id)
VALUES (15, 'Phường Hàng Đào', 5);
INSERT INTO ward (id, name, district_id)
VALUES (16, 'Phường Trần Hưng Đạo', 6);
INSERT INTO ward (id, name, district_id)
VALUES (17, 'Phường Lê Đại Hành', 6);
INSERT INTO ward (id, name, district_id)
VALUES (18, 'Phường Đồng Nhân', 6);
INSERT INTO ward (id, name, district_id)
VALUES (19, 'Phường Phước Ninh', 7);
INSERT INTO ward (id, name, district_id)
VALUES (20, 'Phường Thạch Thang', 7);
INSERT INTO ward (id, name, district_id)
VALUES (21, 'Phường Hải Châu I', 7);
INSERT INTO ward (id, name, district_id)
VALUES (22, 'Phường Thanh Khê Đông', 8);
INSERT INTO ward (id, name, district_id)
VALUES (23, 'Phường Thanh Khê Tây', 8);
INSERT INTO ward (id, name, district_id)
VALUES (24, 'Phường Xuân Hà', 8);
INSERT INTO ward (id, name, district_id)
VALUES (25, 'Phường Phước Mỹ', 9);
INSERT INTO ward (id, name, district_id)
VALUES (26, 'Phường An Hải Bắc', 9);
INSERT INTO ward (id, name, district_id)
VALUES (27, 'Phường An Hải Tây', 9);
INSERT INTO ward (id, name, district_id)
VALUES (28, 'Phường Hương Sơn', 10);
INSERT INTO ward (id, name, district_id)
VALUES (29, 'Phường Hương Vân', 10);
INSERT INTO ward (id, name, district_id)
VALUES (30, 'Phường Hương An', 10);
INSERT INTO ward (id, name, district_id)
VALUES (31, 'Phường Tứ Hạ', 11);
INSERT INTO ward (id, name, district_id)
VALUES (32, 'Phường Hương Toàn', 11);
INSERT INTO ward (id, name, district_id)
VALUES (33, 'Phường Hương Hồ', 11);
INSERT INTO ward (id, name, district_id)
VALUES (34, 'Phường Phú Hậu', 12);
INSERT INTO ward (id, name, district_id)
VALUES (35, 'Phường Phú Hòa', 12);
INSERT INTO ward (id, name, district_id)
VALUES (36, 'Phường Phú Thượng', 12);

INSERT INTO member (email, password, full_name, birthday, gender, education, address, city_id, district_id, ward_id,
                    phone)
VALUES ('nguyenvana@gmail.com', '12345678', 'Nguyễn Văn A', '21/01/2000', 'male', 'DH', '99/9 đường ABC', 1, 1, 1,
        '0123456789');
INSERT INTO member (email, password, full_name, birthday, gender, education, address, city_id, district_id, ward_id,
                    phone)
VALUES ('tranthib@hcmuaf.edu.vn', '12345678', 'Trần Thị B', '05/10/2001', 'female', 'THS', '125 đường DEF', 1, 1, 1,
        '0909876543');
INSERT INTO member (email, password, full_name, birthday, gender, education, address, city_id, district_id, ward_id,
                    phone)
VALUES ('phamtuanc@yahoo.com', '12345678', 'Phạm Tuấn C', '09/08/1996', 'male', 'TS', '126/6/1 đường XYZ', 2, 4, 10,
        '0987654321');
INSERT INTO member (email, password, full_name, birthday, gender, education, address, city_id, district_id, ward_id,
                    phone)
VALUES ('vongocd@google.com', '12345678', 'Võ Ngọc D', '15/03/1999', 'female', 'CD', '', 2, 4, 10,
        '0999888777');
INSERT INTO member (email, password, full_name, birthday, gender, education, address, city_id, district_id, ward_id,
                    phone)
VALUES ('huynhthimye@microsoft.com', '12345678', 'Huỳnh Thị Mỹ E', '30/11/2005', 'female', 'THPT', '', 2, 4, 10,
        '0111222333');