Tugas 1 
DELIMITER //

CREATE PROCEDURE looping_angka()
BEGIN
    DECLARE v_counter INT DEFAULT 1;

    loop_label: LOOP
        -- Menggunakan SELECT untuk menampilkan output di MySQL
        SELECT CONCAT('Angka ke-', v_counter);
        
        SET v_counter = v_counter + 1;
        
        IF v_counter > 10 THEN
            LEAVE loop_label;
        END IF;
    END LOOP loop_label;
END //

DELIMITER ;

Tugas 2

DROP PROCEDURE IF EXISTS contoh_while_loop;
DELIMITER //
CREATE PROCEDURE contoh_while_loop()
BEGIN
 DECLARE v_counter INT DEFAULT 1;
 WHILE v_counter <= 20 DO
 SELECT CONCAT('Data ke-', v_counter) AS hasil;
 SET v_counter = v_counter + 1;
 END WHILE;
END //
DELIMITER ;

Tugas 3

DROP PROCEDURE IF EXISTS tampil_genap;
DELIMITER //
CREATE PROCEDURE tampil_genap()
BEGIN
 DECLARE i INT DEFAULT 2;
 WHILE i <= 20 DO
 SELECT i AS bilangan_genap;
 SET i = i + 2;
 END WHILE;
END //
DELIMITER ;
CALL tampil_genap();

Tugas 4

DROP PROCEDURE IF EXISTS contoh_loop_keempat;
DELIMITER //
CREATE PROCEDURE contoh_loop_keempat()
BEGIN
 DECLARE v_counter INT DEFAULT 0;
 loop_angka: LOOP
 SELECT CONCAT('Angka ke-', v_counter) AS hasil;
 SET v_counter = v_counter + 50000;
 IF v_counter > 500000 THEN
 LEAVE loop_angka;
 END IF;
 END LOOP loop_angka;
END //
DELIMITER ;