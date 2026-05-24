-- ============================================================
-- SYSTEM WYPOZYCZALNI SAMOCHODOW
-- DDL Script - Oracle SQL
-- ============================================================

CREATE SEQUENCE seq_klienci     START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_kategorie   START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_samochody   START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_pracownicy  START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_rezerwacje  START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_wypozyczenia START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_platnosci   START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_uslugi      START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_wyp_uslugi  START WITH 1 INCREMENT BY 1;

-- ============================================================
-- TABELA 1: KLIENCI
-- ============================================================
CREATE TABLE Klienci (
    id_klienta      NUMBER          PRIMARY KEY,
    imie            VARCHAR2(50)    NOT NULL,
    nazwisko        VARCHAR2(50)    NOT NULL,
    email           VARCHAR2(100)   NOT NULL UNIQUE,
    telefon         VARCHAR2(20),
    nr_prawa_jazdy  VARCHAR2(20)    NOT NULL UNIQUE,
    data_urodzenia  DATE            NOT NULL,
    data_rejestracji DATE           DEFAULT SYSDATE NOT NULL
);

-- ============================================================
-- TABELA 2: KATEGORIE_SAMOCHODOW
-- ============================================================
CREATE TABLE Kategorie_samochodow (
    id_kategorii    NUMBER          PRIMARY KEY,
    nazwa           VARCHAR2(50)    NOT NULL UNIQUE,
    opis            VARCHAR2(200),
    cena_za_dobe    NUMBER(8,2)     NOT NULL CHECK (cena_za_dobe > 0)
);

-- ============================================================
-- TABELA 3: SAMOCHODY
-- ============================================================
CREATE TABLE Samochody (
    id_samochodu    NUMBER          PRIMARY KEY,
    id_kategorii    NUMBER          NOT NULL,
    marka           VARCHAR2(50)    NOT NULL,
    model           VARCHAR2(50)    NOT NULL,
    rok_produkcji   NUMBER(4)       NOT NULL CHECK (rok_produkcji BETWEEN 1990 AND 2100),
    nr_rejestracyjny VARCHAR2(10)   NOT NULL UNIQUE,
    kolor           VARCHAR2(30),
    przebieg_km     NUMBER(10)      DEFAULT 0 NOT NULL,
    stan_techniczny VARCHAR2(20)    DEFAULT 'dobry'
                                    CHECK (stan_techniczny IN ('dobry', 'wymaga_przegladu', 'w_naprawie')),
    status          VARCHAR2(20)    DEFAULT 'dostepny'
                                    CHECK (status IN ('dostepny', 'wypozyczony', 'zarezerwowany', 'w_serwisie')),
    CONSTRAINT fk_samochod_kategoria FOREIGN KEY (id_kategorii)
        REFERENCES Kategorie_samochodow(id_kategorii)
);

-- ============================================================
-- TABELA 4: PRACOWNICY
-- ============================================================
CREATE TABLE Pracownicy (
    id_pracownika   NUMBER          PRIMARY KEY,
    imie            VARCHAR2(50)    NOT NULL,
    nazwisko        VARCHAR2(50)    NOT NULL,
    stanowisko      VARCHAR2(50)    DEFAULT 'pracownik'
                                    CHECK (stanowisko IN ('pracownik', 'kierownik', 'mechanik')),
    email           VARCHAR2(100)   NOT NULL UNIQUE,
    telefon         VARCHAR2(20),
    data_zatrudnienia DATE          DEFAULT SYSDATE NOT NULL
);

-- ============================================================
-- TABELA 5: REZERWACJE
-- ============================================================
CREATE TABLE Rezerwacje (
    id_rezerwacji   NUMBER          PRIMARY KEY,
    id_klienta      NUMBER          NOT NULL,
    id_samochodu    NUMBER          NOT NULL,
    data_rezerwacji DATE            DEFAULT SYSDATE NOT NULL,
    data_od         DATE            NOT NULL,
    data_do         DATE            NOT NULL,
    status          VARCHAR2(20)    DEFAULT 'aktywna'
                                    CHECK (status IN ('aktywna', 'anulowana', 'zrealizowana')),
    CONSTRAINT fk_rez_klient  FOREIGN KEY (id_klienta)   REFERENCES Klienci(id_klienta),
    CONSTRAINT fk_rez_samoch  FOREIGN KEY (id_samochodu) REFERENCES Samochody(id_samochodu),
    CONSTRAINT chk_rez_daty   CHECK (data_do > data_od)
);

-- ============================================================
-- TABELA 6: WYPOZYCZENIA
-- ============================================================
CREATE TABLE Wypozyczenia (
    id_wypozyczenia NUMBER          PRIMARY KEY,
    id_klienta      NUMBER          NOT NULL,
    id_samochodu    NUMBER          NOT NULL,
    id_pracownika   NUMBER          NOT NULL,
    id_rezerwacji   NUMBER,                         -- opcjonalne (moze byc bez rezerwacji)
    data_wydania    DATE            NOT NULL,
    data_planowany_zwrot DATE       NOT NULL,
    data_rzeczywisty_zwrot DATE,                    -- NULL = jeszcze nie zwrocono
    przebieg_wydanie   NUMBER(10)   NOT NULL,
    przebieg_zwrot     NUMBER(10),
    uwagi           VARCHAR2(500),
    CONSTRAINT fk_wyp_klient  FOREIGN KEY (id_klienta)    REFERENCES Klienci(id_klienta),
    CONSTRAINT fk_wyp_samoch  FOREIGN KEY (id_samochodu)  REFERENCES Samochody(id_samochodu),
    CONSTRAINT fk_wyp_pracow  FOREIGN KEY (id_pracownika) REFERENCES Pracownicy(id_pracownika),
    CONSTRAINT fk_wyp_rezerwacja FOREIGN KEY (id_rezerwacji) REFERENCES Rezerwacje(id_rezerwacji),
    CONSTRAINT chk_wyp_daty   CHECK (data_planowany_zwrot > data_wydania)
);

-- ============================================================
-- TABELA 7: PLATNOSCI
-- ============================================================
CREATE TABLE Platnosci (
    id_platnosci    NUMBER          PRIMARY KEY,
    id_wypozyczenia NUMBER          NOT NULL,
    kwota           NUMBER(10,2)    NOT NULL CHECK (kwota > 0),
    data_platnosci  DATE            DEFAULT SYSDATE NOT NULL,
    metoda_platnosci VARCHAR2(20)   DEFAULT 'karta'
                                    CHECK (metoda_platnosci IN ('karta', 'gotowka', 'przelew', 'blik')),
    status          VARCHAR2(20)    DEFAULT 'oplacona'
                                    CHECK (status IN ('oplacona', 'oczekujaca', 'anulowana')),
    CONSTRAINT fk_plat_wypozyczenie FOREIGN KEY (id_wypozyczenia)
        REFERENCES Wypozyczenia(id_wypozyczenia)
);

-- ============================================================
-- TABELA 8: DODATKOWE_USLUGI
-- ============================================================
CREATE TABLE Dodatkowe_uslugi (
    id_uslugi       NUMBER          PRIMARY KEY,
    nazwa           VARCHAR2(100)   NOT NULL UNIQUE,
    opis            VARCHAR2(300),
    cena            NUMBER(8,2)     NOT NULL CHECK (cena >= 0)
);

-- ============================================================
-- TABELA 9: WYPOZYCZENIA_USLUGI (tabela laczaca M:N)
-- ============================================================
CREATE TABLE Wypozyczenia_uslugi (
    id_wyp_uslugi   NUMBER          PRIMARY KEY,
    id_wypozyczenia NUMBER          NOT NULL,
    id_uslugi       NUMBER          NOT NULL,
    ilosc           NUMBER(3)       DEFAULT 1 NOT NULL CHECK (ilosc > 0),
    CONSTRAINT fk_wu_wypozyczenie FOREIGN KEY (id_wypozyczenia)
        REFERENCES Wypozyczenia(id_wypozyczenia),
    CONSTRAINT fk_wu_usluga FOREIGN KEY (id_uslugi)
        REFERENCES Dodatkowe_uslugi(id_uslugi),
    CONSTRAINT uq_wu_para UNIQUE (id_wypozyczenia, id_uslugi)
);

-- ============================================================
-- TRIGGERY - automatyczne ID przez sekwencje
-- ============================================================
CREATE OR REPLACE TRIGGER trg_klienci
    BEFORE INSERT ON Klienci
    FOR EACH ROW
BEGIN
    IF :NEW.id_klienta IS NULL THEN
        :NEW.id_klienta := seq_klienci.NEXTVAL;
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_kategorie
    BEFORE INSERT ON Kategorie_samochodow
    FOR EACH ROW
BEGIN
    IF :NEW.id_kategorii IS NULL THEN
        :NEW.id_kategorii := seq_kategorie.NEXTVAL;
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_samochody
    BEFORE INSERT ON Samochody
    FOR EACH ROW
BEGIN
    IF :NEW.id_samochodu IS NULL THEN
        :NEW.id_samochodu := seq_samochody.NEXTVAL;
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_pracownicy
    BEFORE INSERT ON Pracownicy
    FOR EACH ROW
BEGIN
    IF :NEW.id_pracownika IS NULL THEN
        :NEW.id_pracownika := seq_pracownicy.NEXTVAL;
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_rezerwacje
    BEFORE INSERT ON Rezerwacje
    FOR EACH ROW
BEGIN
    IF :NEW.id_rezerwacji IS NULL THEN
        :NEW.id_rezerwacji := seq_rezerwacje.NEXTVAL;
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_wypozyczenia
    BEFORE INSERT ON Wypozyczenia
    FOR EACH ROW
BEGIN
    IF :NEW.id_wypozyczenia IS NULL THEN
        :NEW.id_wypozyczenia := seq_wypozyczenia.NEXTVAL;
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_platnosci
    BEFORE INSERT ON Platnosci
    FOR EACH ROW
BEGIN
    IF :NEW.id_platnosci IS NULL THEN
        :NEW.id_platnosci := seq_platnosci.NEXTVAL;
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_uslugi
    BEFORE INSERT ON Dodatkowe_uslugi
    FOR EACH ROW
BEGIN
    IF :NEW.id_uslugi IS NULL THEN
        :NEW.id_uslugi := seq_uslugi.NEXTVAL;
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_wyp_uslugi
    BEFORE INSERT ON Wypozyczenia_uslugi
    FOR EACH ROW
BEGIN
    IF :NEW.id_wyp_uslugi IS NULL THEN
        :NEW.id_wyp_uslugi := seq_wyp_uslugi.NEXTVAL;
    END IF;
END;
/

-- ============================================================
-- KONIEC SKRYPTU DDL
-- ============================================================