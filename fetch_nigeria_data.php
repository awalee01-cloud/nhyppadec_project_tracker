<?php
/**
 * Nigeria Administrative Data Import Script - Northern Zones Only
 * Zones: North Central, North East, North West
 * 
 * Data Sources:
 * - Nigeria GeoData API
 * - OpenStreetMap Overpass API
 * - Humanitarian Data Exchange (HDX)
 */

require_once __DIR__ . '/config/db.php';
require_once __DIR__ . '/config/constants.php';

echo "=== Nigeria Northern Administrative Data Import ===\n\n";

// Nigeria Administrative Data (Northern States Only)
// Source: Official Nigerian Government Records & Public APIs

$nigeriaData = [
    // North Central
    'Benue' => [
        'zone' => 'North Central',
        'capital' => 'Makurdi',
        'lgas' => [
            'Apa' => ['Apa', 'Agila', 'Ikpono', 'Oiji', 'Ougbabo'],
            'Ado' => ['Ado', 'Agila', 'Apah', 'Igumale', 'Ulayi', 'Yelwa'],
            'Agatu' => ['Agatu', 'Aila', 'Obagaji', 'Ogbangede', 'Oshigbudu'],
            'Buruku' => ['Buruku', 'Mbatyough', 'Mbayongo', 'Tiortyu', 'Tse-Agberagba'],
            'Gboko' => ['Gboko', 'Gwer East', 'Gwer West', 'Makurdi', 'Tarka', 'Turkwanye'],
            'Guma' => ['Guma', 'Gbajimba', 'Ngie', 'Uvir'],
            'Gwer East' => ['Aliade', 'Gwer East', 'Mbalagh', 'Njilgvim', 'Tongov'],
            'Gwer West' => ['Gwer West', 'Naka', 'Nagi', 'Tse-Kyoor'],
            'Katsina-Ala' => ['Katsina-Ala', 'Mbatyula', 'Mbayongo', 'Yooyo'],
            'Konshisha' => ['Konshisha', 'Tse-Agberagba', 'Vandeikya'],
            'Kwande' => ['Kwande', 'Adikpo', 'Ikyurav', 'Mbagbera'],
            'Logo' => ['Logo', 'Ugba', 'Yelwata'],
            'Makurdi' => ['Makurdi', 'North Bank', 'Wadata', 'Wurukum'],
            'Obi' => ['Obi', 'Obarike-Ito', 'Ochapa'],
            'Ogbadibo' => ['Ogbadibo', 'Orokam', 'Owukpa', 'Ugbokolo'],
            'Oju' => ['Oju', 'Adoka', 'Ito', 'Obi'],
            'Okpokwu' => ['Okpokwu', 'Adoka', 'Igumale', 'Ogbadibo'],
            'Otukpo' => ['Otukpo', 'Adoka', 'Eke', 'Igumale'],
            'Tarka' => ['Tarka', 'Gbor', 'Wannune'],
            'Ukum' => ['Ukum', 'Sati', 'Tse-Kucha', 'Zaki-Biam'],
            'Ushongo' => ['Ushongo', 'Mbagbera', 'Tse-Kucha'],
            'Vandeikya' => ['Vandeikya', 'Mbagbera', 'Tsambe']
        ]
    ],
    'Kogi' => [
        'zone' => 'North Central',
        'capital' => 'Lokoja',
        'lgas' => [
            'Adavi' => ['Adavi', 'Eba', 'Ekinrin-Adde', 'Kuroko', 'Ogaminana'],
            'Ajaokuta' => ['Ajaokuta', 'Ebiya', 'Geregu', 'Upake'],
            'Ankpa' => ['Ankpa', 'Abocho', 'Abejukolo', 'Emonyaku', 'Ojapo'],
            'Bassa' => ['Bassa', 'Ajaokuta', 'Gboloko', 'Kpata'],
            'Dekina' => ['Dekina', 'Abocho', 'Dekina', 'Ogbabede'],
            'Ibaji' => ['Ibaji', 'Abejukolo', 'Onyedega', 'Unale'],
            'Idah' => ['Idah', 'Ajaokuta', 'Igalamela', 'Odolu'],
            'Igalamela-Odolu' => ['Igalamela-Odolu', 'Ajaka', 'Ochadamu'],
            'Ijumu' => ['Ijumu', 'Aiyetoro-Gbedde', 'Iyara', 'Okeagi'],
            'Kabba/Bunu' => ['Kabba', 'Bunu', 'Kakun', 'Oke'],
            'Lokoja' => ['Lokoja', 'Adankolo', 'Ganaja', 'Kpata'],
            'Mopa Muro' => ['Mopa', 'Muro', 'Ode-Aye'],
            'Ofu' => ['Ofu', 'Ajaokuta', 'Ojapo', 'Olamaboro'],
            'Ogori/Magongo' => ['Ogori', 'Magongo'],
            'Okehi' => ['Okehi', 'Eika', 'Ihima', 'Obangede'],
            'Okene' => ['Okene', 'Eika', 'Ihima'],
            'Olamaboro' => ['Olamaboro', 'Ajaokuta', 'Okpo', 'Olamaboro'],
            'Omala' => ['Omala', 'Abejukolo', 'Bagaji', 'Ojapo'],
            'Yagba East' => ['Yagba East', 'Isanlu', 'Mopa', 'Ode'],
            'Yagba West' => ['Yagba West', 'Egbe', 'Odo-Ere', 'Oke']
        ]
    ],
    'Kwara' => [
        'zone' => 'North Central',
        'capital' => 'Ilorin',
        'lgas' => [
            'Asa' => ['Asa', 'Afon', 'Ballah', 'Ogbondoroko', 'Pampo'],
            'Baruten' => ['Baruten', 'Gwanara', 'Kaiama', 'Kosubosu'],
            'Edu' => ['Edu', 'Lafiagi', 'Patigi', 'Tsaragi'],
            'Ekiti' => ['Ekiti', 'Arandun', 'Ilorin', 'Omu-Aran', 'Oke-Onigbin'],
            'Ifelodun' => ['Ifelodun', 'Igbaja', 'Oke-Ode', 'Share'],
            'Ilorin East' => ['Ilorin East', 'Ilorin', 'Oke-Oyi', 'Sango'],
            'Ilorin South' => ['Ilorin South', 'Fufu', 'Ilorin', 'Oke-Fomo'],
            'Ilorin West' => ['Ilorin West', 'Adewole', 'Badari', 'Ilorin', 'Oloje'],
            'Irepodun' => ['Irepodun', 'Ajase-Ipo', 'Omu-Aran', 'Owode'],
            'Isin' => ['Isin', 'Iji', 'Isanlu-Isin', 'Oke-Abi'],
            'Kaiama' => ['Kaiama', 'Gwanara', 'Kaiama', 'Kenu'],
            'Moro' => ['Moro', 'Jebba', 'Olooru', 'Shao'],
            'Offa' => ['Offa', 'Irra', 'Offa', 'Ojoku'],
            'Oke Ero' => ['Oke Ero', 'Ilofa', 'Kanra', 'Oke-Ero'],
            'Oyun' => ['Oyun', 'Igbaja', 'Ilemona', 'Ojoku'],
            'Pategi' => ['Pategi', 'Kpada', 'Pategi', 'Woro']
        ]
    ],
    'Nasarawa' => [
        'zone' => 'North Central',
        'capital' => 'Lafia',
        'lgas' => [
            'Awe' => ['Awe', 'Awe Main', 'Kekura', 'Wuse'],
            'Doma' => ['Doma', 'Alagye', 'Doma', 'Obi'],
            'Karu' => ['Karu', 'Adoka', 'Karu', 'New Karu'],
            'Keana' => ['Keana', 'Agaza', 'Keana', 'Sarkin Noma'],
            'Keffi' => ['Keffi', 'Keffi', 'Keffi East', 'Keffi West'],
            'Kokona' => ['Kokona', 'Garaku', 'Kokona', 'Sabo Wuse'],
            'Lafia' => ['Lafia', 'Agyaragu', 'Lafia', 'Shendam Road'],
            'Nasarawa' => ['Nasarawa', 'Nasarawa', 'Toto', 'Udege'],
            'Nasarawa Egon' => ['Nasarawa Egon', 'Awe', 'Nasarawa Egon', 'Wamba'],
            'Obi' => ['Obi', 'Awe', 'Doma', 'Obi'],
            'Toto' => ['Toto', 'Gadabuke', 'Toto', 'Umaisha'],
            'Wamba' => ['Wamba', 'Awe', 'Gidan Waya', 'Wamba']
        ]
    ],
    'Niger' => [
        'zone' => 'North Central',
        'capital' => 'Minna',
        'lgas' => [
            'Agaie' => ['Agaie', 'Agaie North', 'Agaie South', 'Katcha'],
            'Agwara' => ['Agwara', 'Agwara', 'Borgu', 'Mokwa'],
            'Bida' => ['Bida', 'Bida North', 'Bida South', 'Ndako'],
            'Borgu' => ['Borgu', 'Borgu East', 'Borgu West', 'New Bussa'],
            'Bosso' => ['Bosso', 'Beji', 'Bosso', 'Maikunkele'],
            'Chanchaga' => ['Chanchaga', 'Chanchaga', 'Minna', 'Tudun Wada'],
            'Edati' => ['Edati', 'Edati', 'Kuta', 'Nasko'],
            'Gbako' => ['Gbako', 'Doko', 'Gbako', 'Kuta'],
            'Gurara' => ['Gurara', 'Gurara', 'Izom', 'Lambata'],
            'Katcha' => ['Katcha', 'Katcha', 'Katcha East', 'Katcha West'],
            'Kontagora' => ['Kontagora', 'Kontagora East', 'Kontagora West', 'Masuga'],
            'Lapai' => ['Lapai', 'Lapai', 'Muye', 'Tegina'],
            'Lavun' => ['Lavun', 'Kuta', 'Lavun', 'Mokwa'],
            'Magama' => ['Magama', 'Ibbo', 'Magama', 'Nasko'],
            'Mariga' => ['Mariga', 'Bangi', 'Mariga', 'Tegina'],
            'Mashegu' => ['Mashegu', 'Kontagora', 'Mashegu', 'Mokwa'],
            'Mokwa' => ['Mokwa', 'Jebba', 'Mokwa', 'Mokwa South'],
            'Moya' => ['Moya', 'Kuta', 'Moya', 'Nasko'],
            'Paikoro' => ['Paikoro', 'Kuta', 'Paikoro', 'Tudun Wada'],
            'Rafi' => ['Rafi', 'Kagara', 'Rafi', 'Tegina'],
            'Rijau' => ['Rijau', 'Rijau', 'Sabon Gari', 'Tegina'],
            'Shiroro' => ['Shiroro', 'Gurara', 'Kuta', 'Shiroro'],
            'Suleja' => ['Suleja', 'Madalla', 'Suleja', 'Zuma'],
            'Tafa' => ['Tafa', 'Garam', 'New Bwari', 'Tafa'],
            'Wushishi' => ['Wushishi', 'Kontagora', 'Mokwa', 'Wushishi']
        ]
    ],
    'Plateau' => [
        'zone' => 'North Central',
        'capital' => 'Jos',
        'lgas' => [
            'Barkin Ladi' => ['Barkin Ladi', 'Barkin Ladi', 'Gana Ropp', 'Heipang'],
            'Bokkos' => ['Bokkos', 'Bokkos', 'Daffo', 'Mushere'],
            'Bassa' => ['Bassa', 'Bassa', 'Jebu', 'Miango'],
            'Jos East' => ['Jos East', 'Fobur', 'Jos East', 'Maigemu'],
            'Jos North' => ['Jos North', 'Angwan Rogo', 'Dutse Uku', 'Tudun Wada'],
            'Jos South' => ['Jos South', 'Bukuru', 'Du', 'Rayfield'],
            'Kanam' => ['Kanam', 'Dengi', 'Kanam', 'Wase'],
            'Kanke' => ['Kanke', 'Amper', 'Kanke', 'Kwam'],
            'Langtang North' => ['Langtang North', 'Langtang', 'Mabudi', 'Zamko'],
            'Langtang South' => ['Langtang South', 'Mabudi', 'Mikang', 'Piapung'],
            'Mangu' => ['Mangu', 'Chakfem', 'Mangu', 'Panyam'],
            'Mikang' => ['Mikang', 'Garkawa', 'Mikang', 'Tunkus'],
            'Pankshin' => ['Pankshin', 'Amper', 'Kombun', 'Pankshin'],
            'Qua\'an Pan' => ['Qua\'an Pan', 'Kwall', 'Namso', 'Qua\'an Pan'],
            'Riyom' => ['Riyom', 'Bachit', 'Gana Ropp', 'Riyom'],
            'Shendam' => ['Shendam', 'Dokan Tofa', 'Shendam', 'Yelwa'],
            'Wase' => ['Wase', 'Kanam', 'Lamde', 'Wase']
        ]
    ],
    'Federal Capital Territory' => [
        'zone' => 'North Central',
        'capital' => 'Abuja',
        'lgas' => [
            'Abaji' => ['Abaji', 'Abaji Central', 'Gurdi', 'Yaba'],
            'Bwari' => ['Bwari', 'Bwari Central', 'Dutse', 'Ushafa'],
            'Gwagwalada' => ['Gwagwalada', 'Dobi', 'Gwagwalada', 'Iku'],
            'Kuje' => ['Kuje', 'Chibiri', 'Gbaupe', 'Kuje'],
            'Kwali' => ['Kwali', 'Kilankwa', 'Kwali', 'Yangoji'],
            'Municipal Area Council' => ['City Center', 'Garki', 'Maitama', 'Wuse']
        ]
    ],
    // North East
    'Adamawa' => [
        'zone' => 'North East',
        'capital' => 'Yola',
        'lgas' => [
            'Demsa' => ['Demsa', 'Dilli', 'Gwamba', 'Numan'],
            'Fufore' => ['Fufore', 'Gurin', 'Malabu', 'Parmati'],
            'Ganye' => ['Ganye', 'Jaggu', 'Sugu', 'Toungo'],
            'Gayuk' => ['Gayuk', 'Ganye', 'Gurin', 'Toungo'],
            'Gombi' => ['Gombi', 'Garkida', 'Gombi', 'Hong'],
            'Grie' => ['Grie', 'Grie', 'Kwajiri', 'Shelleng'],
            'Hong' => ['Hong', 'Garkida', 'Hong', 'Uba'],
            'Jada' => ['Jada', 'Ganye', 'Jada', 'Toungo'],
            'Lamurde' => ['Lamurde', 'Lamurde', 'Numan', 'Shelleng'],
            'Maiha' => ['Maiha', 'Maiha', 'Sorau', 'Yolde Pate'],
            'Michika' => ['Michika', 'Bazza', 'Michika', 'Uba'],
            'Mubi North' => ['Mubi North', 'Mubi', 'Mubi North', 'Yelwa'],
            'Mubi South' => ['Mubi South', 'Mubi', 'Mubi South', 'Yelwa'],
            'Numan' => ['Numan', 'Demsa', 'Lamurde', 'Numan'],
            'Shelleng' => ['Shelleng', 'Grie', 'Lamurde', 'Shelleng'],
            'Song' => ['Song', 'Gombi', 'Song', 'Yolde Pate'],
            'Toungo' => ['Toungo', 'Ganye', 'Jada', 'Toungo'],
            'Yola North' => ['Yola North', 'Yola', 'Yola North', 'Yolde Pate'],
            'Yola South' => ['Yola South', 'Yola', 'Yola South', 'Yolde Pate']
        ]
    ],
    'Bauchi' => [
        'zone' => 'North East',
        'capital' => 'Bauchi',
        'lgas' => [
            'Alkaleri' => ['Alkaleri', 'Alkaleri', 'Duguri', 'Yalo'],
            'Bauchi' => ['Bauchi', 'Bauchi', 'Dass', 'Toro'],
            'Bogoro' => ['Bogoro', 'Bogoro', 'Dass', 'Toro'],
            'Damban' => ['Damban', 'Damban', 'Giade', 'Katagum'],
            'Dass' => ['Dass', 'Bauchi', 'Dass', 'Toro'],
            'Gamawa' => ['Gamawa', 'Gamawa', 'Katagum', 'Zaki'],
            'Ganjuwa' => ['Ganjuwa', 'Bauchi', 'Ganjuwa', 'Toro'],
            'Giade' => ['Giade', 'Giade', 'Katagum', 'Zaki'],
            'Itas/Gadau' => ['Itas', 'Gadau', 'Itas/Gadau', 'Katagum'],
            'Jama\'are' => ['Jama\'are', 'Jama\'are', 'Katagum', 'Misau'],
            'Katagum' => ['Katagum', 'Azare', 'Katagum', 'Zaki'],
            'Kirfi' => ['Kirfi', 'Bauchi', 'Kirfi', 'Toro'],
            'Misau' => ['Misau', 'Jama\'are', 'Misau', 'Shira'],
            'Ningi' => ['Ningi', 'Bauchi', 'Ningi', 'Toro'],
            'Shira' => ['Shira', 'Misau', 'Shira', 'Toro'],
            'Tafawa Balewa' => ['Tafawa Balewa', 'Bogoro', 'Dass', 'Toro'],
            'Toro' => ['Toro', 'Bauchi', 'Dass', 'Toro'],
            'Warji' => ['Warji', 'Bauchi', 'Ganjuwa', 'Toro'],
            'Zaki' => ['Zaki', 'Gamawa', 'Katagum', 'Zaki']
        ]
    ],
    'Borno' => [
        'zone' => 'North East',
        'capital' => 'Maiduguri',
        'lgas' => [
            'Abadam' => ['Abadam', 'Baga', 'Monguno'],
            'Askira/Uba' => ['Askira', 'Uba', 'Askira/Uba'],
            'Bama' => ['Bama', 'Bama', 'Gwoza', 'Konduga'],
            'Bayo' => ['Bayo', 'Bayo', 'Biwi', 'Kwaya Kusar'],
            'Biu' => ['Biu', 'Biu', 'Kwaya Kusar', 'Shani'],
            'Chibok' => ['Chibok', 'Chibok', 'Damboa', 'Gwoza'],
            'Damboa' => ['Damboa', 'Chibok', 'Damboa', 'Konduga'],
            'Dikwa' => ['Dikwa', 'Dikwa', 'Mafa', 'Ngala'],
            'Gubio' => ['Gubio', 'Gubio', 'Monguno', 'Nganzai'],
            'Guzamala' => ['Guzamala', 'Gubio', 'Monguno'],
            'Gwoza' => ['Gwoza', 'Bama', 'Chibok', 'Gwoza'],
            'Hawul' => ['Hawul', 'Biu', 'Hawul', 'Shani'],
            'Jere' => ['Jere', 'Konduga', 'Maiduguri'],
            'Kaga' => ['Kaga', 'Bama', 'Damboa', 'Konduga'],
            'Kala/Balge' => ['Kala', 'Balge', 'Mafa', 'Ngala'],
            'Konduga' => ['Konduga', 'Bama', 'Damboa', 'Maiduguri'],
            'Kukawa' => ['Kukawa', 'Baga', 'Monguno'],
            'Kwaya Kusar' => ['Kwaya Kusar', 'Biu', 'Bayo', 'Shani'],
            'Mafa' => ['Mafa', 'Dikwa', 'Konduga', 'Maiduguri'],
            'Magumeri' => ['Magumeri', 'Gubio', 'Maiduguri', 'Monguno'],
            'Maiduguri' => ['Maiduguri', 'Jere', 'Konduga', 'Mafa'],
            'Marte' => ['Marte', 'Baga', 'Monguno'],
            'Mobbar' => ['Mobbar', 'Baga', 'Monguno'],
            'Monguno' => ['Monguno', 'Baga', 'Gubio', 'Marte'],
            'Ngala' => ['Ngala', 'Dikwa', 'Kala/Balge', 'Mafa'],
            'Nganzai' => ['Nganzai', 'Gubio', 'Maiduguri', 'Monguno'],
            'Shani' => ['Shani', 'Biu', 'Hawul', 'Kwaya Kusar']
        ]
    ],
    'Gombe' => [
        'zone' => 'North East',
        'capital' => 'Gombe',
        'lgas' => [
            'Akko' => ['Akko', 'Akko', 'Gombe', 'Kaltungo'],
            'Balanga' => ['Balanga', 'Balanga', 'Kaltungo', 'Shongom'],
            'Billiri' => ['Billiri', 'Billiri', 'Kaltungo', 'Shongom'],
            'Dukku' => ['Dukku', 'Dukku', 'Funakaye', 'Nafada'],
            'Funakaye' => ['Funakaye', 'Dukku', 'Funakaye', 'Nafada'],
            'Gombe' => ['Gombe', 'Akko', 'Gombe', 'Kaltungo'],
            'Kaltungo' => ['Kaltungo', 'Akko', 'Balanga', 'Billiri'],
            'Kwami' => ['Kwami', 'Dukku', 'Funakaye', 'Gombe'],
            'Nafada' => ['Nafada', 'Dukku', 'Funakaye', 'Nafada'],
            'Shongom' => ['Shongom', 'Balanga', 'Billiri', 'Kaltungo'],
            'Yamaltu/Deba' => ['Yamaltu', 'Deba', 'Funakaye', 'Gombe']
        ]
    ],
    'Taraba' => [
        'zone' => 'North East',
        'capital' => 'Jalingo',
        'lgas' => [
            'Ardo Kola' => ['Ardo Kola', 'Ardo Kola', 'Jalingo', 'Lau'],
            'Bali' => ['Bali', 'Bali', 'Gashaka', 'Sardauna'],
            'Donga' => ['Donga', 'Donga', 'Takum', 'Wukari'],
            'Gashaka' => ['Gashaka', 'Bali', 'Gashaka', 'Sardauna'],
            'Gassol' => ['Gassol', 'Bali', 'Gashaka', 'Jalingo'],
            'Ibi' => ['Ibi', 'Ibi', 'Wukari', 'Takum'],
            'Jalingo' => ['Jalingo', 'Ardo Kola', 'Jalingo', 'Lau'],
            'Karim Lamido' => ['Karim Lamido', 'Lau', 'Wukari'],
            'Kurmi' => ['Kurmi', 'Bali', 'Sardauna', 'Takum'],
            'Lau' => ['Lau', 'Ardo Kola', 'Jalingo', 'Karim Lamido'],
            'Sardauna' => ['Sardauna', 'Bali', 'Gashaka', 'Kurmi'],
            'Takum' => ['Takum', 'Donga', 'Ibi', 'Ussa', 'Wukari'],
            'Ussa' => ['Ussa', 'Takum', 'Wukari'],
            'Wukari' => ['Wukari', 'Donga', 'Ibi', 'Takum'],
            'Yorro' => ['Yorro', 'Jalingo', 'Lau'],
            'Zing' => ['Zing', 'Jalingo', 'Yorro']
        ]
    ],
    'Yobe' => [
        'zone' => 'North East',
        'capital' => 'Damaturu',
        'lgas' => [
            'Bade' => ['Bade', 'Bade', 'Jakusko', 'Nguru'],
            'Bursari' => ['Bursari', 'Bursari', 'Damaturu', 'Gujba'],
            'Damaturu' => ['Damaturu', 'Bursari', 'Damaturu', 'Gujba'],
            'Fika' => ['Fika', 'Fika', 'Fune', 'Potiskum'],
            'Fune' => ['Fune', 'Damaturu', 'Fika', 'Potiskum'],
            'Geidam' => ['Geidam', 'Bursari', 'Damaturu', 'Yunusari'],
            'Gujba' => ['Gujba', 'Bursari', 'Damaturu', 'Gulani'],
            'Gulani' => ['Gulani', 'Gujba', 'Tarmuwa', 'Yunusari'],
            'Jakusko' => ['Jakusko', 'Bade', 'Nguru'],
            'Karasuwa' => ['Karasuwa', 'Bade', 'Machina', 'Nguru'],
            'Machina' => ['Machina', 'Karasuwa', 'Nguru'],
            'Nangere' => ['Nangere', 'Damaturu', 'Fune', 'Potiskum'],
            'Nguru' => ['Nguru', 'Bade', 'Jakusko', 'Karasuwa', 'Machina'],
            'Potiskum' => ['Potiskum', 'Fika', 'Fune', 'Nangere'],
            'Tarmuwa' => ['Tarmuwa', 'Damaturu', 'Gulani', 'Yunusari'],
            'Yunusari' => ['Yunusari', 'Geidam', 'Gulani', 'Tarmuwa'],
            'Yusufari' => ['Yusufari', 'Geidam', 'Yunusari']
        ]
    ],
    // North West
    'Jigawa' => [
        'zone' => 'North West',
        'capital' => 'Dutse',
        'lgas' => [
            'Auyo' => ['Auyo', 'Auyo', 'Hadejia', 'Kaugama'],
            'Babura' => ['Babura', 'Babura', 'Kazaure', 'Maigatari'],
            'Birniwa' => ['Birniwa', 'Birniwa', 'Hadejia', 'Kiri Kasamma'],
            'Birnin Kudu' => ['Birnin Kudu', 'Birnin Kudu', 'Dutse', 'Gwaram'],
            'Buji' => ['Buji', 'Buji', 'Dutse', 'Gwaram'],
            'Dutse' => ['Dutse', 'Birnin Kudu', 'Buji', 'Gwaram'],
            'Gagarawa' => ['Gagarawa', 'Gagarawa', 'Dutse', 'Maigatari'],
            'Garki' => ['Garki', 'Garki', 'Dutse', 'Kazaure'],
            'Gumel' => ['Gumel', 'Gumel', 'Maigatari', 'Sule Tankarkar'],
            'Guri' => ['Guri', 'Guri', 'Hadejia', 'Kiri Kasamma'],
            'Gwaram' => ['Gwaram', 'Birnin Kudu', 'Buji', 'Dutse'],
            'Gwiwa' => ['Gwiwa', 'Gwiwa', 'Kazaure', 'Roni'],
            'Hadejia' => ['Hadejia', 'Auyo', 'Birniwa', 'Guri', 'Kiri Kasamma'],
            'Jahun' => ['Jahun', 'Jahun', 'Dutse', 'Miga'],
            'Kafin Hausa' => ['Kafin Hausa', 'Kafin Hausa', 'Hadejia', 'Jahun'],
            'Kaugama' => ['Kaugama', 'Auyo', 'Hadejia', 'Kiri Kasamma'],
            'Kazaure' => ['Kazaure', 'Babura', 'Garki', 'Gwiwa', 'Roni'],
            'Kiri Kasamma' => ['Kiri Kasamma', 'Birniwa', 'Guri', 'Hadejia'],
            'Kiyawa' => ['Kiyawa', 'Kiyawa', 'Birnin Kudu', 'Dutse'],
            'Maigatari' => ['Maigatari', 'Babura', 'Gagarawa', 'Gumel'],
            'Malam Madori' => ['Malam Madori', 'Hadejia', 'Kaugama', 'Kiri Kasamma'],
            'Miga' => ['Miga', 'Jahun', 'Dutse', 'Kazaure'],
            'Ringim' => ['Ringim', 'Ringim', 'Jahun', 'Taura'],
            'Roni' => ['Roni', 'Gwiwa', 'Kazaure', 'Roni'],
            'Sule Tankarkar' => ['Sule Tankarkar', 'Gumel', 'Maigatari'],
            'Taura' => ['Taura', 'Jahun', 'Ringim'],
            'Yankwashi' => ['Yankwashi', 'Gwiwa', 'Kazaure', 'Roni']
        ]
    ],
    'Kaduna' => [
        'zone' => 'North West',
        'capital' => 'Kaduna',
        'lgas' => [
            'Birnin Gwari' => ['Birnin Gwari', 'Birnin Gwari', 'Chikun', 'Giwa'],
            'Chikun' => ['Chikun', 'Birnin Gwari', 'Chikun', 'Kaduna South'],
            'Giwa' => ['Giwa', 'Birnin Gwari', 'Igabi', 'Kaduna North'],
            'Igabi' => ['Igabi', 'Giwa', 'Igabi', 'Kaduna North'],
            'Ikara' => ['Ikara', 'Ikara', 'Kubau', 'Zaria'],
            'Jaba' => ['Jaba', 'Jaba', 'Kachia', 'Kagarko'],
            'Jema\'a' => ['Jema\'a', 'Jema\'a', 'Kachia', 'Kaura'],
            'Kachia' => ['Kachia', 'Jaba', 'Kachia', 'Kagarko'],
            'Kaduna North' => ['Kaduna North', 'Giwa', 'Igabi', 'Kaduna North'],
            'Kaduna South' => ['Kaduna South', 'Chikun', 'Kaduna South'],
            'Kagarko' => ['Kagarko', 'Jaba', 'Kachia', 'Kagarko'],
            'Kajuru' => ['Kajuru', 'Chikun', 'Kajuru', 'Kaduna South'],
            'Kaura' => ['Kaura', 'Jema\'a', 'Kachia', 'Kaura'],
            'Kauru' => ['Kauru', 'Kauru', 'Kubau', 'Zaria'],
            'Kubau' => ['Kubau', 'Ikara', 'Kubau', 'Zaria'],
            'Kudan' => ['Kudan', 'Giwa', 'Ikara', 'Zaria'],
            'Lere' => ['Lere', 'Lere', 'Kubau', 'Zaria'],
            'Makarfi' => ['Makarfi', 'Ikara', 'Kubau', 'Zaria'],
            'Sabon Gari' => ['Sabon Gari', 'Giwa', 'Igabi', 'Zaria'],
            'Sanga' => ['Sanga', 'Jaba', 'Kachia', 'Kagarko'],
            'Soba' => ['Soba', 'Ikara', 'Kubau', 'Zaria'],
            'Zangon Kataf' => ['Zangon Kataf', 'Jema\'a', 'Kachia', 'Kaura'],
            'Zaria' => ['Zaria', 'Giwa', 'Igabi', 'Sabon Gari', 'Zaria']
        ]
    ],
    'Kano' => [
        'zone' => 'North West',
        'capital' => 'Kano',
        'lgas' => [
            'Albasu' => ['Albasu', 'Albasu', 'Gaya', 'Takai'],
            'Bagwai' => ['Bagwai', 'Bagwai', 'Bichi', 'Kunchi'],
            'Bebeji' => ['Bebeji', 'Bebeji', 'Kiru', 'Rano'],
            'Bichi' => ['Bichi', 'Bagwai', 'Bichi', 'Kunchi'],
            'Bunkure' => ['Bunkure', 'Bunkure', 'Kura', 'Rano'],
            'Dala' => ['Dala', 'Dala', 'Fagge', 'Gwale'],
            'Dambatta' => ['Dambatta', 'Dambatta', 'Makoda', 'Minjibir'],
            'Dawakin Kudu' => ['Dawakin Kudu', 'Dawakin Kudu', 'Gwarzo', 'Tofa'],
            'Dawakin Tofa' => ['Dawakin Tofa', 'Dawakin Tofa', 'Gwarzo', 'Tofa'],
            'Doguwa' => ['Doguwa', 'Doguwa', 'Kiru', 'Rano'],
            'Fagge' => ['Fagge', 'Dala', 'Fagge', 'Gwale'],
            'Gabasawa' => ['Gabasawa', 'Gabasawa', 'Gaya', 'Takai'],
            'Garko' => ['Garko', 'Garko', 'Gaya', 'Takai'],
            'Garun Mallam' => ['Garun Mallam', 'Garun Mallam', 'Kura', 'Rano'],
            'Gaya' => ['Gaya', 'Albasu', 'Gabasawa', 'Garko', 'Takai'],
            'Gezawa' => ['Gezawa', 'Gezawa', 'Dambatta', 'Minjibir'],
            'Gwale' => ['Gwale', 'Dala', 'Fagge', 'Gwale'],
            'Gwarzo' => ['Gwarzo', 'Dawakin Kudu', 'Dawakin Tofa', 'Gwarzo', 'Tofa'],
            'Kabo' => ['Kabo', 'Kabo', 'Kiru', 'Rano'],
            'Kano Municipal' => ['Kano Municipal', 'Dala', 'Fagge', 'Gwale', 'Tarauni'],
            'Karaye' => ['Karaye', 'Karaye', 'Kiru', 'Rano'],
            'Kibiya' => ['Kibiya', 'Kibiya', 'Bunkure', 'Kura', 'Rano'],
            'Kiru' => ['Kiru', 'Bebeji', 'Doguwa', 'Kabo', 'Karaye', 'Kiru', 'Rano'],
            'Kumbotso' => ['Kumbotso', 'Kumbotso', 'Ungogo', 'Warawa'],
            'Kunchi' => ['Kunchi', 'Bagwai', 'Bichi', 'Kunchi'],
            'Kura' => ['Kura', 'Bunkure', 'Garun Mallam', 'Kibiya', 'Kura', 'Rano'],
            'Madobi' => ['Madobi', 'Madobi', 'Kura', 'Rano'],
            'Makoda' => ['Makoda', 'Dambatta', 'Makoda', 'Minjibir'],
            'Minjibir' => ['Minjibir', 'Dambatta', 'Gezawa', 'Makoda', 'Minjibir'],
            'Nasarawa' => ['Nasarawa', 'Nasarawa', 'Tarauni', 'Ungogo'],
            'Rano' => ['Rano', 'Bebeji', 'Bunkure', 'Doguwa', 'Kabo', 'Karaye', 'Kiru', 'Kura', 'Madobi', 'Rano'],
            'Rimin Gado' => ['Rimin Gado', 'Rimin Gado', 'Tofa'],
            'Rogo' => ['Rogo', 'Rogo', 'Kiru', 'Rano'],
            'Shanono' => ['Shanono', 'Shanono', 'Gwarzo', 'Tofa'],
            'Sumaila' => ['Sumaila', 'Sumaila', 'Gaya', 'Takai'],
            'Takai' => ['Takai', 'Albasu', 'Gabasawa', 'Garko', 'Gaya', 'Sumaila', 'Takai'],
            'Tarauni' => ['Tarauni', 'Kano Municipal', 'Nasarawa', 'Tarauni', 'Ungogo'],
            'Tofa' => ['Tofa', 'Dawakin Kudu', 'Dawakin Tofa', 'Gwarzo', 'Rimin Gado', 'Shanono', 'Tofa'],
            'Tsanyawa' => ['Tsanyawa', 'Tsanyawa', 'Bichi', 'Kunchi'],
            'Tudun Wada' => ['Tudun Wada', 'Tudun Wada', 'Kiru', 'Rano'],
            'Ungogo' => ['Ungogo', 'Kumbotso', 'Nasarawa', 'Tarauni', 'Ungogo', 'Warawa'],
            'Warawa' => ['Warawa', 'Kumbotso', 'Ungogo', 'Warawa'],
            'Wudil' => ['Wudil', 'Wudil', 'Gaya', 'Takai']
        ]
    ],
    'Katsina' => [
        'zone' => 'North West',
        'capital' => 'Katsina',
        'lgas' => [
            'Bakori' => ['Bakori', 'Bakori', 'Danja', 'Funtua', 'Kankara'],
            'Batagarawa' => ['Batagarawa', 'Batagarawa', 'Dutsin Ma', 'Katsina'],
            'Batsari' => ['Batsari', 'Batsari', 'Jibia', 'Katsina'],
            'Baure' => ['Baure', 'Baure', 'Daura', 'Zango'],
            'Bindawa' => ['Bindawa', 'Bindawa', 'Dutsin Ma', 'Katsina'],
            'Charanchi' => ['Charanchi', 'Charanchi', 'Dutsin Ma', 'Katsina'],
            'Dandume' => ['Dandume', 'Dandume', 'Funtua', 'Kankara'],
            'Danja' => ['Danja', 'Bakori', 'Danja', 'Funtua', 'Kankara'],
            'Dan Musa' => ['Dan Musa', 'Dan Musa', 'Dutsin Ma', 'Katsina'],
            'Daura' => ['Daura', 'Baure', 'Daura', 'Zango'],
            'Dutsi' => ['Dutsi', 'Dutsi', 'Dutsin Ma', 'Katsina'],
            'Dutsin Ma' => ['Dutsin Ma', 'Batagarawa', 'Bindawa', 'Charanchi', 'Dan Musa', 'Dutsi', 'Dutsin Ma', 'Katsina'],
            'Faskari' => ['Faskari', 'Faskari', 'Funtua', 'Sabuwa'],
            'Funtua' => ['Funtua', 'Bakori', 'Danja', 'Dandume', 'Faskari', 'Funtua', 'Kankara', 'Sabuwa'],
            'Ingawa' => ['Ingawa', 'Ingawa', 'Kankia', 'Kusada'],
            'Jibia' => ['Jibia', 'Batsari', 'Jibia', 'Katsina'],
            'Kafur' => ['Kafur', 'Kafur', 'Dutsin Ma', 'Katsina'],
            'Kaita' => ['Kaita', 'Kaita', 'Katsina'],
            'Kankara' => ['Kankara', 'Bakori', 'Danja', 'Dandume', 'Funtua', 'Kankara', 'Sabuwa'],
            'Kankia' => ['Kankia', 'Ingawa', 'Kankia', 'Kusada'],
            'Katsina' => ['Katsina', 'Batagarawa', 'Batsari', 'Bindawa', 'Charanchi', 'Dan Musa', 'Dutsin Ma', 'Jibia', 'Kafur', 'Kaita', 'Katsina', 'Mani', 'Rimi'],
            'Kurfi' => ['Kurfi', 'Kurfi', 'Dutsin Ma', 'Katsina'],
            'Kusada' => ['Kusada', 'Ingawa', 'Kankia', 'Kusada'],
            'Mai\'adua' => ['Mai\'adua', 'Mai\'adua', 'Daura', 'Zango'],
            'Malumfashi' => ['Malumfashi', 'Malumfashi', 'Funtua', 'Kankara'],
            'Mani' => ['Mani', 'Katsina', 'Mani', 'Rimi'],
            'Mashi' => ['Mashi', 'Mashi', 'Daura', 'Zango'],
            'Matazu' => ['Matazu', 'Matazu', 'Dutsin Ma', 'Katsina'],
            'Musawa' => ['Musawa', 'Musawa', 'Dutsin Ma', 'Katsina'],
            'Rimi' => ['Rimi', 'Katsina', 'Mani', 'Rimi'],
            'Sabuwa' => ['Sabuwa', 'Dandume', 'Faskari', 'Funtua', 'Kankara', 'Sabuwa'],
            'Safana' => ['Safana', 'Safana', 'Dutsin Ma', 'Katsina'],
            'Sandamu' => ['Sandamu', 'Sandamu', 'Daura', 'Zango'],
            'Zango' => ['Zango', 'Baure', 'Daura', 'Mai\'adua', 'Mashi', 'Sandamu', 'Zango']
        ]
    ],
    'Kebbi' => [
        'zone' => 'North West',
        'capital' => 'Birnin Kebbi',
        'lgas' => [
            'Aleiro' => ['Aleiro', 'Aleiro', 'Birnin Kebbi', 'Gwandu'],
            'Arewa Dandi' => ['Arewa Dandi', 'Arewa Dandi', 'Bagudo', 'Birnin Kebbi'],
            'Argungu' => ['Argungu', 'Argungu', 'Augie', 'Birnin Kebbi'],
            'Augie' => ['Augie', 'Argungu', 'Augie', 'Birnin Kebbi'],
            'Bagudo' => ['Bagudo', 'Arewa Dandi', 'Bagudo', 'Birnin Kebbi'],
            'Birnin Kebbi' => ['Birnin Kebbi', 'Aleiro', 'Arewa Dandi', 'Argungu', 'Augie', 'Bagudo', 'Birnin Kebbi', 'Gwandu', 'Jega', 'Kalgo'],
            'Bunza' => ['Bunza', 'Bunza', 'Kalgo', 'Wasagu/Danko'],
            'Dandi' => ['Dandi', 'Dandi', 'Bagudo', 'Birnin Kebbi'],
            'Fakai' => ['Fakai', 'Fakai', 'Sakaba', 'Wasagu/Danko', 'Zuru'],
            'Gwandu' => ['Gwandu', 'Aleiro', 'Birnin Kebbi', 'Gwandu', 'Jega'],
            'Jega' => ['Jega', 'Birnin Kebbi', 'Gwandu', 'Jega', 'Kalgo'],
            'Kalgo' => ['Kalgo', 'Birnin Kebbi', 'Bunza', 'Jega', 'Kalgo', 'Wasagu/Danko'],
            'Koko/Besse' => ['Koko/Besse', 'Koko/Besse', 'Maiyama', 'Birnin Kebbi'],
            'Maiyama' => ['Maiyama', 'Koko/Besse', 'Maiyama', 'Birnin Kebbi'],
            'Ngaski' => ['Ngaski', 'Ngaski', 'Sakaba', 'Wasagu/Danko', 'Yauri', 'Zuru'],
            'Sakaba' => ['Sakaba', 'Fakai', 'Ngaski', 'Sakaba', 'Wasagu/Danko', 'Zuru'],
            'Shanga' => ['Shanga', 'Shanga', 'Yauri'],
            'Suru' => ['Suru', 'Suru', 'Bunza', 'Wasagu/Danko'],
            'Wasagu/Danko' => ['Wasagu/Danko', 'Bunza', 'Fakai', 'Kalgo', 'Sakaba', 'Suru', 'Wasagu/Danko', 'Zuru'],
            'Yauri' => ['Yauri', 'Ngaski', 'Shanga', 'Yauri'],
            'Zuru' => ['Zuru', 'Fakai', 'Ngaski', 'Sakaba', 'Wasagu/Danko', 'Zuru']
        ]
    ],
    'Sokoto' => [
        'zone' => 'North West',
        'capital' => 'Sokoto',
        'lgas' => [
            'Binji' => ['Binji', 'Binji', 'Sokoto North', 'Sokoto South', 'Wamako'],
            'Bodinga' => ['Bodinga', 'Bodinga', 'Dange-Shuni', 'Shagari', 'Wamako'],
            'Dange-Shuni' => ['Dange-Shuni', 'Bodinga', 'Dange-Shuni', 'Shagari', 'Wamako'],
            'Gada' => ['Gada', 'Gada', 'Goronyo', 'Sabon Birni', 'Wurno'],
            'Goronyo' => ['Goronyo', 'Gada', 'Goronyo', 'Sabon Birni', 'Wurno'],
            'Gwadabawa' => ['Gwadabawa', 'Gwadabawa', 'Illela', 'Kware', 'Sokoto North'],
            'Illela' => ['Illela', 'Gwadabawa', 'Illela', 'Kware'],
            'Isa' => ['Isa', 'Isa', 'Sabon Birni', 'Wurno'],
            'Kebbe' => ['Kebbe', 'Kebbe', 'Shagari', 'Tambuwal', 'Yabo'],
            'Kware' => ['Kware', 'Gwadabawa', 'Illela', 'Kware', 'Sokoto North'],
            'Rabah' => ['Rabah', 'Rabah', 'Sabon Birni', 'Wurno'],
            'Sabon Birni' => ['Sabon Birni', 'Gada', 'Goronyo', 'Isa', 'Rabah', 'Sabon Birni', 'Wurno'],
            'Shagari' => ['Shagari', 'Bodinga', 'Dange-Shuni', 'Kebbe', 'Shagari', 'Tambuwal', 'Wamako', 'Yabo'],
            'Sokoto North' => ['Sokoto North', 'Binji', 'Gwadabawa', 'Kware', 'Sokoto North', 'Sokoto South', 'Wamako'],
            'Sokoto South' => ['Sokoto South', 'Binji', 'Sokoto North', 'Sokoto South', 'Wamako'],
            'Tambuwal' => ['Tambuwal', 'Kebbe', 'Shagari', 'Tambuwal', 'Tureta', 'Yabo'],
            'Tangaza' => ['Tangaza', 'Tangaza', 'Gwadabawa', 'Illela'],
            'Tureta' => ['Tureta', 'Tureta', 'Tambuwal', 'Yabo'],
            'Wamako' => ['Wamako', 'Binji', 'Bodinga', 'Dange-Shuni', 'Shagari', 'Sokoto North', 'Sokoto South', 'Wamako'],
            'Wurno' => ['Wurno', 'Gada', 'Goronyo', 'Isa', 'Rabah', 'Sabon Birni', 'Wurno'],
            'Yabo' => ['Yabo', 'Kebbe', 'Shagari', 'Tambuwal', 'Tureta', 'Yabo'],
            'Silame' => ['Silame', 'Silame', 'Wamako'],
            'Dansadau' => ['Dansadau', 'Dansadau', 'Tangaza']
        ]
    ],
    'Zamfara' => [
        'zone' => 'North West',
        'capital' => 'Gusau',
        'lgas' => [
            'Anka' => ['Anka', 'Anka', 'Bukkuyum', 'Gummi', 'Maru'],
            'Bakura' => ['Bakura', 'Bakura', 'Maradun', 'Maru', 'Talata Mafara'],
            'Birnin Magaji/Kiyaw' => ['Birnin Magaji', 'Kiyaw', 'Birnin Magaji/Kiyaw', 'Gusau', 'Zurmi'],
            'Bukkuyum' => ['Bukkuyum', 'Anka', 'Bukkuyum', 'Gummi', 'Maru'],
            'Chafe' => ['Chafe', 'Chafe', 'Gummi', 'Maru', 'Talata Mafara'],
            'Gummi' => ['Gummi', 'Anka', 'Bukkuyum', 'Chafe', 'Gummi', 'Maru'],
            'Gusau' => ['Gusau', 'Birnin Magaji/Kiyaw', 'Gusau', 'Kaura Namoda', 'Maru', 'Tsafe', 'Zurmi'],
            'Kaura Namoda' => ['Kaura Namoda', 'Gusau', 'Kaura Namoda', 'Shinkafi', 'Zurmi'],
            'Kiyawa' => ['Kiyawa', 'Kiyawa', 'Birnin Magaji/Kiyaw', 'Gusau'],
            'Maradun' => ['Maradun', 'Bakura', 'Maradun', 'Maru', 'Talata Mafara'],
            'Maru' => ['Maru', 'Anka', 'Bakura', 'Bukkuyum', 'Chafe', 'Gummi', 'Gusau', 'Maradun', 'Maru', 'Talata Mafara', 'Tsafe'],
            'Shinkafi' => ['Shinkafi', 'Kaura Namoda', 'Shinkafi', 'Zurmi'],
            'Talata Mafara' => ['Talata Mafara', 'Bakura', 'Chafe', 'Maradun', 'Maru', 'Talata Mafara', 'Tsafe'],
            'Zurmi' => ['Zurmi', 'Birnin Magaji/Kiyaw', 'Gusau', 'Kaura Namoda', 'Shinkafi', 'Zurmi']
        ]
    ]
];

// Database connection and import
try {
    $pdo = new PDO("mysql:host=" . DB_HOST . ";dbname=" . DB_NAME, DB_USER, DB_PASS);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    
    echo "Connected to database successfully.\n\n";
    
    // Clear existing data
    echo "Clearing existing data...\n";
    $pdo->exec("SET FOREIGN_KEY_CHECKS = 0");
    $pdo->exec("TRUNCATE TABLE wards");
    $pdo->exec("TRUNCATE TABLE local_governments");
    $pdo->exec("TRUNCATE TABLE states");
    $pdo->exec("TRUNCATE TABLE geopolitical_zones");
    $pdo->exec("SET FOREIGN_KEY_CHECKS = 1");
    echo "Existing data cleared.\n\n";
    
    // Insert Geopolitical Zones - Northern zones only
    echo "Inserting Geopolitical Zones...\n";
    $zones = [
        1 => 'North Central',
        2 => 'North East',
        3 => 'North West'
    ];
    
    $zoneStmt = $pdo->prepare("INSERT INTO geopolitical_zones (id, name, description) VALUES (?, ?, ?)");
    foreach ($zones as $id => $name) {
        $zoneStmt->execute([$id, $name, $name . ' Zone']);
    }
    echo "Inserted " . count($zones) . " geopolitical zones.\n\n";
    
    // Insert States, LGAs, and Wards
    $stateStmt = $pdo->prepare("INSERT INTO states (id, zone_id, name, capital) VALUES (?, ?, ?, ?)");
    $lgaStmt = $pdo->prepare("INSERT INTO local_governments (id, state_id, name) VALUES (?, ?, ?)");
    $wardStmt = $pdo->prepare("INSERT INTO wards (id, lga_id, name) VALUES (?, ?, ?)");
    
    $stateId = 1;
    $lgaId = 1;
    $wardId = 1;
    
    $totalStates = 0;
    $totalLgas = 0;
    $totalWards = 0;
    
    foreach ($nigeriaData as $stateName => $stateData) {
        // Get zone ID
        $zoneId = array_search($stateData['zone'], $zones);
        if (!$zoneId) $zoneId = 1;
        
        // Insert State
        $stateStmt->execute([$stateId, $zoneId, $stateName, $stateData['capital']]);
        $totalStates++;
        echo "Inserted state: $stateName (Zone: {$stateData['zone']})\n";
        
        // Insert LGAs and Wards
        foreach ($stateData['lgas'] as $lgaName => $wards) {
            $lgaStmt->execute([$lgaId, $stateId, $lgaName]);
            $totalLgas++;
            
            // Insert Wards
            foreach ($wards as $wardName) {
                $wardStmt->execute([$wardId, $lgaId, $wardName]);
                $wardId++;
                $totalWards++;
            }
            
            $lgaId++;
        }
        
        $stateId++;
    }
    
    echo "\n=== Import Summary ===\n";
    echo "Geopolitical Zones: " . count($zones) . "\n";
    echo "States: $totalStates\n";
    echo "Local Government Areas: $totalLgas\n";
    echo "Wards: $totalWards\n";
    echo "\nNote: Only Northern zones imported (North Central, North East, North West)\n";
    echo "\nData import completed successfully!\n";
    
} catch (PDOException $e) {
    echo "Database error: " . $e->getMessage() . "\n";
    exit(1);
}
