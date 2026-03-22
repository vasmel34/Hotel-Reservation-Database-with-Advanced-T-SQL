
--1. Które pokoje w hotelach w Warszawie maj¹ cenê za noc powy¿ej 300 z³otych?
SELECT hotel.nazwa, hotel.adres, pokoj.cena_za_noc
FROM Hotel
JOIN pokoj ON hotel.hotel_id = pokoj.hotel_id
WHERE hotel.adres LIKE '%Warsaw%' AND pokoj.cena_za_noc > 300;

--2. Jakie rezerwacje w hotelach z ocen¹ powy¿ej 4.5 maj¹ status 'Cancelled'(2)?
SELECT*
FROM rezerwacja
WHERE status = 2 AND rezerwacja.rezerwacja_id IN (
SELECT rezerwacja_id
FROM RezerwacjaPokoj 
WHERE pokoj_id IN (
SELECT pokoj_id
FROM pokoj
WHERE hotel_id IN(
SELECT hotel_id
FROM HOTEL
WHERE ocena_h > 4.5)));

--3. Ile rezerwacji dokonali u¿ytkownicy z obywatelstwem 'Ukraina' w roku 2024?
SELECT COUNT(*) as liczba_rezerwacji
FROM rezerwacja R
JOIN Uzytkownik U ON R.uzytkownik_id = U.uzytkownik_id
WHERE U.obywatelstwo = 'Ukraina' AND 
YEAR(R.data_zameldowania) = 2024;

--4. Które hotele maj¹ ocenê wiêksz¹ ni¿ 4.0 i maj¹ co najmniej 1 opinie?
SELECT H.nazwa, O.ocena
FROM hotel H
JOIN opinia O ON O.hotel_id = H.hotel_id
GROUP BY H.nazwa, O.ocena
HAVING O.ocena > 4.0 AND COUNT(O.opinia_id) >= 1;

--5. Którzy u¿ytkownicy zarezerwowali co najmniej dwa ró¿ne pokoje w hotelach, które maj¹ œredni¹ ocenê powy¿ej 4.5, i gdzie cena za noc wynosi mniej ni¿ 500 z³otych?
SELECT U.imie, U.nazwisko
FROM uzytkownik U
JOIN rezerwacja R ON U.uzytkownik_id = R.uzytkownik_id
JOIN RezerwacjaPokoj RP ON R.rezerwacja_id = RP.rezerwacja_id
JOIN pokoj P ON RP.pokoj_id = P.pokoj_id
JOIN hotel H ON P.hotel_id = H.hotel_id
WHERE H.Ocena_h > 4.5 AND P.cena_za_noc < 500
GROUP BY U.uzytkownik_id, U.imie, U.nazwisko
HAVING COUNT(DISTINCT P.pokoj_id) >= 2;

--6. Jakie s¹ szczegó³y rezerwacji dokonanych przez u¿ytkowników, którzy zarezerwowali pokoje w hotelach o nazwie 'Hotel Paradise'?
SELECT*
FROM Rezerwacja r
WHERE r.uzytkownik_id IN (
SELECT uzytkownik_id
FROM RezerwacjaPokoj rp
JOIN pokoj p ON rp.pokoj_id = p.pokoj_id
JOIN hotel h ON p.hotel_id = h.hotel_id
WHERE h.nazwa = 'Hotel Paradise');

--7. Które opinie dotycz¹ hoteli, które znajduj¹ siê w Gdañsku i maj¹ co najmniej 2 pokoi?
SELECT*
FROM Opinia 
WHERE hotel_id IN (
    SELECT h.hotel_id
    FROM Hotel h
    JOIN Pokoj p ON h.hotel_id = p.hotel_id
    WHERE h.adres LIKE '%Gdansk%'
    GROUP BY h.hotel_id
    HAVING COUNT(p.pokoj_id) >= 2);

--8. Jakie s¹ œrednie ceny za noc w hotelach, które maj¹ przynajmhhniej 2 ró¿ne pokoje?
SELECT h.nazwa AS Hotel, AVG(p.cena_za_noc) AS SredniaCenaZaNoc
FROM Hotel h
JOIN Pokoj p ON h.hotel_id = p.hotel_id
GROUP BY h.nazwa
HAVING COUNT(p.pokoj_id) >= 2;

--9. Które hotele maj¹ œredni¹ ocenê wiêksz¹ ni¿ œrednia ocena wszystkich hoteli?
SELECT h.nazwa, h.Ocena_h
FROM Hotel h
GROUP BY h.nazwa, h.Ocena_h
HAVING h.Ocena_h > (SELECT AVG(Ocena_h) FROM Hotel);

--10. Które hotele maj¹ œredni¹ ocenê opinii wy¿sz¹ ni¿ œrednia ocen wszystkich opinii, gdzie liczba opinii na hotel wynosi co najmniej 1?
SELECT h.nazwa, AVG(o.ocena) AS SredniaOcenaHotelu, COUNT(o.opinia_id) AS LiczbaOpinii
FROM Hotel h
JOIN Opinia o ON h.hotel_id = o.hotel_id
GROUP BY h.nazwa
HAVING AVG(o.ocena) > (SELECT AVG(ocena) FROM Opinia)
AND COUNT(o.opinia_id) >= 1;

--11. Które pokoje s¹ dro¿sze ni¿ œrednia cena za noc pokoi w tym samym hotelu?
SELECT p.pokoj_id, p.numer, p.hotel_id, p.cena_za_noc
FROM Pokoj p
JOIN (
    SELECT hotel_id, AVG(cena_za_noc) SredniaCena
    FROM Pokoj
    GROUP BY hotel_id) SrednieCeny
ON p.hotel_id = SrednieCeny.hotel_id
WHERE p.cena_za_noc > SrednieCeny.SredniaCena;

--12. Jakie rezerwacje maj¹ status 'Confirmed' i by³y dokonane przez u¿ytkowników, którzy dokonali co najmniej jednej rezerwacji w 2024 roku?
SELECT r.rezerwacja_id, r.uzytkownik_id, r.data_zameldowania, r.data_wymeldowania, r.status
FROM Rezerwacja r
WHERE r.status = 2
AND r.uzytkownik_id IN (
SELECT uzytkownik_id
FROM Rezerwacja
WHERE YEAR(data_zameldowania) = 2024);

--13. Które hotele maj¹ ocenê wiêksz¹ ni¿ œrednia ocena opinii napisanych przez u¿ytkowników, którzy zostawili jedn¹ opiniê w danym hotelu?
SELECT h.hotel_id, h.nazwa, h.ocena_h
FROM Hotel h
WHERE h.Ocena_h > (
    SELECT AVG(o.ocena)
    FROM Opinia o
    WHERE o.hotel_id = h.hotel_id
      AND o.uzytkownik_id IN (
          SELECT o2.uzytkownik_id
          FROM Opinia o2
          WHERE o2.hotel_id = h.hotel_id
          GROUP BY o2.uzytkownik_id
          HAVING COUNT(o2.opinia_id) = 1 ));