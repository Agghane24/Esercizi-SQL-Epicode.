select*
from dimproduct;

select 
ProductKey as id_prodotto
,ProductAlternateKey as codice_modello
,EnglishProductName as nome_prodotto
,Color as colore
,StandardCost as costo_standard
,FinishedGoodsFlag as prodotto_finito
from dimproduct
Where FinishedGoodsFlag = 1;

select 
ProductKey as id_prodotto
,ProductAlternateKey as codice_modello
,EnglishProductName as nome_prodotto
,Color as colore
,StandardCost as costo_standard
,FinishedGoodsFlag as prodotto_finito
from dimproduct
where (ProductAlternateKey like 'fr%'
or ProductAlternateKey like 'bk%')
and FinishedGoodsFlag =1;

select
ProductKey as id_prodotto
,EnglishProductName as nome_prodotto
,StandardCost as costo_standard
,ListPrice as prezzo_listino
,(ListPrice - StandardCost) as markup -- < --- colonna calcolata
from dimproduct
where FinishedGoodsFlag = 1;

select*
from dimproduct
where FinishedGoodsFlag =1
and ListPrice between 1000 and 2000;

select*
from dimemployee;



select
EmployeeKey
,FirstName
,LastName
,Title
,SalesPersonFlag
from dimemployee
where SalesPersonFlag =1;

select
SalesOrderNumber
,OrderDate
,ProductKey
,SalesAmount
,TotalProductCost
,(SalesAmount - TotalProductCost) as profitto 
from factinternetsales
where OrderDate >= '2000-01-01' 
and ProductKey in (597,598,477,214);


/* ESERCITAZIONE SQL - DATABASE ADVENTUREWORKS (ADW)
Studente: [Di Padova Leonardo]
Descrizione: Analisi delle vendite, gestione prodotti e interrogazione anagrafica impiegati.
*/

-- ---------------------------------------------------------
-- PUNTO 1 & 2: Analisi Prodotti Finiti
-- Obiettivo: Filtrare prodotti pronti alla vendita con prezzo tra 1000 e 2000
-- ---------------------------------------------------------
SELECT
    ProductKey AS id_prodotto,
    EnglishProductName AS nome_prodotto,
    ListPrice AS prezzo_listino,
    (ListPrice - StandardCost) AS markup -- Calcolo del margine lordo richiesto al punto 1
FROM dimproduct
WHERE FinishedGoodsFlag = 1 -- Filtro per soli prodotti finiti
  AND ListPrice BETWEEN 1000 AND 2000; -- Utilizzo dell'operatore BETWEEN per il range di prezzo

-- ---------------------------------------------------------
-- PUNTO 3 & 4: Anagrafica Impiegati
-- Obiettivo: Identificare i dipendenti con ruolo di agenti di vendita
-- ---------------------------------------------------------
SELECT
    EmployeeKey,
    FirstName,
    LastName,
    Title,
    SalespersonFlag
FROM dimemployee
WHERE SalespersonFlag = 1; -- Filtro booleano per identificare i soli agenti

-- ---------------------------------------------------------
-- PUNTO 5: Analisi Vendite Rivenditori (FactResellerSales)
-- Obiettivo: Calcolo profitto su ordini specifici dal 2020 ad oggi
-- ---------------------------------------------------------
SELECT
    SalesOrderNumber,
    OrderDate,
    ProductKey,
    SalesAmount,
    TotalProductCost,
    (SalesAmount - TotalProductCost) AS profitto -- Calcolo differenza ricavi/costi
FROM factresellersales
WHERE OrderDate >= '2020-01-01' -- Filtro temporale
  AND ProductKey IN (597, 598, 477, 214); -- Utilizzo dell'operatore IN per selezione multipla