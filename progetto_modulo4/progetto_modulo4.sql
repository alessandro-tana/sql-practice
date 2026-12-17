-- MODULO 4 MINI PROGETTO

/* DOMANDA 1
Com'è la distribuzione degli stati?
 Una riga con: ordini totali e la percentuale (1 decimale) di
 ordini consegnati, spediti, in lavorazione e annullati. */
SELECT
  COUNT(*) AS ordini_totali,
  ROUND(100.0 * SUM(CASE WHEN stato = 'consegnato' THEN 1 ELSE 0 END) / COUNT(*), 1) AS percentuale_consegnati,
  ROUND(100.0 * SUM(CASE WHEN stato = 'spedito' THEN 1 ELSE 0 END) / COUNT(*), 1) AS percentuale_spediti,
  ROUND(100.0 * SUM(CASE WHEN stato = 'in_lavorazione' THEN 1 ELSE 0 END) / COUNT(*), 1) AS percentuale_lavorazione,
  ROUND(100.0 * SUM(CASE WHEN stato = 'annullato' THEN 1 ELSE 0 END) / COUNT(*), 1) AS percentuale_annullati
FROM ordini;

/* DOMANDA 2
Quanti ordini per mese, in tutti i mesi (formato 2025-02),
 in ordine cronologico*/
SELECT
  STRFTIME('%Y-%m', data_ordine) AS mese,
  COUNT(*) AS totale_ordini
FROM ordini
GROUP BY STRFTIME('%Y-%m', data_ordine)
ORDER BY mese;

/* DOMANDA 3
Qual è il mese con più ordini? Una riga sola (con spareggio).
*/


/* DOMANDA 4
Quali sono i 5 prodotti più venduti per quantità?
(id_prodotto, quantità totale.) */
SELECT
  id_prodotto,
  SUM(quantita) AS quantita_totale
FROM righe_ordine
GROUP BY id_prodotto
ORDER BY SUM(quantita) DESC, id_prodotto
LIMIT 5;

/* DOMANDA 5
Come sono distribuiti i prodotti per fascia di prezzo?
 Fasce 'economico' (sotto 30), 'medio' (30-99,99), 'caro' (da 100):
 per ogni fascia, numero di prodotti e prezzo medio (2 decimali)*/
SELECT
  CASE
    WHEN prezzo < 30 THEN 'economico'
    WHEN prezzo < 100 THEN 'medio'
    ELSE 'caro'
  END AS fascia_prezzo,
  COUNT(*) AS numero_prodotti,
  ROUND(AVG(prezzo), 2) AS prezzo_medio
FROM prodotti
GROUP BY 
  CASE
    WHEN prezzo < 30 THEN 'economico'
    WHEN prezzo < 100 THEN 'medio'
	ELSE 'caro'
  END;
/* DOMANDA 6
Quanti clienti diversi hanno fatto almeno un ordine?*/
SELECT
  COUNT(DISTINCT id_cliente) AS clienti_con_almeno_un_ordine
FROM ordini;