# MINING TYCOON-ULTRA 15.1

Kompletne archiwum projektu oparte na wersji 15.0 HEAT BALANCE FIX.

## Co zawiera wydanie 15.1
- Skróty dużych liczb w interfejsie (K, M, B, T i kolejne jednostki).
- Globalną listę aktywnych kodów promocyjnych widoczną dla wszystkich zalogowanych graczy.
- Odbieranie każdego kodu osobno na każdym koncie (jedno użycie na konto).
- Migrację SQL dla publicznego, bezpiecznego odczytu aktywnych kodów.

## Pliki
Pobierz i rozpakuj `MINING_TYCOON_ULTRA_15_1_COMPLETE.zip`, aby uzyskać pełny układ projektu wraz z plikami `public/`, `database/` i workflow GitHub Actions.

## Wymagana migracja Supabase
Po wdrożeniu projektu uruchom w Supabase SQL Editor:
`database/SUPABASE_PROMO_GLOBAL_LIST_15_1.sql`

Migracja zakłada istniejącą tabelę `public.mining_promo_codes` z poprzedniej migracji kodów promocyjnych. Nie usuwa istniejących kodów ani zapisów graczy.

## Test
JavaScript głównej strony przechodzi kontrolę składni Node.js (`node --check`).
