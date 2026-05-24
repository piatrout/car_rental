-- ============================================================
-- SYSTEM WYPOZYCZALNI SAMOCHODOW
-- DML Script - dane testowe
-- ============================================================

-- ============================================================
-- 1. KATEGORIE_SAMOCHODOW
-- ============================================================
INSERT INTO Kategorie_samochodow VALUES (seq_kategorie.NEXTVAL, 'Economy',   'Male, ekonomiczne samochody miejskie',  120.00);
INSERT INTO Kategorie_samochodow VALUES (seq_kategorie.NEXTVAL, 'Komfort',   'Sredniej klasy samochody rodzinne',     200.00);
INSERT INTO Kategorie_samochodow VALUES (seq_kategorie.NEXTVAL, 'Premium',   'Samochody luksusowe i sportowe',        450.00);
INSERT INTO Kategorie_samochodow VALUES (seq_kategorie.NEXTVAL, 'SUV',       'Terenowe i crossovery',                 280.00);
INSERT INTO Kategorie_samochodow VALUES (seq_kategorie.NEXTVAL, 'Van',       'Minivany i busy 7-9 osobowe',           320.00);

-- ============================================================
-- 2. KLIENCI
-- ============================================================
INSERT INTO Klienci VALUES (seq_klienci.NEXTVAL, 'Anna',      'Kowalska',   'anna.kowalska@gmail.com',    '600111222', 'ABC123456', DATE '1990-05-14', SYSDATE);
INSERT INTO Klienci VALUES (seq_klienci.NEXTVAL, 'Piotr',     'Nowak',      'piotr.nowak@wp.pl',          '601222333', 'DEF234567', DATE '1985-08-22', SYSDATE);
INSERT INTO Klienci VALUES (seq_klienci.NEXTVAL, 'Katarzyna', 'Wisniewski', 'k.wisniewski@onet.pl',       '602333444', 'GHI345678', DATE '1995-03-10', SYSDATE);
INSERT INTO Klienci VALUES (seq_klienci.NEXTVAL, 'Marek',     'Lewandowski','marek.lew@gmail.com',        '603444555', 'JKL456789', DATE '1978-11-30', SYSDATE);
INSERT INTO Klienci VALUES (seq_klienci.NEXTVAL, 'Ewa',       'Dabrowska',  'ewa.d@gmail.com',            '604555666', 'MNO567890', DATE '2000-01-25', SYSDATE);
INSERT INTO Klienci VALUES (seq_klienci.NEXTVAL, 'Tomasz',    'Kaminski',   'tomasz.k@wp.pl',             '605666777', 'PQR678901', DATE '1988-07-17', SYSDATE);

-- ============================================================
-- 3. SAMOCHODY
-- ============================================================
-- Economy (id_kategorii = 1)
INSERT INTO Samochody VALUES (seq_samochody.NEXTVAL, 1, 'Toyota',      'Yaris',      2020, 'WA12345', 'Czerwony', 45000, 'dobry',            'dostepny');
INSERT INTO Samochody VALUES (seq_samochody.NEXTVAL, 1, 'Volkswagen',  'Polo',       2019, 'WA23456', 'Srebrny',  62000, 'dobry',            'dostepny');
-- Komfort (id_kategorii = 2)
INSERT INTO Samochody VALUES (seq_samochody.NEXTVAL, 2, 'Toyota',      'Corolla',    2021, 'WA34567', 'Bialy',    28000, 'dobry',            'wypozyczony');
INSERT INTO Samochody VALUES (seq_samochody.NEXTVAL, 2, 'Volkswagen',  'Golf',       2022, 'WA45678', 'Czarny',   15000, 'dobry',            'dostepny');
-- Premium (id_kategorii = 3)
INSERT INTO Samochody VALUES (seq_samochody.NEXTVAL, 3, 'BMW',         '5 Series',   2022, 'WA56789', 'Czarny',   22000, 'dobry',            'dostepny');
INSERT INTO Samochody VALUES (seq_samochody.NEXTVAL, 3, 'Mercedes',    'E-Class',    2021, 'WA67890', 'Srebrny',  31000, 'dobry',            'zarezerwowany');
-- SUV (id_kategorii = 4)
INSERT INTO Samochody VALUES (seq_samochody.NEXTVAL, 4, 'Toyota',      'RAV4',       2021, 'WA78901', 'Szary',    38000, 'dobry',            'dostepny');
INSERT INTO Samochody VALUES (seq_samochody.NEXTVAL, 4, 'Skoda',       'Kodiaq',     2020, 'WA89012', 'Niebieski',52000, 'wymaga_przegladu', 'w_serwisie');
-- Van (id_kategorii = 5)
INSERT INTO Samochody VALUES (seq_samochody.NEXTVAL, 5, 'Volkswagen',  'Touran',     2019, 'WA90123', 'Bialy',    74000, 'dobry',            'dostepny');

-- ============================================================
-- 4. PRACOWNICY
-- ============================================================
INSERT INTO Pracownicy VALUES (seq_pracownicy.NEXTVAL, 'Jan',     'Wiśniewski', 'kierownik', 'jan.wis@wypozyczalnia.pl',   '700100200', DATE '2018-03-01');
INSERT INTO Pracownicy VALUES (seq_pracownicy.NEXTVAL, 'Monika',  'Zielinska',  'pracownik', 'monika.z@wypozyczalnia.pl',  '700200300', DATE '2020-06-15');
INSERT INTO Pracownicy VALUES (seq_pracownicy.NEXTVAL, 'Rafal',   'Szymanski',  'pracownik', 'rafal.sz@wypozyczalnia.pl',  '700300400', DATE '2021-09-01');
INSERT INTO Pracownicy VALUES (seq_pracownicy.NEXTVAL, 'Dorota',  'Wojcik',     'mechanik',  'dorota.w@wypozyczalnia.pl',  '700400500', DATE '2019-01-10');

-- ============================================================
-- 5. DODATKOWE_USLUGI
-- ============================================================
INSERT INTO Dodatkowe_uslugi VALUES (seq_uslugi.NEXTVAL, 'Ubezpieczenie podstawowe', 'OC/AC na czas wynajmu',              30.00);
INSERT INTO Dodatkowe_uslugi VALUES (seq_uslugi.NEXTVAL, 'Ubezpieczenie premium',    'Pelne ubezpieczenie bez udzialu',    60.00);
INSERT INTO Dodatkowe_uslugi VALUES (seq_uslugi.NEXTVAL, 'Fotelik dzieciecy',        'Fotelik dla dzieci 9-36 kg',         20.00);
INSERT INTO Dodatkowe_uslugi VALUES (seq_uslugi.NEXTVAL, 'Nawigacja GPS',            'Przenośna nawigacja samochodowa',    15.00);
INSERT INTO Dodatkowe_uslugi VALUES (seq_uslugi.NEXTVAL, 'Drugi kierowca',           'Rejestracja dodatkowego kierowcy',   25.00);

-- ============================================================
-- 6. REZERWACJE
-- ============================================================
INSERT INTO Rezerwacje VALUES (seq_rezerwacje.NEXTVAL, 1, 6, SYSDATE,          DATE '2024-06-01', DATE '2024-06-05', 'zrealizowana');
INSERT INTO Rezerwacje VALUES (seq_rezerwacje.NEXTVAL, 3, 6, SYSDATE,          DATE '2024-07-10', DATE '2024-07-15', 'zrealizowana');
INSERT INTO Rezerwacje VALUES (seq_rezerwacje.NEXTVAL, 2, 7, DATE '2024-08-01', DATE '2024-08-10', DATE '2024-08-15', 'aktywna');

-- ============================================================
-- 7. WYPOZYCZENIA
-- ============================================================
-- Wypozyczenie 1: Anna, Toyota Yaris, 3 doby, zakonczone
INSERT INTO Wypozyczenia VALUES (
    seq_wypozyczenia.NEXTVAL, 1, 1, 2, NULL,
    DATE '2024-05-10', DATE '2024-05-13', DATE '2024-05-13',
    45000, 45360, NULL
);
-- Wypozyczenie 2: Piotr, VW Golf, 5 dob, zakonczone
INSERT INTO Wypozyczenia VALUES (
    seq_wypozyczenia.NEXTVAL, 2, 4, 2, NULL,
    DATE '2024-06-01', DATE '2024-06-06', DATE '2024-06-06',
    15000, 15720, NULL
);
-- Wypozyczenie 3: Katarzyna, Toyota Corolla, trwa
INSERT INTO Wypozyczenia VALUES (
    seq_wypozyczenia.NEXTVAL, 3, 3, 3, NULL,
    DATE '2024-08-01', DATE '2024-08-08', NULL,
    28000, NULL, 'Klient poproszony o kontakt'
);
-- Wypozyczenie 4: Marek, BMW 5, 7 dob, zakonczone
INSERT INTO Wypozyczenia VALUES (
    seq_wypozyczenia.NEXTVAL, 4, 5, 1, NULL,
    DATE '2024-07-05', DATE '2024-07-12', DATE '2024-07-12',
    22000, 22850, NULL
);
-- Wypozyczenie 5: Ewa, VW Touran, 4 doby, zakonczone
INSERT INTO Wypozyczenia VALUES (
    seq_wypozyczenia.NEXTVAL, 5, 9, 3, NULL,
    DATE '2024-07-20', DATE '2024-07-24', DATE '2024-07-25',
    74000, 74530, 'Zwrot z 1-dniowym opoznieniem'
);
-- Wypozyczenie 6: Tomasz, Toyota RAV4, 2 doby, zakonczone
INSERT INTO Wypozyczenia VALUES (
    seq_wypozyczenia.NEXTVAL, 6, 7, 2, NULL,
    DATE '2024-08-05', DATE '2024-08-07', DATE '2024-08-07',
    38000, 38290, NULL
);

-- ============================================================
-- 8. PLATNOSCI
-- ============================================================
-- Wyp 1: Toyota Yaris, Economy 120/dobe * 3 = 360
INSERT INTO Platnosci VALUES (seq_platnosci.NEXTVAL, 1, 360.00,  DATE '2024-05-13', 'karta',    'oplacona');
-- Wyp 2: VW Golf, Komfort 200/dobe * 5 = 1000
INSERT INTO Platnosci VALUES (seq_platnosci.NEXTVAL, 2, 1000.00, DATE '2024-06-06', 'blik',     'oplacona');
-- Wyp 3: Corolla, jeszcze trwa - oczekujaca
INSERT INTO Platnosci VALUES (seq_platnosci.NEXTVAL, 3, 1400.00, SYSDATE,           'przelew',  'oczekujaca');
-- Wyp 4: BMW 5, Premium 450/dobe * 7 = 3150
INSERT INTO Platnosci VALUES (seq_platnosci.NEXTVAL, 4, 3150.00, DATE '2024-07-12', 'karta',    'oplacona');
-- Wyp 5: Touran, Van 320/dobe * 5 (z kara) = 1600
INSERT INTO Platnosci VALUES (seq_platnosci.NEXTVAL, 5, 1600.00, DATE '2024-07-25', 'gotowka',  'oplacona');
-- Wyp 6: RAV4, SUV 280/dobe * 2 = 560
INSERT INTO Platnosci VALUES (seq_platnosci.NEXTVAL, 6, 560.00,  DATE '2024-08-07', 'karta',    'oplacona');

-- ============================================================
-- 9. WYPOZYCZENIA_USLUGI
-- ============================================================
-- Wyp 1 (Anna, Yaris): ubezpieczenie podstawowe
INSERT INTO Wypozyczenia_uslugi VALUES (seq_wyp_uslugi.NEXTVAL, 1, 1, 1);
-- Wyp 2 (Piotr, Golf): ubezpieczenie podstawowe + GPS
INSERT INTO Wypozyczenia_uslugi VALUES (seq_wyp_uslugi.NEXTVAL, 2, 1, 1);
INSERT INTO Wypozyczenia_uslugi VALUES (seq_wyp_uslugi.NEXTVAL, 2, 4, 1);
-- Wyp 3 (Katarzyna, Corolla): ubezpieczenie premium + fotelik
INSERT INTO Wypozyczenia_uslugi VALUES (seq_wyp_uslugi.NEXTVAL, 3, 2, 1);
INSERT INTO Wypozyczenia_uslugi VALUES (seq_wyp_uslugi.NEXTVAL, 3, 3, 1);
-- Wyp 4 (Marek, BMW): ubezpieczenie premium + drugi kierowca
INSERT INTO Wypozyczenia_uslugi VALUES (seq_wyp_uslugi.NEXTVAL, 4, 2, 1);
INSERT INTO Wypozyczenia_uslugi VALUES (seq_wyp_uslugi.NEXTVAL, 4, 5, 1);
-- Wyp 5 (Ewa, Touran): ubezpieczenie podstawowe + fotelik x2 + GPS
INSERT INTO Wypozyczenia_uslugi VALUES (seq_wyp_uslugi.NEXTVAL, 5, 1, 1);
INSERT INTO Wypozyczenia_uslugi VALUES (seq_wyp_uslugi.NEXTVAL, 5, 3, 2);
INSERT INTO Wypozyczenia_uslugi VALUES (seq_wyp_uslugi.NEXTVAL, 5, 4, 1);
-- Wyp 6 (Tomasz, RAV4): ubezpieczenie podstawowe
INSERT INTO Wypozyczenia_uslugi VALUES (seq_wyp_uslugi.NEXTVAL, 6, 1, 1);

COMMIT;

-- ============================================================
-- Sprawdzenie danych
-- ============================================================
SELECT 'Klienci'              AS tabela, COUNT(*) AS ilosc FROM Klienci              UNION ALL
SELECT 'Kategorie_samochodow',           COUNT(*)          FROM Kategorie_samochodow UNION ALL
SELECT 'Samochody',                      COUNT(*)          FROM Samochody             UNION ALL
SELECT 'Pracownicy',                     COUNT(*)          FROM Pracownicy            UNION ALL
SELECT 'Rezerwacje',                     COUNT(*)          FROM Rezerwacje            UNION ALL
SELECT 'Wypozyczenia',                   COUNT(*)          FROM Wypozyczenia          UNION ALL
SELECT 'Platnosci',                      COUNT(*)          FROM Platnosci             UNION ALL
SELECT 'Dodatkowe_uslugi',               COUNT(*)          FROM Dodatkowe_uslugi      UNION ALL
SELECT 'Wypozyczenia_uslugi',            COUNT(*)          FROM Wypozyczenia_uslugi;