<?php
/**
 * Import Complete Nigerian Geopolitical Data - Northern Zones Only
 * Zones: North Central, North East, North West
 */

echo "<h2>Importing Northern Nigerian Data</h2>";

$conn = new mysqli("localhost", "root", "", "project_tracker");
if ($conn->connect_error) {
    $conn = new mysqli("localhost:3307", "root", "", "project_tracker");
}
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

echo "<p>Connected to database!</p>";

// Clear data
$conn->query("DELETE FROM wards");
$conn->query("DELETE FROM local_governments");
$conn->query("DELETE FROM states");
$conn->query("DELETE FROM geopolitical_zones");
echo "<p>Cleared old data.</p>";

// Insert zones - Northern zones only
$zones = [
    [1, 'North Central', 'North Central Nigeria including FCT'],
    [2, 'North East', 'North East Nigeria'],
    [3, 'North West', 'North West Nigeria']
];

$stmt = $conn->prepare("INSERT INTO geopolitical_zones (id, name, description) VALUES (?, ?, ?)");
foreach ($zones as $z) {
    $stmt->bind_param("iss", $z[0], $z[1], $z[2]);
    $stmt->execute();
}
echo "<p>Inserted " . count($zones) . " zones.</p>";

// Insert states with zone_id - Northern states only
$states = [
    // Zone 1 - North Central (7 states)
    [1, 'Benue', 'Makurdi'],
    [1, 'Kogi', 'Okene'],
    [1, 'Kwara', 'Ilorin'],
    [1, 'Nasarawa', 'Lafia'],
    [1, 'Niger', 'Minna'],
    [1, 'Plateau', 'Jos'],
    [1, 'Federal Capital Territory', 'Abuja'],
    // Zone 2 - North East (6 states)
    [2, 'Adamawa', 'Yola'],
    [2, 'Bauchi', 'Bauchi'],
    [2, 'Borno', 'Maiduguri'],
    [2, 'Gombe', 'Gombe'],
    [2, 'Taraba', 'Jalingo'],
    [2, 'Yobe', 'Damaturu'],
    // Zone 3 - North West (7 states)
    [3, 'Jigawa', 'Dutse'],
    [3, 'Kaduna', 'Kaduna'],
    [3, 'Kano', 'Kano'],
    [3, 'Katsina', 'Katsina'],
    [3, 'Kebbi', 'Birnin Kebbi'],
    [3, 'Sokoto', 'Sokoto'],
    [3, 'Zamfara', 'Gusau']
];

$stmt = $conn->prepare("INSERT INTO states (zone_id, name, capital) VALUES (?, ?, ?)");
foreach ($states as $s) {
    $stmt->bind_param("iss", $s[0], $s[1], $s[2]);
    $stmt->execute();
}
echo "<p>Inserted " . count($states) . " states.</p>";

// Get state IDs
$stateIds = [];
$res = $conn->query("SELECT id, name FROM states");
while ($row = $res->fetch_assoc()) {
    $stateIds[$row['name']] = $row['id'];
}
echo "<p>Found " . count($stateIds) . " state IDs.</p>";

// LGAs - Northern states only
$lgas = [
    // Benue (23 LGAs)
    ['Benue', 'Ado'], ['Benue', 'Agatu'], ['Benue', 'Apa'], ['Benue', 'Buruku'],
    ['Benue', 'Gboko'], ['Benue', 'Guma'], ['Benue', 'Gwer East'], ['Benue', 'Gwer West'],
    ['Benue', 'Katsina-Ala'], ['Benue', 'Konshisha'], ['Benue', 'Kwande'], ['Benue', 'Logo'],
    ['Benue', 'Makurdi'], ['Benue', 'Obi'], ['Benue', 'Ogbadibo'], ['Benue', 'Oju'],
    ['Benue', 'Okpokwu'], ['Benue', 'Otukpo'], ['Benue', 'Tarka'], ['Benue', 'Ukum'],
    ['Benue', 'Ushongo'], ['Benue', 'Vandeikya'],
    // Kogi (21 LGAs)
    ['Kogi', 'Adavi'], ['Kogi', 'Ajaokuta'], ['Kogi', 'Ankpa'], ['Kogi', 'Bassa'],
    ['Kogi', 'Dekina'], ['Kogi', 'Ibaji'], ['Kogi', 'Idah'],
    ['Kogi', 'Igalamela-Odolu'], ['Kogi', 'Ijumu'], ['Kogi', 'Kabba-Bunu'],
    ['Kogi', 'Kogi'], ['Kogi', 'Lokoja'], ['Kogi', 'Mopa-Muro'], ['Kogi', 'Ofu'],
    ['Kogi', 'Ogori-Magongo'], ['Kogi', 'Okehi'], ['Kogi', 'Okene'],
    ['Kogi', 'Olamaboro'], ['Kogi', 'Omala'], ['Kogi', 'Yagba East'],
    ['Kogi', 'Yagba West'],
    // Kwara (16 LGAs)
    ['Kwara', 'Asa'], ['Kwara', 'Baruten'], ['Kwara', 'Edu'], ['Kwara', 'Ekiti'],
    ['Kwara', 'Ifelodun'], ['Kwara', 'Ilorin East'], ['Kwara', 'Ilorin South'],
    ['Kwara', 'Ilorin West'], ['Kwara', 'Irepodun'], ['Kwara', 'Isin'],
    ['Kwara', 'Kaiama'], ['Kwara', 'Moro'], ['Kwara', 'Offa'],
    ['Kwara', 'Oke-Ero'], ['Kwara', 'Oyun'], ['Kwara', 'Pategi'],
    // Nasarawa (13 LGAs)
    ['Nasarawa', 'Awe'], ['Nasarawa', 'Doma'], ['Nasarawa', 'Karu'],
    ['Nasarawa', 'Keana'], ['Nasarawa', 'Keffi'], ['Nasarawa', 'Kokona'],
    ['Nasarawa', 'Lafia'], ['Nasarawa', 'Nasarawa'], ['Nasarawa', 'Nasarawa Egon'],
    ['Nasarawa', 'Obi'], ['Nasarawa', 'Toto'], ['Nasarawa', 'Wamba'],
    // Niger (25 LGAs)
    ['Niger', 'Agaie'], ['Niger', 'Agwara'], ['Niger', 'Bida'], ['Niger', 'Borgu'],
    ['Niger', 'Bosso'], ['Niger', 'Chanchaga'], ['Niger', 'Edati'], ['Niger', 'Gbako'],
    ['Niger', 'Gurara'], ['Niger', 'Katcha'], ['Niger', 'Kontagora'],
    ['Niger', 'Lapai'], ['Niger', 'Lavun'], ['Niger', 'Magama'], ['Niger', 'Mariga'],
    ['Niger', 'Mashegu'], ['Niger', 'Mokwa'], ['Niger', 'Moya'], ['Niger', 'Paikoro'],
    ['Niger', 'Rafi'], ['Niger', 'Rijau'], ['Niger', 'Shiroro'], ['Niger', 'Suleja'],
    ['Niger', 'Tafa'], ['Niger', 'Wushishi'],
    // Plateau (17 LGAs)
    ['Plateau', 'Bokkos'], ['Plateau', 'Jos East'], ['Plateau', 'Jos North'],
    ['Plateau', 'Jos South'], ['Plateau', 'Kanam'], ['Plateau', 'Kanke'],
    ['Plateau', 'Langtang North'], ['Plateau', 'Langtang South'],
    ['Plateau', 'Mangu'], ['Plateau', 'Mikang'], ['Plateau', 'Pankshin'],
    ['Plateau', 'Quaan Pan'], ['Plateau', 'Riyom'], ['Plateau', 'Shendam'],
    ['Plateau', 'Wase'], ['Plateau', 'Barkin Ladi'], ['Plateau', 'Bassa'],
    // FCT (6 Area Councils)
    ['Federal Capital Territory', 'Abaji'], ['Federal Capital Territory', 'Abuja Municipal'],
    ['Federal Capital Territory', 'Bwari'], ['Federal Capital Territory', 'Gwagwalada'],
    ['Federal Capital Territory', 'Kuje'], ['Federal Capital Territory', 'Kwali'],
    // Adamawa (21 LGAs)
    ['Adamawa', 'Askira-Uba'], ['Adamawa', 'Demsa'], ['Adamawa', 'Fufore'],
    ['Adamawa', 'Ganye'], ['Adamawa', 'Gombi'], ['Adamawa', 'Guyuk'],
    ['Adamawa', 'Hong'], ['Adamawa', 'Jada'], ['Adamawa', 'Lamurde'], ['Adamawa', 'Maiha'],
    ['Adamawa', 'Michika'], ['Adamawa', 'Mubi North'], ['Adamawa', 'Mubi South'],
    ['Adamawa', 'Numan'], ['Adamawa', 'Shelleng'], ['Adamawa', 'Song'], ['Adamawa', 'Toungo'],
    ['Adamawa', 'Yola South'], ['Adamawa', 'Yola North'], ['Adamawa', 'Girei'],
    // Bauchi (20 LGAs)
    ['Bauchi', 'Alkaleri'], ['Bauchi', 'Bauchi'], ['Bauchi', 'Bogoro'], ['Bauchi', 'Damban'],
    ['Bauchi', 'Dass'], ['Bauchi', 'Gamawa'], ['Bauchi', 'Ganjuwa'], ['Bauchi', 'Giade'],
    ['Bauchi', 'Itas-Gadau'], ['Bauchi', 'Jamaare'], ['Bauchi', 'Katagum'], ['Bauchi', 'Kirfi'],
    ['Bauchi', 'Misau'], ['Bauchi', 'Ningi'], ['Bauchi', 'Shira'], ['Bauchi', 'Tafawa Balewa'],
    ['Bauchi', 'Toro'], ['Bauchi', 'Warji'], ['Bauchi', 'Zaki'],
    // Borno (27 LGAs)
    ['Borno', 'Abadam'], ['Borno', 'Askira-Uba'], ['Borno', 'Bama'], ['Borno', 'Bayo'],
    ['Borno', 'Biu'], ['Borno', 'Chibok'], ['Borno', 'Damboa'], ['Borno', 'Dikwa'],
    ['Borno', 'Gubio'], ['Borno', 'Guzamala'], ['Borno', 'Gwoza'], ['Borno', 'Hawul'],
    ['Borno', 'Jere'], ['Borno', 'Kaga'], ['Borno', 'Kala-Balge'], ['Borno', 'Konduga'],
    ['Borno', 'Kukawa'], ['Borno', 'Kwaya Kusar'], ['Borno', 'Mafa'], ['Borno', 'Magumeri'],
    ['Borno', 'Maiduguri'], ['Borno', 'Marte'], ['Borno', 'Mobbar'], ['Borno', 'Monguno'],
    ['Borno', 'Ngala'], ['Borno', 'Nganzai'], ['Borno', 'Shani'],
    // Gombe (11 LGAs)
    ['Gombe', 'Akko'], ['Gombe', 'Balanga'], ['Gombe', 'Billiri'], ['Gombe', 'Dukku'],
    ['Gombe', 'Funakaye'], ['Gombe', 'Gombe'], ['Gombe', 'Kaltungo'], ['Gombe', 'Kwami'],
    ['Gombe', 'Nafada'], ['Gombe', 'Shongom'], ['Gombe', 'Yamaltu-Deba'],
    // Taraba (16 LGAs)
    ['Taraba', 'Ardo Kola'], ['Taraba', 'Bali'], ['Taraba', 'Donga'],
    ['Taraba', 'Gashaka'], ['Taraba', 'Gassol'], ['Taraba', 'Ibi'],
    ['Taraba', 'Jalingo'], ['Taraba', 'Karin'], ['Taraba', 'Kurfi'],
    ['Taraba', 'Lau'], ['Taraba', 'Sardauna'], ['Taraba', 'Takum'],
    ['Taraba', 'Ussa'], ['Taraba', 'Wukari'], ['Taraba', 'Yorro'],
    ['Taraba', 'Zing'],
    // Yobe (17 LGAs)
    ['Yobe', 'Barde'], ['Yobe', 'Bursari'], ['Yobe', 'Damaturu'],
    ['Yobe', 'Fune'], ['Yobe', 'Geidam'], ['Yobe', 'Gujba'],
    ['Yobe', 'Gulani'], ['Yobe', 'Jakusko'], ['Yobe', 'Karasuwa'],
    ['Yobe', 'Machina'], ['Yobe', 'Nangere'], ['Yobe', 'Nguru'],
    ['Yobe', 'Potiskum'], ['Yobe', 'Tarmuwa'], ['Yobe', 'Yunusari'],
    ['Yobe', 'Yusufari'],
    // Jigawa (27 LGAs)
    ['Jigawa', 'Auyo'], ['Jigawa', 'Babura'], ['Jigawa', 'Birniwa'],
    ['Jigawa', 'Birnin Kudu'], ['Jigawa', 'Buji'], ['Jigawa', 'Dutse'],
    ['Jigawa', 'Gagarawa'], ['Jigawa', 'Garki'], ['Jigawa', 'Gumel'],
    ['Jigawa', 'Guri'], ['Jigawa', 'Gwaram'], ['Jigawa', 'Gwiwa'],
    ['Jigawa', 'Hadejia'], ['Jigawa', 'Jahun'], ['Jigawa', 'Kafin Hausa'],
    ['Jigawa', 'Kaugama'], ['Jigawa', 'Kazaure'], ['Jigawa', 'Kiri Kasamma'],
    ['Jigawa', 'Kiyawa'], ['Jigawa', 'Kunchi'], ['Jigawa', 'Maigatari'],
    ['Jigawa', 'Malam Madori'], ['Jigawa', 'Miga'], ['Jigawa', 'Ringim'],
    ['Jigawa', 'Roni'], ['Jigawa', 'Sule-Tankarkar'], ['Jigawa', 'Yankwashi'],
    // Kaduna (23 LGAs)
    ['Kaduna', 'Birnin Gwari'], ['Kaduna', 'Chikun'], ['Kaduna', 'Giwa'],
    ['Kaduna', 'Igabi'], ['Kaduna', 'Ikara'], ['Kaduna', 'Jaba'], ['Kaduna', 'Jemaa'],
    ['Kaduna', 'Kachia'], ['Kaduna', 'Kaduna North'], ['Kaduna', 'Kaduna South'],
    ['Kaduna', 'Kagarko'], ['Kaduna', 'Kajuru'], ['Kaduna', 'Kaura'], ['Kaduna', 'Kauru'],
    ['Kaduna', 'Kudan'], ['Kaduna', 'Lere'], ['Kaduna', 'Makarfi'],
    ['Kaduna', 'Sabon Gari'], ['Kaduna', 'Sanga'], ['Kaduna', 'Soba'],
    ['Kaduna', 'Zangon Kataf'], ['Kaduna', 'Zaria'],
    // Kano (44 LGAs)
    ['Kano', 'Albasu'], ['Kano', 'Bagwai'], ['Kano', 'Bebeji'], ['Kano', 'Bichi'],
    ['Kano', 'Bunkure'], ['Kano', 'Dala'], ['Kano', 'Dambatta'],
    ['Kano', 'Dawakin Kudu'], ['Kano', 'Dawakin Tofa'], ['Kano', 'Doguwa'],
    ['Kano', 'Fagge'], ['Kano', 'Gabasawa'], ['Kano', 'Garko'], ['Kano', 'Garun Mallam'],
    ['Kano', 'Gaya'], ['Kano', 'Gezawa'], ['Kano', 'Gwale'], ['Kano', 'Gwarzo'],
    ['Kano', 'Kabo'], ['Kano', 'Kano Municipal'], ['Kano', 'Karaye'], ['Kano', 'Kibiya'],
    ['Kano', 'Kiru'], ['Kano', 'Kumbotso'], ['Kano', 'Kunchi'], ['Kano', 'Kura'],
    ['Kano', 'Madobi'], ['Kano', 'Makoda'], ['Kano', 'Minjibir'], ['Kano', 'Nasarawa'],
    ['Kano', 'Rano'], ['Kano', 'Rimin Gado'], ['Kano', 'Rogo'], ['Kano', 'Shanono'],
    ['Kano', 'Sumaila'], ['Kano', 'Takai'], ['Kano', 'Tarauni'], ['Kano', 'Tofa'],
    ['Kano', 'Tsanyawa'], ['Kano', 'Tudun Wada'], ['Kano', 'Ungogo'], ['Kano', 'Warawa'],
    ['Kano', 'Wudil'],
    // Katsina (34 LGAs)
    ['Katsina', 'Bakori'], ['Katsina', 'Batagarawa'], ['Katsina', 'Batsari'],
    ['Katsina', 'Baure'], ['Katsina', 'Bindawa'], ['Katsina', 'Charanchi'],
    ['Katsina', 'Dandume'], ['Katsina', 'Danja'], ['Katsina', 'Dan Musa'],
    ['Katsina', 'Daura'], ['Katsina', 'Dutsi'], ['Katsina', 'Dutsin Ma'],
    ['Katsina', 'Faskari'], ['Katsina', 'Funtua'], ['Katsina', 'Ingawa'],
    ['Katsina', 'Jibia'], ['Katsina', 'Kafur'], ['Katsina', 'Kaita'],
    ['Katsina', 'Kankara'], ['Katsina', 'Kankia'], ['Katsina', 'Katsina'],
    ['Katsina', 'Kurfi'], ['Katsina', 'Kusada'], ['Katsina', 'Maiadua'],
    ['Katsina', 'Malumfashi'], ['Katsina', 'Mani'], ['Katsina', 'Mashi'],
    ['Katsina', 'Matazu'], ['Katsina', 'Musawa'], ['Katsina', 'Rimi'],
    ['Katsina', 'Sabuwa'], ['Katsina', 'Safana'], ['Katsina', 'Sandamu'],
    ['Katsina', 'Zango'],
    // Kebbi (21 LGAs)
    ['Kebbi', 'Aleiro'], ['Kebbi', 'Arewa Dandi'], ['Kebbi', 'Argungu'],
    ['Kebbi', 'Augie'], ['Kebbi', 'Bagudo'], ['Kebbi', 'Birnin Kebbi'],
    ['Kebbi', 'Bunza'], ['Kebbi', 'Dandi'], ['Kebbi', 'Fakai'],
    ['Kebbi', 'Gwandu'], ['Kebbi', 'Jega'], ['Kebbi', 'Kalgo'],
    ['Kebbi', 'Koko-Besse'], ['Kebbi', 'Maiyama'], ['Kebbi', 'Ngaski'],
    ['Kebbi', 'Sakaba'], ['Kebbi', 'Shanga'], ['Kebbi', 'Suru'],
    ['Kebbi', 'Wasagu-Danko'], ['Kebbi', 'Yauri'], ['Kebbi', 'Zuru'],
    // Sokoto (23 LGAs)
    ['Sokoto', 'Binji'], ['Sokoto', 'Bodinga'], ['Sokoto', 'Dange-Shuni'],
    ['Sokoto', 'Gada'], ['Sokoto', 'Goronyo'], ['Sokoto', 'Gwadabawa'],
    ['Sokoto', 'Illela'], ['Sokoto', 'Isa'], ['Sokoto', 'Kebbe'],
    ['Sokoto', 'Kware'], ['Sokoto', 'Rabah'], ['Sokoto', 'Sabon Birni'],
    ['Sokoto', 'Shagari'], ['Sokoto', 'Sokoto North'], ['Sokoto', 'Sokoto South'],
    ['Sokoto', 'Tambuwal'], ['Sokoto', 'Tangaza'], ['Sokoto', 'Tureta'],
    ['Sokoto', 'Wamako'], ['Sokoto', 'Wurno'], ['Sokoto', 'Yabo'],
    ['Sokoto', 'Silame'], ['Sokoto', 'Dansage'],
    // Zamfara (14 LGAs)
    ['Zamfara', 'Anka'], ['Zamfara', 'Bakura'], ['Zamfara', 'Birnin Magaji-Kiyaw'],
    ['Zamfara', 'Bukkuyum'], ['Zamfara', 'Chafe'], ['Zamfara', 'Gummi'],
    ['Zamfara', 'Gusau'], ['Zamfara', 'Kaura Namoda'], ['Zamfara', 'Kiyawa'],
    ['Zamfara', 'Maradun'], ['Zamfara', 'Maru'], ['Zamfara', 'Shinkafi'],
    ['Zamfara', 'Talata Mafara'], ['Zamfara', 'Zurmi']
];

$lgaCount = 0;
$stmt = $conn->prepare("INSERT INTO local_governments (state_id, name) VALUES (?, ?)");
foreach ($lgas as $lga) {
    if (isset($stateIds[$lga[0]])) {
        $stmt->bind_param("is", $stateIds[$lga[0]], $lga[1]);
        $stmt->execute();
        $lgaCount++;
    }
}
echo "<p>Inserted $lgaCount LGAs.</p>";

// Get LGA IDs
$lgaIds = [];
$res = $conn->query("SELECT id, name, state_id FROM local_governments");
while ($row = $res->fetch_assoc()) {
    $key = $row['name'] . '_' . $row['state_id'];
    $lgaIds[$key] = $row['id'];
}
echo "<p>Found " . count($lgaIds) . " LGA IDs.</p>";

// Insert at least 1 ward per LGA
$wardCount = 0;
$stmt = $conn->prepare("INSERT INTO wards (lga_id, name) VALUES (?, ?)");
$res = $conn->query("SELECT id, name, state_id FROM local_governments");
while ($row = $res->fetch_assoc()) {
    $stmt->bind_param("is", $row['id'], $row['name']);
    $stmt->execute();
    $wardCount++;
}
echo "<p>Inserted $wardCount wards (1 per LGA).</p>";

// Summary
echo "<hr><h3>Import Complete!</h3>";
$zones = $conn->query("SELECT COUNT(*) as cnt FROM geopolitical_zones")->fetch_assoc()['cnt'];
$states = $conn->query("SELECT COUNT(*) as cnt FROM states")->fetch_assoc()['cnt'];
$lgas = $conn->query("SELECT COUNT(*) as cnt FROM local_governments")->fetch_assoc()['cnt'];
$wards = $conn->query("SELECT COUNT(*) as cnt FROM wards")->fetch_assoc()['cnt'];
echo "<ul><li>Zones: $zones</li><li>States: $states</li><li>LGAs: $lgas</li><li>Wards: $wards</li></ul>";
echo "<p><strong>Note:</strong> Only Northern zones imported (North Central, North East, North West)</p>";
echo "<a href='auth/login.php'>Go to Login</a>";
