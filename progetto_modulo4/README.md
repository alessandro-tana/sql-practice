# Report vendite: analisi con SQL

Piccolo progetto di analisi su un database di un negozio (SQLite).
Ho risposto a 6 domande di business con query su una tabella alla volta.

## Dati
Il database ha 4 tabelle: `clienti`, `prodotti`, `ordini`, `righe_ordine`.
I file CSV sono nella cartella `data` del repository `sql-practice`.
I dati sono un set di esempio creato per l'esercizio, non dati reali.

## Cosa contiene
- `progetto_modulo4.sql`: le 6 query, ciascuna con la domanda in commento

## Cosa ho scoperto
- Su 80 ordini, il 61,3% è stato consegnato, il 20,0% spedito, l'11,3% è in
  lavorazione e il 7,5% annullato. La grande maggioranza degli ordini va a buon
  fine e meno di uno su dieci viene annullato. Le percentuali sono arrotondate
  a 1 decimale e possono non sommare esattamente a 100.
- Il mese con più ordini è luglio 2025, con 8 ordini su 80 (il 10% del totale).
  È il picco della serie, ma con 80 ordini in 22 mesi un solo mese non basta
  per parlare di stagionalità.
- Il catalogo ha 15 prodotti: 5 economici (sotto 30 euro), 8 di fascia media e
  2 cari (da 100 euro in su). L'offerta è concentrata sulla fascia media.
- 26 clienti su 30 hanno fatto almeno un ordine: i restanti 4 (circa il 13%) non
  hanno mai ordinato. È un gruppo da approfondire, e con i JOIN potrò
  identificarli uno per uno.

## Strumenti
SQLite, DB Browser for SQLite.
