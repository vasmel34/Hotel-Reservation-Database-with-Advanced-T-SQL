--Sprawdzanie danych w tabelach
SELECT * FROM hotel;
SELECT * FROM uzytkownik;
SELECT * FROM pokoj;
SELECT * FROM uslugadodatkowa;
SELECT * FROM Rezerwacja;
SELECT * FROM RezerwacjaPokoj;
SELECT * FROM RezerwacjaUslugi;
SELECT * FROM Opinia;

sp_help hotel;
sp_help uzytkownik;
sp_help pokoj;
sp_help uslugadodatkowa;
sp_help Rezerwacja;
sp_help RezerwacjaPokoj;
sp_help RezerwacjaUslugi;
sp_help Opinia;

--Kolejnoœæ wype³niania tabel
--1.uzytkownik
--2.hotel
--3.pokoj
--4.Opinia
--5.Rezerwacja
--6.RezerwacjaPokoj
--7.uslugadodatkowa
--8.RezerwacjaUslugi

--uzytkownik
INSERT INTO Uzytkownik (uzytkownik_id, imie, nazwisko, email, haslo, data_urodzenia, obywatelstwo, pesel)
VALUES
    (132, 'Katarzyna', 'Wojcik', 'katarzyna.wojcik@gmail.com', '#SecuKey99', '1988-08-25', 'Polska', '88031545678'),
    (243, 'Marek', 'Lewandowski', 'marek.lewandowski@gmail.com', '!D3f!n3$Code', '1975-12-05', 'Republika Czeska', '85071156789'),
    (454, 'Joanna', 'Kaczmarek', 'joanna.kaczmarek@gmail.com', 'My_P55^2024', '1992-11-30', 'Ameryka', NULL),
    (565, 'Tomasz', 'Kwiatkowski', 'tomasz.kwiatkowski@ukr.net', 'W3akN0afe', '1983-04-15', 'Ukraina', NULL),
    (676, 'Magdalena', 'Zawadzka', 'magdalena.zawadzka@example.com', 'S!mpl$hft', '1978-09-10', 'Polska', '92123087654'),
    (787, 'Pawel', 'Nowak', 'pawel.nowak@gmail.com', '@AdvanDPwd', '1990-02-20', 'Polska', '76122412321'),
    (898, 'Anna', 'Zielinska', 'anna.zielinska@ukr.net', 'Htyck0f^66', '1985-05-15', 'Niemcy', NULL);


--hotel
INSERT INTO Hotel (hotel_id, nazwa, adres, opis, ocena_h)
VALUES
    (1221, 'Hotel Paradise', '123 Main St, Warsaw', 'Luxury hotel with sea view', 4.8),
    (232, 'Mountain Resort', '456 Mountain Rd, Zakopane', 'Cozy resort in the mountains', 4.6),
    (783, 'City Center Inn', '789 City Blvd, Krakow', 'Conveniently located in the city center', 3.6),
    (48, 'Lakeside Hotel', '101 Lake Dr, Poznan', 'Beautiful hotel by the lake', 4.2),
    (503, 'Historic Hotel', '202 Old Town Rd, Gdansk', 'Charming historic hotel', 4.5),
    (601, 'Seaside Escape', '12 Coastal Rd, Gdynia', 'Modern hotel near the beach', 4.7),
    (702, 'Forest Retreat', '77 Green Lane, Bialowieza', 'Peaceful retreat surrounded by nature', 4.9);


--pokoj
INSERT INTO Pokoj (pokoj_id, hotel_id, numer, pojemnosc, cena_za_noc)
VALUES
    (101, 1221, '101A', 2, 300),
    (102, 1221, '102B', 4, 450),
    (201, 232, '201', 3, 350),
    (202, 232, '202', 2, 300),
    (301, 783, '301', 1, 200),
    (302, 783, '302', 2, 250),
    (401, 48, '401', 4, 500),
    (402, 48, '402', 5, 500),
    (501, 503, '501', 2, 400),
    (502, 503, '502', 1, 350),
    (601, 601, '101', 3, 400),
    (602, 702, '201', 2, 350);

--Opinia
INSERT INTO Opinia (opinia_id, hotel_id, ocena, tresc, uzytkownik_id)
VALUES
    (1, 1221, 4.5, 'Wonderful experience, highly recommend!', 132),
    (2, 232, 4.0, 'Great place, but a bit crowded.', 243),
    (3, 783, 3.5, 'Good location but the room was small.', 454),
    (4, 48, 4.2, 'Beautiful view and nice staff.', 565),
    (5, 503, 4.8, NULL, 676),
    (6, 601, 4.7, NULL, 787),
    (7, 702, 4.9, 'Absolutely stunning location and friendly staff.', 898);


--Rezerwacja
INSERT INTO Rezerwacja (rezerwacja_id, uzytkownik_id, data_zameldowania, data_wymeldowania, status)
VALUES
    (41, 132, '2024-06-01', '2024-06-07', 2),
    (42, 243, '2024-07-01', NULL, 1),
    (43, 454, '2024-05-15', '2024-05-20', 2),
    (44, 565, '2024-08-01', NULL, 1),
    (45, 676, '2024-09-15', NULL, 1),
    (46, 787, '2024-10-01', NULL, 1),
    (47, 898, '2024-11-10', '2024-11-15', 2);

--RezerwacjaPokoj
INSERT INTO RezerwacjaPokoj (Rezerwacja_id, pokoj_id)
VALUES
    (41, 101),
    (41, 102),
    (42, 201),
    (43, 202),
    (43, 301),
    (44, 302),
    (45, 401),
    (45, 402),
    (45, 501),
    (45, 502),
    (46, 601),
    (47, 602);

--uslugadodatkowa
INSERT INTO UslugaDodatkowa (usluga_id, nazwa, cena, typ)
VALUES
    (121, 'Masa¿', 100, 'Relaksacyjny'),
    (133, 'Si³ownia', 70, 'Sport'),
    (61, 'Sauna', 80, 'Relaksacyjny'),
    (7, 'Fryzjer', 120, 'Stylizacja'),
    (134, 'Masa¿', 100, 'Relaksacyjny'),
    (135, 'Fryzjer', 120, 'Stylizacja'),
    (136, 'Jacuzzi', 150, 'Relaksacyjny'),
    (137, 'Spa', 200, 'Relaksacyjny');


--RezerwacjaUslugi
INSERT INTO RezerwacjaUslugi (Usluga_id, Rezerwacja_id, Ilosc)
VALUES
    (121, 41, 1),
    (133, 42, 2),
    (61, 43, 1),
    (7, 44, 3),
    (134, 45, 1),
    (135, 41, 2),
    (121, 42, 1),
    (133, 43, 2),
    (61, 44, 1),
    (7, 45, 3),
    (134, 41, 1),
    (135, 42, 2),
    (136, 46, 1),
    (137, 47, 2);