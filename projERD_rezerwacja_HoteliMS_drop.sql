-- Created by Vertabelo (http://vertabelo.com)
-- Last modification date: 2024-11-24 10:57:59.191

-- foreign keys
ALTER TABLE Opinia DROP CONSTRAINT Opinia_Hotel;

ALTER TABLE Opinia DROP CONSTRAINT Opinia_Uzytkownik;

ALTER TABLE Pokoj DROP CONSTRAINT Pokoj_Hotel;

ALTER TABLE Rezerwacja DROP CONSTRAINT Rezerwacja_Uzytkownik;

ALTER TABLE RezerwacjaUslugi DROP CONSTRAINT Table_11_Rezerwacja;

ALTER TABLE RezerwacjaUslugi DROP CONSTRAINT Table_11_Usluga_ID;

ALTER TABLE RezerwacjaPokoj DROP CONSTRAINT Table_1_Pokoj;

ALTER TABLE RezerwacjaPokoj DROP CONSTRAINT Table_1_Rezerwacja;

-- tables
DROP TABLE Hotel;

DROP TABLE Opinia;

DROP TABLE Pokoj;

DROP TABLE Rezerwacja;

DROP TABLE RezerwacjaPokoj;

DROP TABLE RezerwacjaUslugi;

DROP TABLE UslugaDodatkowa;

DROP TABLE Uzytkownik;

-- End of file.

