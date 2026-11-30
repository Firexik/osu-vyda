SET NAMES utf8mb4;
SET @heslo = '$2y$10$yXGUs9RhGuELxnAZYPzsoePqNALE1KaYxARPYldVL/9vjHUADo8py';
START TRANSACTION;

INSERT INTO pedagogove (kod_pedagoga, jmeno, prijmeni, tituly_pred_jmenem, tituly_za_jmenem, heslo) VALUES
('p001', 'Matěj', 'Vrbenský', 'Ing.', '', @heslo),
('p002', 'Lukáš', 'Mareš', 'Mgr.', '', @heslo),
('p003', 'Elena', 'Březinová', 'Ing.', '', @heslo),
('p004', 'Viktor', 'Pavlišta', 'Mgr.', '', @heslo),
('p005', 'Nela', 'Kamenická', 'Ing.', '', @heslo);

INSERT INTO studenti (kod_studenta, jmeno, prijmeni, heslo) VALUES
('st001', 'Daniel', 'Štěpánek', @heslo),
('st002', 'Tereza', 'Jelínková', @heslo),
('st003', 'Filip', 'Prokeš', @heslo),
('st004', 'Klára', 'Doležalová', @heslo),
('st005', 'Ondřej', 'Kříž', @heslo);

INSERT INTO predmety (zkratka_predmetu, nazev, pocet_kreditu, pocet_hodin_prednasek, pocet_hodin_cviceni, ukonceni, anotace) VALUES
('KIP/7VYDA', 'Webové a databázové aplikace', 4, 1, 2, 'Zp', 'Vývoj webových aplikací v PHP s využitím Nette a databáze.'),
('KIP/7ALG2', 'Algoritmy a datové struktury', 5, 1, 3, 'Zk', 'Návrh algoritmů a práce s datovými strukturami.'),
('KIP/7UVDT', 'Úvod do databází', 5, 2, 2, 'Zp', 'Základy relačních databází, návrh dat a dotazy v SQL.'),
('KIP/7PRCS', 'Programování v C#', 4, 2, 2, 'Zp', 'Vývoj aplikací v jazyce C#.'),
('KIP/7REWB', 'Responzivní webové stránky', 4, 1, 2, 'Zp', 'Tvorba webů přizpůsobených různým velikostem obrazovky.'),
('KIP/7PRCC', 'Programování v C/C++', 4, 2, 2, 'Zp', 'Programování v jazycích C a C++.'),
('KIP/7GALP', 'Principy a algoritmy počítačové grafiky', 6, 2, 2, 'Zk', 'Základy počítačové grafiky a její algoritmy.'),
('KIP/7TETL', 'Techniky testování a ladění aplikací', 3, 0, 2, 'Zp', 'Praktické postupy pro testování a ladění programů.');

INSERT INTO pedagogove_predmety (kod_pedagoga, zkratka_predmetu) VALUES
('p001', 'KIP/7VYDA'), ('p001', 'KIP/7REWB'),
('p002', 'KIP/7ALG2'), ('p002', 'KIP/7GALP'),
('p003', 'KIP/7UVDT'), ('p004', 'KIP/7PRCS'), ('p004', 'KIP/7TETL'), ('p005', 'KIP/7PRCC');

INSERT INTO studenti_predmety (kod_studenta, zkratka_predmetu) VALUES
('st001', 'KIP/7VYDA'), ('st001', 'KIP/7ALG2'), ('st001', 'KIP/7UVDT'), ('st001', 'KIP/7PRCS'),
('st001', 'KIP/7REWB'), ('st001', 'KIP/7PRCC'), ('st001', 'KIP/7GALP'), ('st001', 'KIP/7TETL'),
('st002', 'KIP/7VYDA'), ('st002', 'KIP/7ALG2'), ('st002', 'KIP/7UVDT'),
('st003', 'KIP/7VYDA'), ('st003', 'KIP/7PRCS'), ('st003', 'KIP/7PRCC'),
('st004', 'KIP/7VYDA'), ('st004', 'KIP/7REWB'), ('st004', 'KIP/7PRCC'),
('st005', 'KIP/7VYDA'), ('st005', 'KIP/7UVDT'), ('st005', 'KIP/7PRCC');

INSERT INTO mistnosti (zkratka_mistnosti, popis, kapacita) VALUES
('B-211', 'Učebna', 32), ('B-306', 'Učebna', 49), ('B-308', 'Učebna', 107),
('C-103', 'Učebna', 66), ('C-105', 'Učebna', 20), ('C-106', 'Počítačová učebna', 20);

INSERT INTO vysledky (id_vysledku, popis, typ) VALUES
(1, 'Započteno', 'Zp'), (2, 'Nezapočteno', 'Zp'),
(3, 'A', 'Zk'), (4, 'B', 'Zk'), (5, 'C', 'Zk'), (6, 'D', 'Zk'), (7, 'E', 'Zk'), (8, 'F', 'Zk');

INSERT INTO vypsane_terminy (id_terminu, zkratka_predmetu, kod_pedagoga, zkratka_mistnosti, datum_cas, max_pocet_prihlasenych, poznamka) VALUES
(1, 'KIP/7VYDA', 'p001', 'C-106', TIMESTAMP(CURDATE() + INTERVAL 2 DAY, '09:00:00'), 20, 'Prezentace semestrálního projektu.'),
(2, 'KIP/7VYDA', 'p001', 'C-103', TIMESTAMP(CURDATE() + INTERVAL 5 DAY, '13:00:00'), 16, 'Druhý termín obhajob.'),
(3, 'KIP/7ALG2', 'p002', 'B-306', TIMESTAMP(CURDATE() + INTERVAL 3 DAY, '10:00:00'), 2, 'Písemná část zkoušky.'),
(4, 'KIP/7UVDT', 'p003', 'B-211', TIMESTAMP(CURDATE() + INTERVAL 7 DAY, '08:30:00'), 20, 'Praktický test z SQL.'),
(5, 'KIP/7PRCS', 'p004', 'C-105', TIMESTAMP(CURDATE() + INTERVAL 9 DAY, '11:00:00'), 12, 'Ukázka řešení projektu.'),
(6, 'KIP/7REWB', 'p001', 'C-106', TIMESTAMP(CURDATE() + INTERVAL 11 DAY, '09:30:00'), 16, 'Prezentace webu.'),
(7, 'KIP/7PRCC', 'p005', 'B-306', TIMESTAMP(CURDATE() + INTERVAL 12 DAY, '12:00:00'), 24, 'Praktická část zápočtu.'),
(8, 'KIP/7ALG2', 'p002', 'B-308', TIMESTAMP(CURDATE() + INTERVAL 14 DAY, '10:00:00'), 30, 'Náhradní termín.'),
(9, 'KIP/7VYDA', 'p001', 'C-106', TIMESTAMP(CURDATE() - INTERVAL 5 DAY, '09:00:00'), 20, 'Proběhlý termín.'),
(10, 'KIP/7UVDT', 'p003', 'B-211', TIMESTAMP(CURDATE() - INTERVAL 3 DAY, '10:00:00'), 16, 'Proběhlý zápočet.'),
(11, 'KIP/7GALP', 'p002', 'B-211', TIMESTAMP(CURDATE() + INTERVAL 15 DAY, '10:50:00'), 24, 'Praktická část zkoušky z počítačové grafiky.'),
(12, 'KIP/7TETL', 'p004', 'C-105', TIMESTAMP(CURDATE() + INTERVAL 16 DAY, '14:10:00'), 18, 'Ukázka testů a ladění aplikace.');

INSERT INTO zapsane_terminy (id_terminu, kod_studenta, id_vysledku) VALUES
(1, 'st001', NULL), (1, 'st002', NULL), (1, 'st003', NULL),
(3, 'st002', NULL), (4, 'st005', NULL), (5, 'st003', NULL), (7, 'st004', NULL),
(9, 'st001', 1), (9, 'st002', NULL), (10, 'st001', 1);

COMMIT;
