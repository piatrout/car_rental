# System Wypożyczalni Samochodów

Projekt bazy danych stworzony na zaliczenie przedmiotu **Relacyjne Bazy Danych** (PJATK).

## Opis

System służy do zarządzania wypożyczalnią samochodów – obsługuje klientów, flotę pojazdów, rezerwacje, wypożyczenia, płatności oraz dodatkowe usługi.

## Technologie

- Oracle SQL
- DataGrip

## Struktura projektu

```
├── ddl_wypozyczalnia.sql      # Tworzenie tabel, sekwencji i triggerów
├── dml_wypozyczalnia.sql      # Dane testowe
├── select_wypozyczalnia.sql   # 20 zapytań SELECT
└── opis_zagadnienia.docx      # Opis zagadnienia
```

## Schemat bazy danych

9 tabel połączonych relacjami:

```
Kategorie_samochodow ──< Samochody
Klienci ──< Rezerwacje >── Samochody
Klienci ──< Wypozyczenia >── Samochody
Pracownicy ──< Wypozyczenia
Wypozyczenia ──< Platnosci
Wypozyczenia ──< Wypozyczenia_uslugi >── Dodatkowe_uslugi
```

## Zapytania SELECT

- 5× WHERE
- 5× JOIN
- 5× GROUP BY (w tym 2× HAVING)
- 5× podzapytania (w tym 2× skorelowane)
