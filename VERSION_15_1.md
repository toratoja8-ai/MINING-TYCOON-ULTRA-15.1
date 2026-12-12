# Wersja 15.1 — notatki wydania

Baza: MINING TYCOON-ULTRA 15.0 HEAT BALANCE FIX.

## Zmiany w przygotowanym buildzie
- Skróty dużych liczb w interfejsie: K, M, B, T, Qa, Qi, Sx, Sp, Oc, No, Dc oraz wyższe jednostki.
- Globalna lista aktywnych kodów w zakładce „Kody”.
- Każdy gracz widzi wspólną listę; odebranie kodu jest osobne dla konta.
- Ukrywanie kodów wyłączonych, wygasłych i z wyczerpanym limitem.
- Pozostałe pliki i funkcje bazowej wersji 15.0 zachowane.

## Migracja Supabase
Uruchom plik `database/SUPABASE_PROMO_GLOBAL_LIST_15_1.sql` w SQL Editor.
Wymaga wcześniejszej migracji tworzącej `public.mining_promo_codes` i `public.mining_promo_redemptions` z wersji systemu kodów 7.6.

## Testy wykonane
- Kontrola składni głównego JavaScript przez `node --check`: PASS.
- Kontrola zawartości ZIP i obecności migracji: PASS.

Uwaga: samo dodanie pliku SQL do repozytorium nie wykonuje migracji w projekcie Supabase. Migrację należy uruchomić osobno.
