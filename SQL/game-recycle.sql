

CREATE TABLE accounts (
    account_id INT AUTO_INCREMENT PRIMARY KEY,  -- Khóa chính, tự tăng
    username VARCHAR(50) NOT NULL UNIQUE,       -- Tên đăng nhập (duy nhất)
    password VARCHAR(255) NOT NULL,             -- Mật khẩu
    phone VARCHAR(15) NOT NULL UNIQUE           -- Số điện thoại đăng ký (duy nhất)
);

CREATE TABLE user_profiles (
    user_id INT PRIMARY KEY,            -- ID liên kết tới accounts, cũng là khóa chính
    fullname VARCHAR(100) NOT NULL,        -- Tên hiển thị của người chơi
    best_score INT DEFAULT 0,              -- Điểm cao nhất khi tập luyện
    wins INT DEFAULT 0,                    -- Số trận thắng thách đấu
    total_matches INT DEFAULT 0,           -- Tổng số trận thách đấu
    status TINYINT DEFAULT 0               -- 0 = offline, 1 = online, 2 = in game
);

 -- Bảng thùng rác
CREATE TABLE trash_bins (
    id TINYINT PRIMARY KEY,               -- 1,2,3,4
    image VARCHAR(255) NOT NULL           -- Đường dẫn ảnh thùng rác
);

-- Bảng rác
CREATE TABLE trash_items (
    id INT AUTO_INCREMENT PRIMARY KEY,    -- Khóa chính
    name VARCHAR(100) NOT NULL,           -- Tên rác
    image VARCHAR(255) NOT NULL,          -- Đường dẫn ảnh file
    type_id TINYINT NOT NULL              -- Loại rác (1-4)
);

