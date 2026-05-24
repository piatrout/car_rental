-- ============================================================
-- SYSTEM WYPOZYCZALNI SAMOCHODOW
-- 20 zapytan SELECT
-- ============================================================

-- ============================================================
-- CZESC 1: WHERE (5 zapytan)
-- ============================================================

-- Zapytanie 1
-- Zwraca liste samochodow dostepnych do wypozyczenia wraz z ich kategoria i cena za dobe
SELECT s.marka, s.model, s.rok_produkcji, s.nr_rejestracyjny,
       k.nazwa AS kategoria, k.cena_za_dobe
FROM Samochody s
JOIN Kategorie_samochodow k ON s.id_kategorii = k.id_kategorii
WHERE s.status = 'dostepny'
ORDER BY k.cena_za_dobe;

-- Zapytanie 2
-- Zwraca klientow, ktorzy urodzili sie po 1990 roku
SELECT imie, nazwisko, email, data_urodzenia
FROM Klienci
WHERE data_urodzenia > DATE '1990-01-01'
ORDER BY data_urodzenia;

-- Zapytanie 3
-- Zwraca wypozyczenia, ktore nie zostaly jeszcze zakonczone (samochod nie zostal zwrocony)
SELECT w.id_wypozyczenia, k.imie, k.nazwisko,
       s.marka, s.model, w.data_wydania, w.data_planowany_zwrot
FROM Wypozyczenia w
JOIN Klienci k   ON w.id_klienta   = k.id_klienta
JOIN Samochody s ON w.id_samochodu = s.id_samochodu
WHERE w.data_rzeczywisty_zwrot IS NULL
ORDER BY w.data_planowany_zwrot;

-- Zapytanie 4
-- Zwraca platnosci o wartosci powyzej 1000 zl ze statusem oplacona
SELECT p.id_platnosci, p.kwota, p.metoda_platnosci,
       p.data_platnosci, p.status
FROM Platnosci p
WHERE p.kwota > 1000 AND p.status = 'oplacona'
ORDER BY p.kwota DESC;

-- Zapytanie 5
-- Zwraca samochody marki Toyota lub BMW w dobrym stanie technicznym
SELECT marka, model, rok_produkcji, nr_rejestracyjny,
       przebieg_km, stan_techniczny, status
FROM Samochody
WHERE marka IN ('Toyota', 'BMW') AND stan_techniczny = 'dobry'
ORDER BY marka, model;


-- ============================================================
-- CZESC 2: JOIN (5 zapytan)
-- ============================================================

-- Zapytanie 6
-- Zwraca pelna liste wypozyczen z danymi klienta, samochodu i pracownika, ktory je obsluzyil
SELECT w.id_wypozyczenia,
       k.imie || ' ' || k.nazwisko           AS klient,
       s.marka || ' ' || s.model             AS samochod,
       p.imie || ' ' || p.nazwisko           AS pracownik,
       w.data_wydania,
       w.data_planowany_zwrot,
       w.data_rzeczywisty_zwrot
FROM Wypozyczenia w
JOIN Klienci    k ON w.id_klienta    = k.id_klienta
JOIN Samochody  s ON w.id_samochodu  = s.id_samochodu
JOIN Pracownicy p ON w.id_pracownika = p.id_pracownika
ORDER BY w.data_wydania DESC;

-- Zapytanie 7
-- Zwraca liste dodatkowych uslug wybranych podczas kazdego wypozyczenia
SELECT w.id_wypozyczenia,
       k.imie || ' ' || k.nazwisko AS klient,
       u.nazwa                     AS usluga,
       wu.ilosc,
       u.cena * wu.ilosc           AS koszt_uslugi
FROM Wypozyczenia_uslugi wu
JOIN Wypozyczenia      w ON wu.id_wypozyczenia = w.id_wypozyczenia
JOIN Klienci           k ON w.id_klienta       = k.id_klienta
JOIN Dodatkowe_uslugi  u ON wu.id_uslugi       = u.id_uslugi
ORDER BY w.id_wypozyczenia, u.nazwa;

-- Zapytanie 8
-- Zwraca zestawienie wypozyczen z kwota platnosci i metoda jej uiszczenia
SELECT k.imie || ' ' || k.nazwisko AS klient,
       s.marka || ' ' || s.model   AS samochod,
       w.data_wydania,
       w.data_rzeczywisty_zwrot,
       pl.kwota,
       pl.metoda_platnosci,
       pl.status                   AS status_platnosci
FROM Wypozyczenia w
JOIN Klienci   k  ON w.id_klienta    = k.id_klienta
JOIN Samochody s  ON w.id_samochodu  = s.id_samochodu
JOIN Platnosci pl ON pl.id_wypozyczenia = w.id_wypozyczenia
ORDER BY pl.kwota DESC;

-- Zapytanie 9
-- Zwraca samochody wraz z ich kategoria i liczba wypozyczen
SELECT s.marka, s.model, s.nr_rejestracyjny,
       k.nazwa AS kategoria, k.cena_za_dobe,
       COUNT(w.id_wypozyczenia) AS liczba_wypozyczen
FROM Samochody s
JOIN Kategorie_samochodow k  ON s.id_kategorii  = k.id_kategorii
LEFT JOIN Wypozyczenia    w  ON w.id_samochodu  = s.id_samochodu
GROUP BY s.id_samochodu, s.marka, s.model, s.nr_rejestracyjny,
         k.nazwa, k.cena_za_dobe
ORDER BY liczba_wypozyczen DESC;

-- Zapytanie 10
-- Zwraca rezerwacje z danymi klienta i samochodu tylko dla rezerwacji o statusie aktywna lub zrealizowana
SELECT r.id_rezerwacji,
       k.imie || ' ' || k.nazwisko AS klient,
       s.marka || ' ' || s.model   AS samochod,
       r.data_od, r.data_do,
       r.data_do - r.data_od       AS liczba_dni,
       r.status
FROM Rezerwacje r
JOIN Klienci   k ON r.id_klienta   = k.id_klienta
JOIN Samochody s ON r.id_samochodu = s.id_samochodu
WHERE r.status IN ('aktywna', 'zrealizowana')
ORDER BY r.data_od;


-- ============================================================
-- CZESC 3: GROUP BY i HAVING (5 zapytan, w tym 2 z HAVING)
-- ============================================================

-- Zapytanie 11
-- Zwraca laczna wartosc platnosci dla kazdej metody platnosci
SELECT metoda_platnosci,
       COUNT(*)       AS liczba_transakcji,
       SUM(kwota)     AS suma_kwot,
       ROUND(AVG(kwota), 2) AS srednia_kwota
FROM Platnosci
WHERE status = 'oplacona'
GROUP BY metoda_platnosci
ORDER BY suma_kwot DESC;

-- Zapytanie 12
-- Zwraca liczbe samochodow w kazdej kategorii
SELECT k.nazwa AS kategoria,
       COUNT(s.id_samochodu)  AS liczba_samochodow,
       MIN(s.rok_produkcji)   AS najstarszy_rocznik,
       MAX(s.rok_produkcji)   AS najnowszy_rocznik,
       ROUND(AVG(s.przebieg_km)) AS sredni_przebieg
FROM Kategorie_samochodow k
LEFT JOIN Samochody s ON s.id_kategorii = k.id_kategorii
GROUP BY k.id_kategorii, k.nazwa
ORDER BY liczba_samochodow DESC;

-- Zapytanie 13 (HAVING) Zwraca klientow, ktorzy dokonali wiecej niz jedno wypozyczenie
SELECT k.id_klienta,
       k.imie || ' ' || k.nazwisko AS klient,
       COUNT(w.id_wypozyczenia)    AS liczba_wypozyczen,
       SUM(pl.kwota)               AS suma_wydatkow
FROM Klienci k
JOIN Wypozyczenia w ON w.id_klienta       = k.id_klienta
JOIN Platnosci   pl ON pl.id_wypozyczenia = w.id_wypozyczenia
GROUP BY k.id_klienta, k.imie, k.nazwisko
HAVING COUNT(w.id_wypozyczenia) > 1
ORDER BY liczba_wypozyczen DESC;

-- Zapytanie 14 (HAVING)
-- Zwraca marki samochodow, dla ktorych laczna suma platnosci przekracza 500 zl
SELECT s.marka,
       COUNT(DISTINCT w.id_wypozyczenia) AS liczba_wypozyczen,
       SUM(pl.kwota)                     AS laczna_wartosc
FROM Samochody s
JOIN Wypozyczenia w  ON w.id_samochodu     = s.id_samochodu
JOIN Platnosci   pl ON pl.id_wypozyczenia = w.id_wypozyczenia
GROUP BY s.marka
HAVING SUM(pl.kwota) > 500
ORDER BY laczna_wartosc DESC;

-- Zapytanie 15
-- Zwraca sredni czas wypozyczenia (w dniach) dla kazdej kategorii
SELECT k.nazwa AS kategoria,
       COUNT(w.id_wypozyczenia) AS liczba_wypozyczen,
       ROUND(AVG(w.data_planowany_zwrot - w.data_wydania), 1) AS sredni_czas_dni
FROM Kategorie_samochodow k
JOIN Samochody    s ON s.id_kategorii  = k.id_kategorii
JOIN Wypozyczenia w ON w.id_samochodu  = s.id_samochodu
GROUP BY k.id_kategorii, k.nazwa
ORDER BY sredni_czas_dni DESC;


-- ============================================================
-- CZESC 4: PODZAPYTANIA (5 zapytan, w tym 2 skorelowane)
-- ============================================================

-- Zapytanie 16
-- Zwraca klientow, ktorzy kiedykolwiek wypozyczyli samochod z kategorii Premium
SELECT id_klienta, imie, nazwisko, email
FROM Klienci
WHERE id_klienta IN (
    SELECT DISTINCT w.id_klienta
    FROM Wypozyczenia w
    JOIN Samochody s ON w.id_samochodu = s.id_samochodu
    WHERE s.id_kategorii = (
        SELECT id_kategorii
        FROM Kategorie_samochodow
        WHERE nazwa = 'Premium'
    )
);

-- Zapytanie 17
-- Zwraca samochody, ktore nigdy nie byly wypozyczane
SELECT marka, model, rok_produkcji, nr_rejestracyjny, status
FROM Samochody
WHERE id_samochodu NOT IN (
    SELECT DISTINCT id_samochodu
    FROM Wypozyczenia
)
ORDER BY marka;

-- Zapytanie 18
-- Zwraca wypozyczenia, dla ktorych kwota platnosci jest wyzsza niz srednia kwota wszystkich platnosci
SELECT w.id_wypozyczenia,
       k.imie || ' ' || k.nazwisko AS klient,
       s.marka || ' ' || s.model   AS samochod,
       pl.kwota,
       ROUND((SELECT AVG(kwota) FROM Platnosci), 2) AS srednia_kwota
FROM Wypozyczenia w
JOIN Klienci   k  ON w.id_klienta       = k.id_klienta
JOIN Samochody s  ON w.id_samochodu     = s.id_samochodu
JOIN Platnosci pl ON pl.id_wypozyczenia = w.id_wypozyczenia
WHERE pl.kwota > (SELECT AVG(kwota) FROM Platnosci)
ORDER BY pl.kwota DESC;

-- Zapytanie 19 (SKORELOWANE)
-- Dla kazdego klienta zwraca date jego ostatniego wypozyczenia Podzapytanie skorelowane odwoluje sie do zewnetrznego wiersza
SELECT k.imie, k.nazwisko, k.email,
       (SELECT MAX(w.data_wydania)
        FROM Wypozyczenia w
        WHERE w.id_klienta = k.id_klienta) AS ostatnie_wypozyczenie
FROM Klienci k
ORDER BY ostatnie_wypozyczenie DESC NULLS LAST;

-- Zapytanie 20 (SKORELOWANE)
-- Zwraca samochody, ktorych ostatni przebieg po zwrocie jest wyzszy niz sredni przebieg samochodow w tej samej kategorii
SELECT s.marka, s.model, s.nr_rejestracyjny,
       s.przebieg_km, k.nazwa AS kategoria
FROM Samochody s
JOIN Kategorie_samochodow k ON s.id_kategorii = k.id_kategorii
WHERE s.przebieg_km > (
    SELECT AVG(s2.przebieg_km)
    FROM Samochody s2
    WHERE s2.id_kategorii = s.id_kategorii
)
ORDER BY k.nazwa, s.przebieg_km DESC;
