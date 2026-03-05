-- Complete Nigerian Geopolitical Data
-- States, LGAs and Wards
-- Only Northern Zones: North Central, North East, North West

USE project_tracker;

-- ============================================
-- GEOPOLITICAL ZONES (Northern Zones Only)
-- ============================================
INSERT INTO geopolitical_zones (id, name, description) VALUES
(1, 'North Central', 'North Central Nigeria - including FCT'),
(2, 'North East', 'North East Nigeria'),
(3, 'North West', 'North West Nigeria');

-- ============================================
-- STATES (20 Northern States)
-- ============================================
INSERT INTO states (zone_id, name, capital) VALUES
-- North Central (7)
(1, 'Benue', 'Makurdi'),
(1, 'Kogi', 'Okene'),
(1, 'Kwara', 'Ilorin'),
(1, 'Nasarawa', 'Lafia'),
(1, 'Niger', 'Minna'),
(1, 'Plateau', 'Jos'),
(1, 'Federal Capital Territory', 'Abuja'),
-- North East (6)
(2, 'Adamawa', 'Yola'),
(2, 'Bauchi', 'Bauchi'),
(2, 'Borno', 'Maiduguri'),
(2, 'Gombe', 'Gombe'),
(2, 'Taraba', 'Jalingo'),
(2, 'Yobe', 'Damaturu'),
-- North West (7)
(3, 'Jigawa', 'Dutse'),
(3, 'Kaduna', 'Kaduna'),
(3, 'Kano', 'Kano'),
(3, 'Katsina', 'Katsina'),
(3, 'Kebbi', 'Birnin Kebbi'),
(3, 'Sokoto', 'Sokoto'),
(3, 'Zamfara', 'Gusau');

-- ============================================
-- LOCAL GOVERNMENTS (Northern States Only)
-- ============================================

-- BENUE STATE (23 LGAs) - State ID: 1
INSERT INTO local_governments (state_id, name) VALUES
(1, 'Ado'),
(1, 'Agatu'),
(1, 'Apa'),
(1, 'Buruku'),
(1, 'Gboko'),
(1, 'Guma'),
(1, 'Gwer East'),
(1, 'Gwer West'),
(1, 'Katsina-Ala'),
(1, 'Konshisha'),
(1, 'Kwande'),
(1, 'Logo'),
(1, 'Makurdi'),
(1, 'Obi'),
(1, 'Ogbadibo'),
(1, 'Oju'),
(1, 'Okpokwu'),
(1, 'Otukpo'),
(1, 'Tarka'),
(1, 'Ukum'),
(1, 'Ushongo'),
(1, 'Vandeikya');

-- KOGI STATE (21 LGAs) - State ID: 2
INSERT INTO local_governments (state_id, name) VALUES
(2, 'Adavi'),
(2, 'Ajaokuta'),
(2, 'Ankpa'),
(2, 'Bassa'),
(2, 'Dekina'),
(2, 'Ibaji'),
(2, 'Idah'),
(2, 'Igalamela-Odolu'),
(2, 'Ijumu'),
(2, 'Kabba/Bunu'),
(2, 'Kogi'),
(2, 'Lokoja'),
(2, 'Mopa-Muro'),
(2, 'Ofu'),
(2, 'Ogori/Magongo'),
(2, 'Okehi'),
(2, 'Okene'),
(2, 'Olamaboro'),
(2, 'Omala'),
(2, 'Yagba East'),
(2, 'Yagba West');

-- KWARA STATE (16 LGAs) - State ID: 3
INSERT INTO local_governments (state_id, name) VALUES
(3, 'Asa'),
(3, 'Baruten'),
(3, 'Edu'),
(3, 'Ekiti'),
(3, 'Ifelodun'),
(3, 'Ilorin East'),
(3, 'Ilorin South'),
(3, 'Ilorin West'),
(3, 'Irepodun'),
(3, 'Isin'),
(3, 'Kaiama'),
(3, 'Moro'),
(3, 'Offa'),
(3, 'Oke-Ero'),
(3, 'Oyun'),
(3, 'Pategi');

-- NASARAWA STATE (13 LGAs) - State ID: 4
INSERT INTO local_governments (state_id, name) VALUES
(4, 'Awe'),
(4, 'Doma'),
(4, 'Karu'),
(4, 'Keana'),
(4, 'Keffi'),
(4, 'Kokona'),
(4, 'Lafia'),
(4, 'Nasarawa'),
(4, 'Nasarawa Egon'),
(4, 'Obi'),
(4, 'Toto'),
(4, 'Wamba');

-- NIGER STATE (25 LGAs) - State ID: 5
INSERT INTO local_governments (state_id, name) VALUES
(5, 'Agaie'),
(5, 'Agwara'),
(5, 'Bida'),
(5, 'Borgu'),
(5, 'Bosso'),
(5, 'Chanchaga'),
(5, 'Edati'),
(5, 'Gbako'),
(5, 'Gurara'),
(5, 'Katcha'),
(5, 'Kontagora'),
(5, 'Lapai'),
(5, 'Lavun'),
(5, 'Magama'),
(5, 'Mariga'),
(5, 'Mashegu'),
(5, 'Mokwa'),
(5, 'Moya'),
(5, 'Paikoro'),
(5, 'Rafi'),
(5, 'Rijau'),
(5, 'Shiroro'),
(5, 'Suleja'),
(5, 'Tafa'),
(5, 'Wushishi');

-- PLATEAU STATE (17 LGAs) - State ID: 6
INSERT INTO local_governments (state_id, name) VALUES
(6, 'Bokkos'),
(6, 'Jos East'),
(6, 'Jos North'),
(6, 'Jos South'),
(6, 'Kanam'),
(6, 'Kanke'),
(6, 'Langtang North'),
(6, 'Langtang South'),
(6, 'Mangu'),
(6, 'Mikang'),
(6, 'Pankshin'),
(6, 'Qua\'an Pan'),
(6, 'Riyom'),
(6, 'Shendam'),
(6, 'Wase'),
(6, 'Barkin Ladi'),
(6, 'Bassa');

-- FEDERAL CAPITAL TERRITORY (6 Area Councils) - State ID: 7
INSERT INTO local_governments (state_id, name) VALUES
(7, 'Abaji'),
(7, 'Abuja Municipal'),
(7, 'Bwari'),
(7, 'Gwagwalada'),
(7, 'Kuje'),
(7, 'Kwali');

-- ADAMAWA STATE (21 LGAs) - State ID: 8
INSERT INTO local_governments (state_id, name) VALUES
(8, 'Demsa'),
(8, 'Fufore'),
(8, 'Ganye'),
(8, 'Gayuk'),
(8, 'Gombi'),
(8, 'Guyuk'),
(8, 'Hong'),
(8, 'Jada'),
(8, 'Lamurde'),
(8, 'Maduguri'),
(8, 'Maiha'),
(8, 'Michika'),
(8, 'Mubi North'),
(8, 'Mubi South'),
(8, 'Numan'),
(8, 'Shelleng'),
(8, 'Song'),
(8, 'Toungo'),
(8, 'Yola South'),
(8, 'Yola North');

-- BAUCHI STATE (20 LGAs) - State ID: 9
INSERT INTO local_governments (state_id, name) VALUES
(9, 'Alkaleri'),
(9, 'Bauchi'),
(9, 'Bogoro'),
(9, 'Damban'),
(9, 'Darako'),
(9, 'Dass'),
(9, 'Gamawa'),
(9, 'Ganjuwa'),
(9, 'Giade'),
(9, 'Itas/Gadau'),
(9, 'Jama\'are'),
(9, 'Katagum'),
(9, 'Kirfi'),
(9, 'Misau'),
(9, 'Ningi'),
(9, 'Shira'),
(9, 'Tafawa Balewa'),
(9, 'Toro'),
(9, 'Warji'),
(9, 'Zaki');

-- BORNO STATE (27 LGAs) - State ID: 10
INSERT INTO local_governments (state_id, name) VALUES
(10, 'Abadam'),
(10, 'Askira/Uba'),
(10, 'Bama'),
(10, 'Bayo'),
(10, 'Birom'),
(10, 'Borno'),
(10, 'Chibok'),
(10, 'Damboa'),
(10, 'Dikwa'),
(10, 'Gubio'),
(10, 'Guzamala'),
(10, 'Gwoza'),
(10, 'Hawul'),
(10, 'Jere'),
(10, 'Kaga'),
(10, 'Kala/Balge'),
(10, 'Konduga'),
(10, 'Kukawa'),
(10, 'Kwaya Kusar'),
(10, 'Mafa'),
(10, 'Magumeri'),
(10, 'Maiduguri'),
(10, 'Marte'),
(10, 'Mobbar'),
(10, 'Monguno'),
(10, 'Ngala'),
(10, 'Nganzai'),
(10, 'Shani');

-- GOMBE STATE (11 LGAs) - State ID: 11
INSERT INTO local_governments (state_id, name) VALUES
(11, 'Akko'),
(11, 'Balanga'),
(11, 'Billiri'),
(11, 'Dukku'),
(11, 'Funakaye'),
(11, 'Gombe'),
(11, 'Kaltungo'),
(11, 'Kwami'),
(11, 'Nafada'),
(11, 'Shongom'),
(11, 'Yamaltu/Deba');

-- TARABA STATE (16 LGAs) - State ID: 12
INSERT INTO local_governments (state_id, name) VALUES
(12, 'Ardo Kola'),
(12, 'Bali'),
(12, 'Donga'),
(12, 'Gashaka'),
(12, 'Gassol'),
(12, 'Ibi'),
(12, 'Jalingo'),
(12, 'Karin'),
(12, 'Kurfi'),
(12, 'Lau'),
(12, 'Sardauna'),
(12, 'Takum'),
(12, 'Ussa'),
(12, 'Wukari'),
(12, 'Yorro'),
(12, 'Zing');

-- YOBE STATE (17 LGAs) - State ID: 13
INSERT INTO local_governments (state_id, name) VALUES
(13, 'Barde'),
(13, 'Bursari'),
(13, 'Damaturu'),
(13, 'Fune'),
(13, 'Geidam'),
(13, 'Gujba'),
(13, 'Gulani'),
(13, 'Jakusko'),
(13, 'Karasuwa'),
(13, 'Machina'),
(13, 'Nangere'),
(13, 'Nguru'),
(13, 'Potiskum'),
(13, 'Tarmuwa'),
(13, 'Yunusari'),
(13, 'Yusufari');

-- JIGAWA STATE (27 LGAs) - State ID: 14
INSERT INTO local_governments (state_id, name) VALUES
(14, 'Auyo'),
(14, 'Babura'),
(14, 'Birniwa'),
(14, 'Birnin Kudu'),
(14, 'Buji'),
(14, 'Dutse'),
(14, 'Gagarawa'),
(14, 'Garki'),
(14, 'Gumel'),
(14, 'Guri'),
(14, 'Gwaram'),
(14, 'Gwiwa'),
(14, 'Hadejia'),
(14, 'Jahun'),
(14, 'Kafin Hausa'),
(14, 'Kaugama'),
(14, 'Kazaure'),
(14, 'Kiri Kasamma'),
(14, 'Kiyawa'),
(14, 'Kunchi'),
(14, 'Maigatari'),
(14, 'Malam Madori'),
(14, 'Miga'),
(14, 'Ringim'),
(14, 'Roni'),
(14, 'Sule-Tankarkar'),
(14, 'Yankwashi');

-- KADUNA STATE (23 LGAs) - State ID: 15
INSERT INTO local_governments (state_id, name) VALUES
(15, 'Birnin Gwari'),
(15, 'Chikun'),
(15, 'Giwa'),
(15, 'Igabi'),
(15, 'Ikara'),
(15, 'Jaba'),
(15, 'Jema\'a'),
(15, 'Kachia'),
(15, 'Kaduna North'),
(15, 'Kaduna South'),
(15, 'Kagarko'),
(15, 'Kajuru'),
(15, 'Kaura'),
(15, 'Kauru'),
(15, 'Kudan'),
(15, 'Lere'),
(15, 'Makarfi'),
(15, 'Sabon Gari'),
(15, 'Sanga'),
(15, 'Soba'),
(15, 'Zangon Kataf'),
(15, 'Zaria');

-- KANO STATE (44 LGAs) - State ID: 16
INSERT INTO local_governments (state_id, name) VALUES
(16, 'Albasu'),
(16, 'Bagwai'),
(16, 'Bebeji'),
(16, 'Bichi'),
(16, 'Bunkure'),
(16, 'Dala'),
(16, 'Dambatta'),
(16, 'Dawakin Kudu'),
(16, 'Dawakin Tofa'),
(16, 'Doguwa'),
(16, 'Fagge'),
(16, 'Gabasawa'),
(16, 'Garko'),
(16, 'Garun Mallam'),
(16, 'Gaya'),
(16, 'Gezawa'),
(16, 'Gwale'),
(16, 'Gwarzo'),
(16, 'Kabo'),
(16, 'Kano Municipal'),
(16, 'Karaye'),
(16, 'Kibiya'),
(16, 'Kiru'),
(16, 'Kumbotso'),
(16, 'Kunchi'),
(16, 'Kura'),
(16, 'Madobi'),
(16, 'Makoda'),
(16, 'Minjibir'),
(16, 'Nasarawa'),
(16, 'Rano'),
(16, 'Rimin Gado'),
(16, 'Rogo'),
(16, 'Shanono'),
(16, 'Sumaila'),
(16, 'Takai'),
(16, 'Tarauni'),
(16, 'Tofa'),
(16, 'Tsanyawa'),
(16, 'Tudun Wada'),
(16, 'Ungogo'),
(16, 'Warawa'),
(16, 'Wudil');

-- KATSINA STATE (34 LGAs) - State ID: 17
INSERT INTO local_governments (state_id, name) VALUES
(17, 'Bakori'),
(17, 'Batagarawa'),
(17, 'Batsari'),
(17, 'Baure'),
(17, 'Bindawa'),
(17, 'Charanchi'),
(17, 'Dandume'),
(17, 'Danja'),
(17, 'Dan Musa'),
(17, 'Daura'),
(17, 'Dutsi'),
(17, 'Dutsin Ma'),
(17, 'Faskari'),
(17, 'Funtua'),
(17, 'Ingawa'),
(17, 'Jibia'),
(17, 'Kafur'),
(17, 'Kaita'),
(17, 'Kankara'),
(17, 'Kankia'),
(17, 'Katsina'),
(17, 'Kurfi'),
(17, 'Kusada'),
(17, 'Mai\'adua'),
(17, 'Malumfashi'),
(17, 'Mani'),
(17, 'Mashi'),
(17, 'Matazu'),
(17, 'Musawa'),
(17, 'Rimi'),
(17, 'Sabuwa'),
(17, 'Safana'),
(17, 'Sandamu'),
(17, 'Zango');

-- KEBBI STATE (21 LGAs) - State ID: 18
INSERT INTO local_governments (state_id, name) VALUES
(18, 'Aleiro'),
(18, 'Arewa Dandi'),
(18, 'Argungu'),
(18, 'Augie'),
(18, 'Bagudo'),
(18, 'Birnin Kebbi'),
(18, 'Bunza'),
(18, 'Dandi'),
(18, 'Fakai'),
(18, 'Gwandu'),
(18, 'Jega'),
(18, 'Kalgo'),
(18, 'Koko/Besse'),
(18, 'Maiyama'),
(18, 'Ngaski'),
(18, 'Sakaba'),
(18, 'Shanga'),
(18, 'Suru'),
(18, 'Wasagu/Danko'),
(18, 'Yauri'),
(18, 'Zuru');

-- SOKOTO STATE (23 LGAs) - State ID: 19
INSERT INTO local_governments (state_id, name) VALUES
(19, 'Binji'),
(19, 'Bodinga'),
(19, 'Dange-Shuni'),
(19, 'Gada'),
(19, 'Goronyo'),
(19, 'Gwadabawa'),
(19, 'Illela'),
(19, 'Isa'),
(19, 'Kebbe'),
(19, 'Kware'),
(19, 'Rabah'),
(19, 'Sabon Birni'),
(19, 'Shagari'),
(19, 'Sokoto North'),
(19, 'Sokoto South'),
(19, 'Tambuwal'),
(19, 'Tangaza'),
(19, 'Tureta'),
(19, 'Wamako'),
(19, 'Wurno'),
(19, 'Yabo'),
(19, 'Silame'),
(19, 'Dansage');

-- ZAMFARA STATE (14 LGAs) - State ID: 20
INSERT INTO local_governments (state_id, name) VALUES
(20, 'Anka'),
(20, 'Bakura'),
(20, 'Birnin Magaji/Kiyaw'),
(20, 'Bukkuyum'),
(20, 'Chafe'),
(20, 'Gummi'),
(20, 'Gusau'),
(20, 'Kaura Namoda'),
(20, 'Kiyawa'),
(20, 'Maradun'),
(20, 'Maru'),
(20, 'Shinkafi'),
(20, 'Talata Mafara'),
(20, 'Zurmi');

-- ============================================
-- SAMPLE WARDS (Northern States Only)
-- ============================================

INSERT INTO wards (lga_id, name) VALUES
-- Abuja Municipal (FCT) - LGA ID: 42
(42, 'Gwagwa'),
(42, 'Kabi'),
(42, 'Kaso'),
(42, 'Piwoyi'),
(42, 'Zub'),
-- Jos North (Plateau) - LGA ID: 88
(88, 'Bukuru'),
(88, 'Jos'),
(88, 'Vwang'),
(88, 'Zawan'),
(88, 'Rantya'),
-- Kaduna North (Kaduna) - LGA ID: 160
(160, 'Kaduna'),
-- Sabon Gari (Kaduna) - LGA ID: 171
(171, 'Sabon Gari'),
-- Sokoto North (Sokoto) - LGA ID: 229
(229, 'Sokoto'),
(229, 'Waziri'),
(229, 'Arkilla'),
(229, 'Gidan Mele'),
(229, 'Kagara'),
-- Maiduguri (Borno) - LGA ID: 107
(107, 'Maiduguri'),
(107, 'Bulkachuwa'),
(107, 'Damboa Road'),
(107, 'Gamboru'),
(107, 'Gwange'),
-- Minna (Niger) - LGA ID: 72
(72, 'Minna'),
(72, 'Bosso'),
(72, 'Chanchaga'),
(72, 'Maitumbi'),
(72, 'Shango'),
-- Katsina (Katsina) - LGA ID: 191
(191, 'Katsina'),
-- Funtua (Katsina) - LGA ID: 180
(180, 'Funtua'),
-- Yola (Adamawa) - LGA ID: 46
(46, 'Yola'),
(46, 'Girei'),
(46, 'Mubi'),
(46, 'Jada'),
(46, 'Toungo'),
-- Dutse (Jigawa) - LGA ID: 118
(118, 'Dutse'),
(118, 'Birnin Kudu'),
(118, 'Hadejia'),
(118, 'Gumel'),
(118, 'Kazaure'),
-- Gombe (Gombe) - LGA ID: 133
(133, 'Gombe'),
(133, 'Akko'),
(133, 'Kaltungo'),
(133, 'Billiri'),
(133, 'Funakaye'),
-- Jalingo (Taraba) - LGA ID: 147
(147, 'Jalingo'),
(147, 'Wukari'),
(147, 'Takum'),
(147, 'Ibi'),
(147, 'Sardauna'),
-- Damaturu (Yobe) - LGA ID: 159
(159, 'Damaturu'),
(159, 'Potiskum'),
(159, 'Nguru'),
(159, 'Geidam'),
-- Gusau (Zamfara) - LGA ID: 263
(263, 'Gusau'),
(263, 'Kaura Namoda'),
(263, 'Anka'),
(263, 'Talata Mafara'),
(263, 'Zurmi'),
-- Kano Municipal (Kano) - LGA ID: 183
(183, 'Dala'),
(183, 'Fagge'),
(183, 'Gwale'),
(183, 'Kurno'),
(183, 'Sabon Gari'),
-- Makurdi (Benue) - LGA ID: 12
(12, 'Makurdi'),
-- Lokoja (Kogi) - LGA ID: 33
(33, 'Lokoja'),
-- Ilorin West (Kwara) - LGA ID: 46
(46, 'Ilorin West'),
-- Lafia (Nasarawa) - LGA ID: 52
(52, 'Lafia'),
-- Keffi (Nasarawa) - LGA ID: 50
(50, 'Keffi');

-- Note: This dataset contains only Northern Nigerian states.
-- Zones included: North Central, North East, North West
-- Total: 3 zones, 20 states
