-- Created by Vertabelo (http://vertabelo.com)
-- Last modification date: 2024-11-24 10:57:59.191

-- tables
-- Table: Hotel
CREATE TABLE Hotel (
    Hotel_id int  NOT NULL,
    Nazwa varchar(64)  NOT NULL,
    Adres varchar(64)  NOT NULL,
    Opis varchar(155)  NOT NULL,
    Ocena_h numeric(2,1)  NULL,
    CONSTRAINT Hotel_pk PRIMARY KEY  (Hotel_id)
);

-- Table: Opinia
CREATE TABLE Opinia (
    Opinia_ID int  NOT NULL,
    Hotel_id int  NOT NULL,
    ocena numeric(2,1)  NULL,
    tresc varchar(255)  NULL,
    Uzytkownik_ID int  NOT NULL,
    CONSTRAINT Opinia_pk PRIMARY KEY  (Opinia_ID)
);

-- Table: Pokoj
CREATE TABLE Pokoj (
    Pokoj_ID int  NOT NULL,
    numer varchar(20)  NOT NULL,
    pojemnosc int  NOT NULL,
    cena_za_noc money  NOT NULL,
    Hotel_id int  NOT NULL,
    CONSTRAINT Pokoj_pk PRIMARY KEY  (Pokoj_ID)
);

-- Table: Rezerwacja
CREATE TABLE Rezerwacja (
    Rezerwacja_ID int  NOT NULL,
    data_zameldowania smalldatetime  NOT NULL,
    data_wymeldowania smalldatetime  NULL,
    status int  NOT NULL,
    Uzytkownik_ID int  NOT NULL,
    CONSTRAINT Rezerwacja_pk PRIMARY KEY  (Rezerwacja_ID)
);

-- Table: RezerwacjaPokoj
CREATE TABLE RezerwacjaPokoj (
    Rezerwacja_ID int  NOT NULL,
    Pokoj_ID int  NOT NULL,
    CONSTRAINT RezerwacjaPokoj_pk PRIMARY KEY  (Rezerwacja_ID,Pokoj_ID)
);

-- Table: RezerwacjaUslugi
CREATE TABLE RezerwacjaUslugi (
    Usluga_ID int  NOT NULL,
    Rezerwacja_ID int  NOT NULL,
    Ilosc int  NOT NULL,
    CONSTRAINT RezerwacjaUslugi_pk PRIMARY KEY  (Usluga_ID,Rezerwacja_ID)
);

-- Table: UslugaDodatkowa
CREATE TABLE UslugaDodatkowa (
    Usluga_ID int  NOT NULL,
    nazwa varchar(64)  NOT NULL,
    typ varchar(50)  NOT NULL,
    cena money  NOT NULL,
    CONSTRAINT UslugaDodatkowa_pk PRIMARY KEY  (Usluga_ID)
);

-- Table: Uzytkownik
CREATE TABLE Uzytkownik (
    Uzytkownik_ID int  NOT NULL,
    Imie varchar(64)  NOT NULL,
    Nazwisko varchar(64)  NOT NULL,
    email varchar(64)  NOT NULL,
    haslo varchar(100)  NOT NULL,
    data_urodzenia date  NOT NULL,
    obywatelstwo varchar(50)  NOT NULL,
    Pesel char(11)  NULL,
    CONSTRAINT Uzytkownik_pk PRIMARY KEY  (Uzytkownik_ID)
);

-- foreign keys
-- Reference: Opinia_Hotel (table: Opinia)
ALTER TABLE Opinia ADD CONSTRAINT Opinia_Hotel
    FOREIGN KEY (Hotel_id)
    REFERENCES Hotel (Hotel_id);

-- Reference: Opinia_Uzytkownik (table: Opinia)
ALTER TABLE Opinia ADD CONSTRAINT Opinia_Uzytkownik
    FOREIGN KEY (Uzytkownik_ID)
    REFERENCES Uzytkownik (Uzytkownik_ID);

-- Reference: Pokoj_Hotel (table: Pokoj)
ALTER TABLE Pokoj ADD CONSTRAINT Pokoj_Hotel
    FOREIGN KEY (Hotel_id)
    REFERENCES Hotel (Hotel_id);

-- Reference: Rezerwacja_Uzytkownik (table: Rezerwacja)
ALTER TABLE Rezerwacja ADD CONSTRAINT Rezerwacja_Uzytkownik
    FOREIGN KEY (Uzytkownik_ID)
    REFERENCES Uzytkownik (Uzytkownik_ID);

-- Reference: Table_11_Rezerwacja (table: RezerwacjaUslugi)
ALTER TABLE RezerwacjaUslugi ADD CONSTRAINT Table_11_Rezerwacja
    FOREIGN KEY (Rezerwacja_ID)
    REFERENCES Rezerwacja (Rezerwacja_ID);

-- Reference: Table_11_Usluga_ID (table: RezerwacjaUslugi)
ALTER TABLE RezerwacjaUslugi ADD CONSTRAINT Table_11_Usluga_ID
    FOREIGN KEY (Usluga_ID)
    REFERENCES UslugaDodatkowa (Usluga_ID);

-- Reference: Table_1_Pokoj (table: RezerwacjaPokoj)
ALTER TABLE RezerwacjaPokoj ADD CONSTRAINT Table_1_Pokoj
    FOREIGN KEY (Pokoj_ID)
    REFERENCES Pokoj (Pokoj_ID);

-- Reference: Table_1_Rezerwacja (table: RezerwacjaPokoj)
ALTER TABLE RezerwacjaPokoj ADD CONSTRAINT Table_1_Rezerwacja
    FOREIGN KEY (Rezerwacja_ID)
    REFERENCES Rezerwacja (Rezerwacja_ID);

-- End of file.

