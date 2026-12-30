class Player {
    constructor(_name = "", _hash = "", _rank = "", _isGoalkeeper = false, _hasAvatar = false) {
        name = _name;
		hash = _hash;
		rank = _rank;
		isGoalkeeper = _isGoalkeeper;
		hasAvatar = _hasAvatar;
    }

	name = "";
	hash = "";
	rank = "";
	isGoalkeeper = false;
	hasAvatar = false;
};

class Move {
    constructor(_name = "", _hash = "", _rank = "") {
        name = _name;
		hash = _hash;
		rank = _rank;
    }

	name = "";
	hash = "";
	rank = "";
};

playersGalaxy <- [
	Player("Terry Archibald", "para_cp0895", "S", true, false),
	Player("Trina Verdure", "para_cp0896", "S", false, false),
	Player("Keenan Sharpe", "para_cp0897", "S", false, false),
	Player("Zippy Lerner", "para_cp0898", "S", false, false),
	Player("Frank Foreman", "para_cp0899", "S", false, false),
	Player("Buddy Fury", "para_cp0900", "S", false, false),
	Player("Cherise Blosson", "para_cp0901", "S", false, false),
	//Player("Falco Flashman", "para_cp0902", "A", false, false),
	Player("Zack Avalon", "para_cp0903", "S", false, false),
	//Player("Victor Blade", "para_cp0904", "A", false, false),
	Player("Impostor de Victor", "para_cp0905", "A", false, true),
	Player("Falco Flashman", "para_cp0906", "A", false, false),
	Player("Skie Blue", "para_cp0907", "A", false, false),
	Player("Glacia Vessal", "para_cp0908", "A", false, false),
	Player("Katra Paige ", "para_cp0909", "S", false, false),
	Player("Lalaya Obies ", "para_cp0910", "S", false, false),
	Player("Nam Do-Hyeon", "para_cp0911", "D", true, false),
	Player("Choi Sin-Jae", "para_cp0912", "C", false, false),
	Player("Bae Jeong-Ho", "para_cp0913", "D", false, false),
	Player("Seo Yeong-Jin", "para_cp0914", "D", false, false),
	Player("Sin Woo-Jin", "para_cp0915", "D", false, false),
	Player("Yang Geon-Woo", "para_cp0916", "D", false, false),
	Player("Song Ji-Hoon", "para_cp0917", "B", false, false),
	Player("Byeon Min-Seo", "para_cp0918", "E", false, false),
	Player("Sim So-Yeon", "para_cp0919", "A", false, false),
	Player("Chung-Yun Lee", "para_cp0920", "S", false, false),
	Player("Hwang Jun-Ho", "para_cp0921", "D", false, false),
	Player("Jude Gordon", "para_cp0922", "D", false, false),
	Player("Owen Easter", "para_cp0923", "E", false, false),
	Player("Hall Ailes", "para_cp0924", "E", false, false),
	Player("Herman Beaumont", "para_cp0925", "C", false, false),
	Player("Clam Childs", "para_cp0926", "C", false, false),
	Player("Squid White", "para_cp0927", "C", false, false),
	Player("Marsha Ark", "para_cp0928", "C", false, false),
	Player("Cole LaRuze", "para_cp0929", "S", false, false),
	Player("Amanda Turner", "para_cp0930", "C", false, false),
	Player("Rob Stark", "para_cp0931", "B", false, false),
	Player("Octa Pasun", "para_cp0932", "C", false, false),
	Player("Sultan Karam", "para_cp0933", "C", false, false),
	Player("Shakir Zahar", "para_cp0934", "D", false, false),
	Player("Assad Gais", "para_cp0935", "C", false, false),
	Player("Batal Majid", "para_cp0936", "D", false, false),
	Player("Kamil Sadid", "para_cp0937", "C", false, false),
	Player("Khalil Utbah", "para_cp0938", "C", false, false),
	Player("Nazim Nizar", "para_cp0939", "E", false, false),
	Player("Tamir Nasr", "para_cp0940", "A", false, false),
	Player("Rashid Haqim", "para_cp0941", "D", false, false),
	Player("Said Ashraf", "para_cp0942", "S", false, false),
	Player("Kasim Bador", "para_cp0943", "E", false, false),
	Player("Udom Keawchay", "para_cp0944", "B", false, false),
	Player("Yam Boapan", "para_cp0945", "C", false, false),
	Player("Napa Ladam", "para_cp0946", "S", false, false),
	Player("Nadech Sirilak", "para_cp0947", "C", false, false),
	Player("Sarana Kukri", "para_cp0948", "D", false, false),
	Player("Sarit Charat", "para_cp0949", "B", false, false),
	Player("Nawat Lam", "para_cp0950", "D", false, false),
	Player("Mei Chapati", "para_cp0951", "C", false, false),
	Player("Bark Sepakro", "para_cp0952", "B", false, false),
	Player("Kaolan Sagot", "para_cp0953", "C", false, false),
	Player("Thanakorn Jaa", "para_cp0954", "C", false, false),
	Player("Alexei Karnov", "para_cp0955", "D", false, false),
	Player("Sergei Chernov", "para_cp0956", "C", false, false),
	Player("Mitya Eremin", "para_cp0957", "A", false, false),
	Player("Yuri Averin", "para_cp0958", "B", false, false),
	Player("Gennady Golbakh", "para_cp0959", "D", false, false),
	Player("Rolan Lazarev", "para_cp0960", "A", false, false),
	Player("Ruslan Kasimov", "para_cp0961", "D", false, false),
	Player("Aaron Gachinsky", "para_cp0962", "C", false, false),
	Player("Maxim Adrov", "para_cp0963", "C", false, false),
	Player("Dmitri Sobirov", "para_cp0964", "S", false, false),
	Player("Zaur Melekh", "para_cp0965", "B", false, false),
	Player("Badai Jaran", "para_cp0966", "B", false, false),
	Player("Gobira Mongo", "para_cp0967", "B", false, false),
	Player("Duff Natter", "para_cp0968", "B", false, false),
	Player("Regi Stunin", "para_cp0969", "B", false, false),
	Player("Takla Markar", "para_cp0970", "B", false, false),
	Player("Namiba Mibu", "para_cp0971", "B", false, false),
	Player("K'aran Uogu", "para_cp0972", "S", false, false),
	Player("Gara Haliza", "para_cp0973", "B", false, false),
	Player("Zaba Harler", "para_cp0974", "B", false, false),
	Player("Shar Kiiya", "para_cp0975", "B", false, false),
	Player("Akka Tamal", "para_cp0976", "B", false, false),
	Player("Ogar Circes", "para_cp0977", "S", false, false),
	Player("Van Tareru", "para_cp0978", "A", false, false),
	Player("Ness Biicha", "para_cp0979", "D", false, false),
	Player("Garira Zabu", "para_cp0980", "C", false, false),
	Player("Urumi Chapupu", "para_cp0981", "A", false, false),
	Player("Plink Powai", "para_cp0982", "S", false, false),
	Player("Kapis Tamal", "para_cp0983", "A", false, false),
	Player("Sarama Salasa", "para_cp0984", "C", false, false),
	Player("Chulka Potta", "para_cp0985", "C", false, false),
	Player("Batul Dobo", "para_cp0986", "A", false, false),
	Player("Sevan Basha", "para_cp0987", "B", false, false),
	Player("Valha Poropo", "para_cp0988", "C", false, false),
	Player("Rondula Flehl", "para_cp0989", "S", false, false),
	Player("Aoba Gyr", "para_cp0990", "S", true, false),
	Player("Mayon Creste", "para_cp0991", "C", false, false),
	Player("Merapir Secreta", "para_cp0992", "E", false, false),
	Player("Misty Owl", "para_cp0993", "D", false, false),
	Player("Nevado Condarm", "para_cp0994", "D", false, false),
	Player("Etuna Holk", "para_cp0995", "D", false, false),
	Player("Promo Shoebill", "para_cp0996", "D", false, false),
	Player("Kotopak Gerigar", "para_cp0997", "B", false, false),
	Player("Ves Horne", "para_cp0998", "B", false, false),
	Player("Taru Parakee", "para_cp0999", "E", false, false),
	Player("Niira Pheasun", "para_cp1000", "A", false, false),
	Player("Bala Gasgula", "para_cp1543", "S", false, false),
	Player("Longa Kamicula", "para_cp1544", "A", false, false),
	Player("Drone Naboon", "para_cp1545", "B", false, false),
	Player("Moth Gar", "para_cp1546", "C", false, false),
	Player("Antwa Arry", "para_cp1547", "C", false, false),
	Player("Tis Kahma", "para_cp1548", "E", false, false),
	Player("Putterf Chocho", "para_cp1549", "B", false, false),
	Player("Hornet Harcha", "para_cp1550", "A", false, false),
	Player("Hopper Bata", "para_cp1551", "B", false, false),
	Player("Stag Kwatta", "para_cp1552", "S", false, false),
	Player("Banda Crix", "para_cp1553", "S", false, false),
	Player("Locus Inagus", "para_cp1554", "A", false, false),
	Player("Ruger Baran", "para_cp1555", "S", false, false),
	Player("Gandares Baran", "para_cp1556", "S", false, false),
	Player("Banda Crix Jr.", "para_cp1557", "A", false, false),
	Player("Hombre Sombra 1", "para_cp1558", "E", false, false),
	Player("Hombre Sombra 2", "para_cp1559", "E", false, false),
	Player("Hombre Sombra 3", "para_cp1560", "E", false, false),
	Player("Hombre Sombra 4", "para_cp1561", "E", false, false),
	Player("Hombre Sombra 5", "para_cp1562", "E", false, false),
	Player("Hombre Sombra 6", "para_cp1563", "E", false, false),
	Player("Hombre Sombra 7", "para_cp1564", "E", false, false),
	Player("Hombre Sombra 8", "para_cp1565", "E", false, false),
	Player("Hombre Sombra 9", "para_cp1566", "E", false, false),
	Player("Hombre Sombra 10", "para_cp1567", "E", false, false),
	Player("Hombre Sombra 11", "para_cp1568", "E", false, false),
	Player("Argo Burgess", "para_cp1569", "A", false, false),
	Player("Xeno Volf", "para_cp1570", "B", false, false),
	Player("Radon Morm", "para_cp1571", "D", false, false),
	Player("Seren Melvil", "para_cp1572", "A", false, false),
	Player("Neol Lotts", "para_cp1573", "C", false, false),
	Player("Salfer Berg", "para_cp1574", "C", false, false),
	Player("Phobos Quasar", "para_cp1575", "S", true, false),
	Player("Aegir Sefaid", "para_cp1576", "C", false, false),
	Player("Meteo Garnet", "para_cp1577", "S", false, false),
	Player("Deimos Repton", "para_cp1578", "C", false, false),
	Player("Ymir Katena", "para_cp1579", "D", false, false),
	Player("Sinope Rinoa", "para_cp1580", "D", false, false),
	Player("Tarvos Boson", "para_cp1581", "C", false, false),
	Player("Dione Balge", "para_cp1582", "D", false, false),
	Player("Despina Laks", "para_cp1583", "A", false, false),
	Player("Ozrock Boldar", "para_cp1584", "S", false, false),
	Player("Loge Koris", "para_cp1585", "D", false, false),
	Player("Storem Guzer", "para_cp1586", "B", false, false),
	Player("Foe Chuudas", "para_cp1587", "C", false, false),
	Player("Cherio Pardon", "para_cp1588", "C", false, false),
	Player("Banbaros Tower", "para_cp1589", "C", false, false),
	Player("Zatan Worlder", "para_cp1590", "B", false, false),
	Player("Thine Hanking", "para_cp1591", "E", false, false),
	Player("Madison Barada", "para_cp1592", "B", false, false),
	Player("Bind Hermit", "para_cp1593", "D", false, false),
	Player("Astra Justin", "para_cp1594", "A", false, false),
	Player("Circulus Rugu", "para_cp1595", "S", false, false),
	Player("Joss Fool", "para_cp1596", "B", false, false),
	Player("Ashubina Barany", "para_cp1597", "B", false, false),
	Player("Haster Sabital", "para_cp1598", "E", false, false),
	Player("Apas Muran", "para_cp1599", "E", false, false),
	Player("Soma Roby", "para_cp1600", "B", false, false),
	Player("Rudra Ardo", "para_cp1612", "D", false, false),
	Player("Baga Guny", "para_cp1622", "C", false, false),
	Player("Bass Danish", "para_cp1623", "C", false, false),
	Player("Indra Vayu", "para_cp1624", "C", false, false),
	Player("Mitora Jeshu", "para_cp1625", "E", false, false),
	Player("Arculus Orbes", "para_cp1626", "S", false, false),
	Player("Ashleigh Salpara", "para_cp1627", "B", false, false),
	Player("Jabato Gurafisu", "para_cp1628", "D", false, false),
	Player("Resato Harido", "para_cp1629", "B", false, false),
	Player("Akura Niyato", "para_cp1630", "B", false, false),
	Player("Karabu Tanresu", "para_cp1631", "B", false, false),
	Player("Shaura Dokubaru", "para_cp1632", "B", false, false),
	Player("Resu Odo", "para_cp1633", "E", false, false),
	Player("Doro Maito", "para_cp1634", "A", false, false),
	Player("Kakugan Chato", "para_cp1635", "D", false, false),
	Player("Mesa Byuto", "para_cp1636", "B", false, false),
	Player("Sado Sajodo", "para_cp1637", "A", false, false),
	Player("Shiruto Deigan", "para_cp1638", "C", false, false),
	Player("Kodo Ratozoru", "para_cp1639", "C", false, false),
	Player("Waji Karerukawa", "para_cp1640", "B", false, false),
	Player("Nomare Ryusha", "para_cp1641", "D", false, false),
	Player("Dorai Kawakku", "para_cp1642", "A", false, false),
	Player("Nenban Sureto", "para_cp1643", "A", false, false),
	Player("Wakke Kosagan", "para_cp1644", "A", false, false),
	Player("Arenaito Sekie", "para_cp1645", "A", false, false),
	Player("Furanuame Hideryi", "para_cp1646", "C", false, false),
	Player("Fogara Kanato", "para_cp1647", "A", false, false),
	Player("Furinto Hiutchi", "para_cp1648", "C", false, false),
	Player("Jari Barasu", "para_cp1649", "E", false, false),
	Player("Hika Rabiru", "para_cp1650", "E", false, false),
	Player("Deiatsu Yoruhye", "para_cp1651", "D", false, false),
	Player("Kudo Kanran", "para_cp1652", "E", false, false),
	Player("Dikasu Shikuriddo", "para_cp1653", "D", false, false),
	Player("Guppyi Medika", "para_cp1654", "D", false, false),
	Player("Ridorasu Nazu", "para_cp1655", "A", false, false),
	Player("Tetora Karashina", "para_cp1656", "C", false, false),
	Player("Gurami Anabasu", "para_cp1657", "D", false, false),
	Player("Hatata Tehaze", "para_cp1658", "B", false, false),
	Player("Kiro Beira", "para_cp1659", "C", false, false),
	Player("Uzuma Kyakko", "para_cp1660", "D", false, false),
	Player("Betasupu Rendensu", "para_cp1661", "D", false, false),
	Player("Deyumeriryi Arutamu", "para_cp1662", "A", false, false),
	Player("Una Gyiru", "para_cp1663", "C", false, false),
	Player("Hosoten Rokebori", "para_cp1664", "D", false, false),
	Player("Anki Mou", "para_cp1665", "A", false, false),
	Player("Menoha Shiuido", "para_cp1666", "B", false, false),
	Player("Shiane Mone", "para_cp1667", "A", false, false),
	Player("Puranu Rajeri", "para_cp1668", "A", false, false),
	Player("Kukuryi Rione", "para_cp1669", "D", false, false),
	Player("Umiu Shisuragu", "para_cp1670", "A", false, false),
	Player("Chiryi Menjakko", "para_cp1671", "D", false, false),
	Player("Sanbasoi Shiguro", "para_cp1672", "B", false, false),
	Player("Oggu Royuryi", "para_cp1673", "D", false, false),
	Player("Garafu Saratoga", "para_cp1674", "D", false, false),
	Player("Ei Mantarei", "para_cp1675", "A", false, false),
	Player("Tetorodo Tokkishin", "para_cp1676", "E", false, false),
	Player("Minokka Sago", "para_cp1677", "D", false, false),
	Player("Kazaryi Kinubane", "para_cp1678", "D", false, false),
	Player("Pyoru Koko", "para_cp1679", "A", false, false),
	Player("Kukudouru Koko", "para_cp1680", "C", false, false),
	Player("Kanzashi Fucho", "para_cp1681", "D", false, false),
	Player("Hattoma Medeppo", "para_cp1682", "B", false, false),
	Player("Ika Ruga", "para_cp1683", "A", false, false),
	Player("Jan Suparo", "para_cp1684", "A", false, false),
	Player("Koti Jincho", "para_cp1685", "B", false, false),
	Player("Perikku Anbin", "para_cp1686", "C", false, false),
	Player("Hikku Idori", "para_cp1687", "A", false, false),
	Player("Hashi Birokkou", "para_cp1688", "B", false, false),
	Player("Kaka Po", "para_cp1689", "C", false, false),
	Player("Boo Rudowash", "para_cp1690", "B", false, false),
	Player("Mendoryi Chabo", "para_cp1691", "A", false, false),
	Player("Iya Zukku", "para_cp1692", "A", false, false),
	Player("Uguisu An", "para_cp1693", "A", false, false),
	Player("Hakuto Shi", "para_cp1694", "B", false, false),
	Player("Men Pukku", "para_cp1695", "D", false, false),
	Player("Mozunoha Yanye", "para_cp1696", "A", false, false),
	Player("Kuro Ikarasu", "para_cp1697", "A", false, false),
	Player("Sekka Kusagi", "para_cp1698", "D", false, false),
	Player("Hototo Gisu", "para_cp1699", "E", false, false),
	Player("Kamoffo Agura", "para_cp1700", "B", false, false),
	Player("Iwatto Byi", "para_cp1827", "B", false, false),
	Player("Tobia Burage", "para_cp1828", "D", false, false),
	Player("Nakittsu Ranihatchi", "para_cp1829", "B", false, false),
	Player("Wamyi Momu", "para_cp1830", "E", false, false),
	Player("Okai Kosama", "para_cp1831", "D", false, false),
	Player("Komecky Shoryou", "para_cp1832", "A", false, false),
	Player("Taran Tulakumo", "para_cp1833", "B", false, false),
	Player("Mantisuka Makiri", "para_cp1834", "D", false, false),
	Player("Nokkogyi Rikuwatta", "para_cp1835", "B", false, false),
	Player("Nanato Hoshiten", "para_cp1836", "B", false, false),
	Player("Atora Suokabu", "para_cp1837", "D", false, false),
	Player("Sukoru Pion", "para_cp1838", "A", false, false),
	Player("Edana Nafushi", "para_cp1839", "D", false, false),
	Player("Kirigyi Risu", "para_cp1840", "B", false, false),
	Player("Mitchi Oshe", "para_cp1841", "B", false, false),
	Player("Aokku Sakame", "para_cp1842", "D", false, false),
	Player("Myiro Aguriasu", "para_cp1843", "E", false, false),
	Player("Heraku Resubitoru", "para_cp1844", "B", false, false),
	Player("Kagero Efemera", "para_cp1845", "D", false, false),
	Player("Amen Boakaina", "para_cp1846", "A", false, false),
	Player("Hohoho Tarukoi", "para_cp1847", "D", false, false),
	Player("Hanamu Guryi", "para_cp1848", "B", false, false),
	Player("Aresu Zumushimo", "para_cp1849", "D", false, false),
	Player("Moru Focho", "para_cp1850", "D", false, false),
	Player("Gomada Rakkamikiri", "para_cp1851", "A", false, false),
	Player("Gengo Ro", "para_cp1852", "A", false, false),
	Player("Otto Shibumi", "para_cp1853", "B", false, false),
	Player("Ryuka Ariru", "para_cp1854", "C", false, false),
	Player("Antoshi Anin", "para_cp1855", "D", false, false),
	Player("Isoro Ishin", "para_cp1856", "E", false, false),
	Player("Teruru Terurido", "para_cp1857", "C", false, false),
	Player("Deokishiri Bokaku", "para_cp1858", "C", false, false),
	Player("Ribo Somu", "para_cp1859", "A", false, false),
	Player("Magu Nesshiumu", "para_cp1860", "B", false, false),
	Player("Buromu Hekishin", "para_cp1861", "B", false, false),
	Player("Tau Rin", "para_cp1862", "E", false, false),
	Player("Jiazo Kagobutsu", "para_cp1863", "C", false, false),
	Player("Sarichi Rusan", "para_cp1864", "B", false, false),
	Player("Meta Noru", "para_cp1865", "C", false, false),
	Player("Hemo Gurobin", "para_cp1866", "A", false, false),
	Player("Shirika Geru", "para_cp1867", "B", false, false),
	Player("Goruji Tai", "para_cp1868", "B", false, false),
	Player("Iwazu Mogana", "para_cp1869", "E", false, false),
	Player("Nemi Minimizu", "para_cp1870", "E", false, false),
	Player("Sumebamyi Yakko", "para_cp1871", "C", false, false),
	Player("Hanamoha Jirau", "para_cp1872", "B", false, false),
	Player("Nakutena Nakuse", "para_cp1873", "D", false, false),
	Player("Shijuu Hachikuse", "para_cp1874", "B", false, false),
	Player("Nejibo Rutonatto", "para_cp1875", "A", false, false),
	Player("Hokkorima Mire", "para_cp1876", "C", false, false),
	Player("Nige Rugakatchi", "para_cp1877", "D", false, false),
	Player("Kubi Redzuta", "para_cp1878", "E", false, false),
	Player("Hakuri Tabai", "para_cp1879", "B", false, false),
	Player("Senki Yakubanrai", "para_cp1880", "C", false, false),
	Player("Urikkyi Regomen", "para_cp1881", "E", false, false),
	Player("Shiyouba Ihanjo", "para_cp1882", "A", false, false),
	Player("Moka Rimakka", "para_cp1883", "D", false, false),
	Player("Honena Shisango", "para_cp1884", "A", false, false),
	Player("Yotsume Umikkyi", "para_cp1885", "B", false, false),
	Player("Gibu Tiku", "para_cp1886", "B", false, false),
	Player("Mochitsu Motaretsu", "para_cp1887", "E", false, false),
	Player("Toggu Romaku", "para_cp1888", "C", false, false),
	Player("Erue Suai", "para_cp1889", "C", false, false),
	Player("Toru Neido", "para_cp1890", "E", false, false),
	Player("Isu Tamoai", "para_cp1891", "D", false, false),
	Player("Manuba Gibutsu", "para_cp1892", "E", false, false),
	Player("Kuroyo Roi", "para_cp1893", "D", false, false),
	Player("Kabenimyi Miari", "para_cp1894", "B", false, false),
	Player("Fuu Senbarun", "para_cp1895", "C", false, false),
	Player("Tage Hamugei", "para_cp1896", "D", false, false),
	Player("Jomon Dogu", "para_cp1897", "E", false, false),
	Player("Tanki Hasonki", "para_cp1898", "D", false, false),
	Player("Meni Amaru", "para_cp1899", "E", false, false),
	Player("Koihamo Moku", "para_cp1900", "A", false, false),
	Player("Mikara Detasabyi", "para_cp1901", "B", false, false),
	Player("Gyofu Noryi", "para_cp1902", "B", false, false),
	Player("Sorato Buenban", "para_cp1903", "D", false, false),
	Player("Surudo Iganko", "para_cp1904", "A", false, false),
	Player("Shojini Meari", "para_cp1905", "C", false, false),
	Player("Shinagyi Regomen", "para_cp1906", "A", false, false),
	Player("Nakazuto Bazu", "para_cp1907", "A", false, false),
	Player("Kankodo Riganaku", "para_cp1908", "D", false, false),
	Player("Iwanu Gahana", "para_cp1909", "A", false, false),
	Player("Seiyo Shoro", "para_cp1910", "B", false, false),
	Player("Beniten Gudakke", "para_cp1911", "E", false, false),
	Player("Bunashi Meji", "para_cp1912", "D", false, false),
	Player("Ninin Sankyakku", "para_cp1913", "D", false, false),
	Player("Soshi Soai", "para_cp1914", "C", false, false),
	Player("Isshin Dotai", "para_cp1915", "C", false, false),
	Player("Dottoma Torikkusu", "para_cp1916", "C", false, false),
	Player("Shuse Kikairo", "para_cp1917", "E", false, false),
	Player("Monyi Taringu", "para_cp1918", "B", false, false),
	Player("Tekku Nobitto", "para_cp1919", "D", false, false),
	Player("Tsumu Jikkaze", "para_cp1920", "D", false, false),
	Player("Sofu Tokkurimu", "para_cp1921", "E", false, false),
	Player("Jigo Jitokku", "para_cp1922", "B", false, false),
	Player("Alien?gena", "para_cp1923", "E", false, false),
	Player("Alien?gena 1", "para_cp1924", "E", false, false),
	Player("Alien?gena 2", "para_cp1925", "E", false, false),
	Player("Alien?gena 3", "para_cp1926", "E", false, false),
	Player("Alien?gena 4", "para_cp1927", "E", false, false),
	Player("Alien?gena 5", "para_cp1928", "E", false, false),
	Player("Alien?gena 6", "para_cp1929", "E", false, false),
	Player("Alien?gena 7", "para_cp1930", "E", false, false),
	Player("Alien?gena 8", "para_cp1931", "E", false, false),
	Player("Alien?gena 9", "para_cp1932", "E", false, false),
	Player("Alien?gena 10", "para_cp1933", "E", false, false),
	Player("Alien?gena 11", "para_cp1934", "E", false, false),
	Player("Tyler Murdock", "para_cp1935", "A", false, false),
	Player("Thomas Murdock", "para_cp1936", "A", false, false),
	Player("Marvin Murdock", "para_cp1937", "A", false, false),
	Player("Kerry Bootgaiter", "para_cp1938", "B", false, false),
	Player("Joaquine Downtown", "para_cp1939", "A", false, false),
	Player("Sue Sparrow", "para_cp1940", "S", false, false),
	Player("Daisy Fields", "para_cp1941", "D", false, true),
	Player("Bela Bluebells", "para_cp1942", "E", false, false),
	Player("Jonathan Luckyman", "para_cp1943", "A", false, false),
	Player("Cadence Soundtown", "para_cp1944", "A", false, false),
	Player("Dora Delight", "para_cp1945", "B", false, false),
	Player("Gordon Star", "para_cp1946", "A", false, false),
	Player("Rhona Countdown", "para_cp1947", "B", false, false),
	Player("Zeke Valanche", "para_cp1948", "S", false, false),
	Player("Carrie McCuring", "para_cp1949", "S", false, false),
	Player("Samantha Moonlight", "para_cp1950", "B", false, false),
	Player("Marge Fielding", "para_cp1951", "B", false, false),
	Player("Arisawa Koine", "para_cp1952", "E", false, false),
	Player("Okado Tamami", "para_cp1953", "C", false, false),
	Player("Tomiyoshi Minware", "para_cp1954", "B", false, false),
	Player("Julia Blaze", "para_cp1955", "B", false, false),
	Player("Lizzy", "para_cp1956", "B", false, false),
	Player("Veteran", "para_cp1957", "A", false, true),
	Player("Aquilina Schiller", "para_cp1958", "A", false, false),
	Player("Victoria Vanguard", "para_cp1959", "S", false, false),
	Player("Maddie Moonlight", "para_cp1960", "A", false, true),
	Player("Steve Grim", "para_cp1961", "S", false, false),
	Player("Darren LaChance", "para_cp1962", "Z", false, false),
	Player("Archer Hawkins", "para_cp1963", "Z", false, false),
	Player("William Glass", "para_cp1964", "Z", false, false),
	Player("Arion Sherwind", "para_cp1965", "A", false, false),
	Player("Padre de Sor", "para_cp1966", "S", false, false),
	Player("Boss", "para_cp1967", "S", false, false),
	Player("Reina de dragones", "para_cp1968", "S", false, false),
	Player("Hurac?n Zeta", "para_cp1969", "S", false, false),
	Player("Arata Sena", "para_cp1970", "S", false, false),
	Player("Nathan Adams", "para_cp1971", "S", false, false),
	Player("Katie Forester", "para_cp1972", "S", false, false),
	Player("Netashari Sabyi", "para_cp1973", "E", false, false),
	Player("Renda Tatsujin", "para_cp1974", "E", false, false),
	Player("Shinsa Kurentaru", "para_cp1975", "B", false, false),
	Player("Banzure Tasuhamu", "para_cp1976", "C", false, false),
	Player("Taiga T", "para_cp1977", "E", false, false),
	Player("Nakashi Maru", "para_cp1978", "E", false, false),
	Player("Haniwa Paolo", "para_cp1979", "B", false, false),
	Player("Sugawara Kenta", "para_cp1980", "D", false, false),
	Player("Mecamayfield", "para_cp1981", "D", false, false),
	Player("Kusaba Kenta", "para_cp1982", "B", false, false),
	Player("Tetchan", "para_cp1983", "E", false, false),
	Player("Buddy Fury", "para_cp1984", "Z", false, false),
	Player("Falco Flashman", "para_cp1985", "S", false, false),
	Player("Ptumri Emnator", "para_cp1986", "A", false, false),
	Player("David Evans", "para_cp1987", "Z", false, false),
	Player("Seymour Hillman", "para_cp1988", "Z", false, false),
	Player("Frank Wintersea", "para_cp1989", "E", false, false),
	Player("Sonny Raimon", "para_cp1990", "A", false, false),
	Player("Saber Sabel", "para_cp1991", "B", false, false),
	Player("Gyan Cinquedea", "para_cp1992", "S", false, false),
	Player("Victor Blade", "para_cp1993", "B", false, false),
	Player("Vladimir Blade", "para_cp1994", "A", false, false),
	Player("Profesor Crossword", "para_cp1995", "A", false, false),
	Player("William Toddsforth", "para_cp1996", "A", false, false),
	Player("Schemer Guile", "para_cp1997", "A", false, false),
	Player("Clark von Wunderbar", "para_cp1998", "Z", false, false),
	Player("Hiromasa Funaki", "para_cp1999", "B", false, false),
	Player("Skip Flashman", "para_cp2000", "B", false, false),
	Player("Chip Flashman", "para_cp2001", "B", false, false),
	Player("Tetsu Foreman", "para_cp2002", "B", false, false),
	Player("Cherise Blosson", "para_cp2003", "A", false, false),
	Player("Seichi Blosson", "para_cp2004", "C", false, false),
	Player("Kaede Blosson", "para_cp2005", "C", false, false),
	Player("Judie", "para_cp2006", "A", false, false),
	Player("Jinsuke Lerner", "para_cp2007", "C", false, false),
	Player("Kyoko Lerner", "para_cp2008", "C", false, false),
	Player("Caleb Stonewall", "para_cp2009", "Z", false, false),
	Player("Keenan Sharpe", "para_cp2010", "A", false, false),
	Player("Sakyo Sharpe", "para_cp2011", "B", false, false),
	Player("Mitsuyo Sharpe", "para_cp2012", "C", false, false),
	Player("Globulus Ava", "para_cp2013", "C", false, false),
	Player("Ptumri Emnator", "para_cp2014", "A", false, false),
	Player("Astero Black", "para_cp2015", "Z", false, false),
	Player("Ptumri", "para_cp2016", "A", false, false),
	Player("Axel Blaze", "para_cp2017", "Z", false, false),
	Player("Axel Blaze", "para_cp2018", "Z", false, false),
	Player("Simeon Ayp", "para_cp2019", "S", false, false),
	Player("Circulus Rugu", "para_cp2020", "Z", false, false),
	Player("Arculus Orbes", "para_cp2021", "Z", false, false),
	Player("Katra Paige ", "para_cp2022", "A", false, false),
	Player("Lalaya Obies ", "para_cp2023", "A", false, false),
	Player("Ireid Orbes", "para_cp2024", "B", false, false),
	Player("Globulus Ava", "para_cp2025", "C", false, false),
	Player("Ducksquiggan Barboyle", "para_cp2026", "S", false, false),
	Player("Ducksquiggan Barboyle", "para_cp2027", "E", false, false),
	Player("Ducksquiggan Barboyle", "para_cp2028", "E", false, false),
	Player("Ducksquiggan Barboyle", "para_cp2029", "E", false, false),
	Player("Ducksquiggan Barboyle", "para_cp2030", "E", false, false),
]

movesGalaxy <- [
    Move("Balayette enflammée", "ihd0045", "D"),
    Move("Embuscade", "ihd0046", "A"),
    Move("Toile d'araignée", "ihd0047", "D"),
    Move("Parfum enivrant", "ihd0048", "B"),
    Move("Mur de fer", "ihd0049", "A"),
    Move("Scie circulaire", "ihd0050", "B"),
    Move("Équation défensive", "ihd0051", "E"),
    Move("Esquives du boxeur", "ihd0052", "C"),
    Move("Boule de feuilles", "ihd0053", "B"),
    Move("Copier-coller", "ihd0054", "E"),
    Move("Willy-Willy", "ihd0055", "C"),
    Move("Clé de Sol", "ihd0056", "B"),
    Move("Tempête du désert", "ihd0057", "C"),
    Move("Lame de faux", "ihd0058", "C"),
    Move("Scie de guerre", "ihd0059", "B"),
    Move("Forage express", "ihd0060", "A"),
    Move("Mur d'eau", "ihd0061", "A"),
    Move("Vol'crânique", "ihd0062", "A"),
    Move("Tentacule de blocage", "ihd0063", "A"),
    Move("Marche furtive", "ihd0064", "S"),
    Move("Massue de roche", "ihd0065", "S"),
    Move("Rayon de la justice", "ihd0066", "S"),
    Move("Phalanx", "ihd0067", "Z"),
    Move("Domination pyschique", "ihd0068", "Z"),
    Move("Logique gagnante", "ihd0069", "A"),
    Move("Muraille géante", "ihk0040", "B"),
    Move("Arrêt tout-puissant", "ihk0041", "E"),
    Move("Paumes explosives", "ihk0042", "C"),
    Move("Arrêt Capoiera", "ihk0043", "A"),
    Move("Piège laser", "ihk0044", "B"),
    Move("Parade fatale", "ihk0045", "D"),
    Move("Bras élastiques", "ihk0046", "C"),
    Move("Morsure du crocodile", "ihk0047", "C"),
    Move("Calcination", "ihk0048", "C"),
    Move("Arrêt du coude", "ihk0049", "C"),
    Move("Poing de sable", "ihk0050", "B"),
    Move("Flèche aquatique", "ihk0051", "A"),
    Move("Impact vol'crânique", "ihk0052", "A"),
    Move("Contrôle végétal", "ihk0053", "A"),
    Move("Écran rebondissant", "ihk0054", "S"),
    Move("Griffe puissante", "ihk0055", "B"),
    Move("Dévor'balle", "ihk0056", "Z"),
    Move("Herse du château", "ihk0057", "Z"),
    Move("Sacrifice", "ihk0058", "Z"),
    Move("Parade de la fusée", "ihk0059", "Z"),
    Move("Parade fatale du dragon", "ihk0060", "Z"),
    Move("Planche volante", "iho0046", "A"),
    Move("Danse du ruban", "iho0047", "C"),
    Move("Chewing-gum", "iho0048", "E"),
    Move("Sprint éclair", "iho0049", "S"),
    Move("Frappe kangourou", "iho0050", "C"),
    Move("Cerceau piégeant", "iho0051", "C"),
    Move("Baisse les yeux", "iho0052", "C"),
    Move("Ballon de dynamite", "iho0053", "C"),
    Move("Dribble en Z", "iho0054", "B"),
    Move("Dérapage désertique", "iho0055", "B"),
    Move("Fauchage mortel", "iho0056", "B"),
    Move("Route de la soie", "iho0057", "B"),
    Move("Tunnel express", "iho0058", "A"),
    Move("Torrent aqueux", "iho0059", "A"),
    Move("Flot de lave", "iho0060", "A"),
    Move("Saut fongus", "iho0061", "A"),
    Move("Défense holographique", "iho0062", "A"),
    Move("Claque fouettée", "iho0063", "S"),
    Move("Plumes chromatiques", "iho0064", "Z"),
    Move("Lame d'Atlas", "iho0065", "S"),
    Move("Psych'arc", "iho0066", "Z"),
    Move("Regarde, un OVNI", "iho0067", "B"),
    Move("Lumière orchestrale", "iho0068", "Z"),
    Move("Passion effeuillée", "iho0069", "A"),
    Move("Mégalodon", "ihs0091", "C"),
    Move("Choc du dragon", "ihs0092", "E"),
    Move("Éclat divin", "ihs0093", "Z"),
    Move("Tir samba", "ihs0094", "A"),
    Move("Matière noire", "ihs0095", "Z"),
    Move("Danse des papillons", "ihs0096", "B"),
    Move("Rayon Ganymède", "ihs0097", "B"),
    Move("Pied en marteau", "ihs0098", "D"),
    Move("Tornade noire", "ihs0099", "B"),
    Move("Frappe parkour", "ihs0100", "B"),
    Move("Grâce mélusine", "ihs0101", "C"),
    Move("Catapulte frontale", "ihs0102", "C"),
    Move("Coup de feu", "ihs0103", "C"),
    Move("Tir foudroyant", "ihs0104", "S"),
    Move("Marée noire", "ihs0105", "C"),
    Move("Frappe d'éléphant", "ihs0106", "C"),
    Move("Ruée vers l'or", "ihs0107", "B"),
    Move("Missile des sables", "ihs0108", "B"),
    Move("Tir effervescent", "ihs0109", "B"),
    Move("Roche volcanique", "ihs0110", "B"),
    Move("Vigne grimpante", "ihs0111", "B"),
    Move("Propulsion artificielle", "ihs0112", "A"),
    Move("Éclair volcanique", "ihs0113", "Z"),
    Move("Enchantement interdit", "ihs0114", "S"),
    Move("Tempête stellaire", "ihs0115", "Z"),
    Move("Masque Kabuki", "ihs0116", "B"),
    Move("Âme Royale", "ihs0117", "Z"),
    Move("Impulsion orbitale", "ihs0118", "Z"),
    Move("Chute galactique", "ihs0119", "Z"),
    Move("Cris d'Éden", "ihs0120", "Z"),
    Move("La Terre l'infini", "ihs0121", "Z"),
    Move("Parade du boxeur", "ihs0122", "C"),
    Move("Aube obscure", "ihs0123", "Z"),
    Move("Big Bang", "ihs0124", "Z"),
    Move("Supernova", "ihs0125", "Z"),
    Move("Ouragan cyclonique", "ihs0126", "Z"),
]

hMapSnd <- null;
bgm <- null;
gachaman <- null;
ctrlHdl <- null;

Event <- function ()
{
	// Stop to play currently BGM
	hMapSnd = CMND_SND_GET_BGM_SNDID();
	CMND_SND_STOP(hMapSnd, 30);

	// Prepare the new BGM
	bgm = CMND_SND_OPEN_BGM("M_134");
	while (CMND_SND_IS_LOADING(bgm))
	{
		suspend();
	}

	CMND_SND_PLAY(bgm);

	gachaman = CMND_GET_CHARA_HANDLE(GET_HANDLE_TYPE_NPC, "gachaman")

	local body_turn = CMND_TALK_START(gachaman);
	local is_turn = false;

	if (body_turn == 1)
	{
		is_turn = true;
	}

	ctrlHdl = CMND_GET_CHARA_HANDLE(1, true);
	CMND_CHR_TURN_NORMAL_TALK(ctrlHdl, gachaman, 0.0, 15.0, true);

	if (is_turn)
	{
		CMND_CHR_TURN_NORMAL_TALK(gachaman, ctrlHdl, 0.0, 15.0, true);
	}


	while (true)
	{
		local loop_ctrl = CMND_CHR_POS_VAL_IS_MOVING(ctrlHdl);
		local loop_npc = CMND_CHR_POS_VAL_IS_MOVING(gachaman);

		if (!loop_ctrl)
		{
			CMND_SET_MOTION(ctrlHdl, "\x0097\x00a7\x0082\x00bf01");
		}


		if (!loop_npc)
		{
			CMND_SET_MOTION(gachaman, "立ち01会話01");
		}


		if (!loop_ctrl && !loop_npc)
		{
			break;
		}

		SYS_EVENT_STEP();
		suspend();
	}


	if (body_turn != 0)
	{
		CMND_SET_TALK_MOTION(gachaman, true);
	}

	local multiType = GetMultiType();

	if (multiType == "firstmulti")
	{
		Gacha_FreeMulti(true);
	} else if (multiType == "freemulti")
	{
		Gacha_FreeMulti(false);
	} else if (multiType == "paidmulti")
	{
		Gacha_PaidMulti();
	} else
	{
		CreateSpeech("gacha_talk_locked");
	}

	playersGalaxy.clear();
	movesGalaxy.clear();

	collectgarbage();
};

Gacha_FreeMulti <- function (firstmulti)
{
	if (firstmulti) {
		CreateSpeech("gacha_first_talk");
	} else {
		CreateSpeech("gacha_free_talk");
	}

	local lang = CMND_GET_LANGUAGE_CODE();
	local background = CMND_LOAD_IMAGE("background", "data/menu_custom/gacha_type/background.xi");
	local buttonPlayer = CMND_LOAD_IMAGE("buttonPlayer", "data/menu_custom/gacha_type/buttonPlayer" + "_" + lang + ".xi");
	local buttonPlayerSelected = CMND_LOAD_IMAGE("buttonPlayerSelected", "data/menu_custom/gacha_type/buttonPlayerSelected" + "_" + lang + ".xi");
	local buttonTechnique = CMND_LOAD_IMAGE("buttonTechnique", "data/menu_custom/gacha_type/buttonTechnique" + "_" + lang + ".xi");
	local buttonTechniqueSelected = CMND_LOAD_IMAGE("buttonTechniqueSelected", "data/menu_custom/gacha_type/buttonTechniqueSelected" + "_" + lang + ".xi");
	WaitLoading(background);
	WaitLoading(buttonPlayer);
	WaitLoading(buttonPlayerSelected);
	WaitLoading(buttonTechnique);
	WaitLoading(buttonTechniqueSelected)
	CMND_SET_ENABLE(background, true);
	CMND_SET_ENABLE(buttonPlayer, true);
	CMND_SET_ENABLE(buttonPlayerSelected, true);
	CMND_SET_ENABLE(buttonTechnique, true);

	local gacha_type = "player";
	local summonNumber = 10;

	while (true)
	{
		suspend();

		if (CMND_KEY_INPUT("DR", "Down"))
		{
			gacha_type = "technique";
			CMND_SET_ENABLE(buttonPlayerSelected, false);
			CMND_SET_ENABLE(buttonTechniqueSelected, true);
		} else if (CMND_KEY_INPUT("DL", "Down")) {
			gacha_type = "player";
			CMND_SET_ENABLE(buttonPlayerSelected, true);
			CMND_SET_ENABLE(buttonTechniqueSelected, false);
		} else if (CMND_KEY_INPUT("A", "Down") || CMND_KEY_INPUT("TOUCH", "TouchS")) {
			CreateSpeech("confirm_first_summon_" + gacha_type);

			local confirmFirstSummon = CMND_MESWIN_GET_SEL();
			if (confirmFirstSummon == 0)
			{
				CMND_DELETE_IMAGE(background);
				CMND_DELETE_IMAGE(buttonPlayer);
				CMND_DELETE_IMAGE(buttonPlayerSelected);
				CMND_DELETE_IMAGE(buttonTechnique);
				CMND_DELETE_IMAGE(buttonTechniqueSelected)
				break;
			}
		} else if (CMND_KEY_INPUT("B", "Down")) {
			gacha_type = null;
			CMND_DELETE_IMAGE(background);
			CMND_DELETE_IMAGE(buttonPlayer);
			CMND_DELETE_IMAGE(buttonPlayerSelected);
			CMND_DELETE_IMAGE(buttonTechnique);
			CMND_DELETE_IMAGE(buttonTechniqueSelected);
			CreateSpeech("gacha_talk_refused");
			StartBrightFade(SCREEN_B, -1.0, 45.0);
			break;
		}
	}

	if (gacha_type == "player")
	{
		if (firstmulti) {
			CMND_SET_GLOBAL_BIT_FLAG(1742, 1);
		} else {
			CMND_SET_GLOBAL_BIT_FLAG(1748, 0);
		}

		GachaSummon.Players = getRandomCharacter(playersGalaxy, summonNumber);
		GachaSummon.Status = true;
		GachaSummon.Type = "player";
		GachaSummon.Map = "mr02i03";
		GachaSummon.Pos = [95, 0, -22, 180];
		GachaSummon.SummonNumber = summonNumber;

		CMND_SND_CLOSE(bgm, 30);
		ReserveMapJump("mr10b01g", [
			0,
			0,
			0,
			0
		], true);
	} else if (gacha_type == "technique")
	{
		if (firstmulti) {
			CMND_SET_GLOBAL_BIT_FLAG(1742, 1);
		} else {
			CMND_SET_GLOBAL_BIT_FLAG(1748, 0);
		}

		GachaSummon.Moves = getRandomMove(movesGalaxy, summonNumber);
		GachaSummon.Status = true;
		GachaSummon.Type = "technique";
		GachaSummon.Map = "mr02i03";
		GachaSummon.Pos = [95, 0, -22, 180];
		GachaSummon.SummonNumber = summonNumber;

		CMND_SND_CLOSE(bgm, 30);
		ReserveMapJump("mr10b01g", [
			0,
			0,
			0,
			0
		], true);
	} else if (gacha_type == null) {
		// End event
		CMND_SND_CLOSE(bgm, 30);
		StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);
		CMND_SET_ENABLE(gachaman, true);
		CMND_SET_ENABLE(ctrlHdl, true);
		SetDrawAndPause(true);
		SetExitRpgCamera();
		CamCtrlExit();

		local defBgmID = CMND_SND_GET_DEF_BGMID();
		local hMapSnd = CMND_SND_OPEN_BGM(defBgmID);

		while (CMND_SND_IS_LOADING(hMapSnd))
		{
			suspend();
		}

		CMND_SND_PLAY(hMapSnd);
	}
};

Gacha_PaidMulti <- function ()
{
	CreateSpeech("gacha_talk_01");

	local lang = CMND_GET_LANGUAGE_CODE();
	local background = CMND_LOAD_IMAGE("background", "data/menu_custom/gacha_type/background.xi");
	local buttonPlayer = CMND_LOAD_IMAGE("buttonPlayer", "data/menu_custom/gacha_type/buttonPlayer" + "_" + lang + ".xi");
	local buttonPlayerSelected = CMND_LOAD_IMAGE("buttonPlayerSelected", "data/menu_custom/gacha_type/buttonPlayerSelected" + "_" + lang + ".xi");
	local buttonTechnique = CMND_LOAD_IMAGE("buttonTechnique", "data/menu_custom/gacha_type/buttonTechnique" + "_" + lang + ".xi");
	local buttonTechniqueSelected = CMND_LOAD_IMAGE("buttonTechniqueSelected", "data/menu_custom/gacha_type/buttonTechniqueSelected" + "_" + lang + ".xi");
	WaitLoading(background);
	WaitLoading(buttonPlayer);
	WaitLoading(buttonPlayerSelected);
	WaitLoading(buttonTechnique);
	WaitLoading(buttonTechniqueSelected)
	CMND_SET_ENABLE(background, true);
	CMND_SET_ENABLE(buttonPlayer, true);
	CMND_SET_ENABLE(buttonPlayerSelected, true);
	CMND_SET_ENABLE(buttonTechnique, true);

	local gacha_type = "player";
	local summonNumber = 1;

	while (true)
	{
		suspend();

		if (CMND_KEY_INPUT("DR", "Down"))
		{
			gacha_type = "technique";
			CMND_SET_ENABLE(buttonPlayerSelected, false);
			CMND_SET_ENABLE(buttonTechniqueSelected, true);
		} else if (CMND_KEY_INPUT("DL", "Down")) {
			gacha_type = "player";
			CMND_SET_ENABLE(buttonPlayerSelected, true);
			CMND_SET_ENABLE(buttonTechniqueSelected, false);
		} else if (CMND_KEY_INPUT("A", "Down") || CMND_KEY_INPUT("TOUCH", "TouchS")) {
			StartBlackFadeOut(SCREEN_A, 0.0);

			CMND_DELETE_IMAGE(background);
			CMND_DELETE_IMAGE(buttonPlayer);
			CMND_DELETE_IMAGE(buttonPlayerSelected);
			CMND_DELETE_IMAGE(buttonTechnique);
			CMND_DELETE_IMAGE(buttonTechniqueSelected);

			local backgroundType = CMND_LOAD_IMAGE("backgroundType", "data/menu_custom/gacha_" + gacha_type + "/background.xi");
			local buttonX1 = CMND_LOAD_IMAGE("buttonX1", "data/menu_custom/gacha_" + gacha_type + "/buttonX1" + "_" + lang + ".xi");
			local buttonX1Selected = CMND_LOAD_IMAGE("buttonX1Selected", "data/menu_custom/gacha_" + gacha_type + "/buttonX1Selected" + "_" + lang + ".xi");
			local buttonX10 = CMND_LOAD_IMAGE("buttonX10", "data/menu_custom/gacha_" + gacha_type + "/buttonX10" + "_" + lang + ".xi");
			local buttonX10Selected = CMND_LOAD_IMAGE("buttonX10Selected", "data/menu_custom/gacha_" + gacha_type + "/buttonX10Selected" + "_" + lang + ".xi");
			WaitLoading(backgroundType);
			WaitLoading(buttonX1);
			WaitLoading(buttonX1Selected);
			WaitLoading(buttonX10);
			WaitLoading(buttonX10Selected)
			CMND_SET_ENABLE(backgroundType, true);
			CMND_SET_ENABLE(buttonX1, true);
			CMND_SET_ENABLE(buttonX1Selected, true);
			CMND_SET_ENABLE(buttonX10, true);

			StartBlackFadeIn(SCREEN_A, 1.0);

			summonNumber = 1;

			while (true)
			{
				suspend();

				if (CMND_KEY_INPUT("DR", "Down"))
				{
					summonNumber = 10;
					CMND_SET_ENABLE(buttonX1Selected, false);
					CMND_SET_ENABLE(buttonX10Selected, true);
				} else if (CMND_KEY_INPUT("DL", "Down")) {
					summonNumber = 1;
					CMND_SET_ENABLE(buttonX1Selected, true);
					CMND_SET_ENABLE(buttonX10Selected, false);
				} else if (CMND_KEY_INPUT("A", "Down") || CMND_KEY_INPUT("TOUCH", "TouchS")) {			
					break;
				} else if (CMND_KEY_INPUT("B", "Down")) {
					summonNumber = 0;
					break;
				}
			}

			StartBlackFadeOut(SCREEN_A, 0.0);

			CMND_DELETE_IMAGE(backgroundType);
			CMND_DELETE_IMAGE(buttonX1);
			CMND_DELETE_IMAGE(buttonX1Selected);
			CMND_DELETE_IMAGE(buttonX10);
			CMND_DELETE_IMAGE(buttonX10Selected);

			if (summonNumber > 0) {
				StartBlackFadeIn(SCREEN_A, 1.0);
				break;
			} else {
				local background = CMND_LOAD_IMAGE("background", "data/menu_custom/gacha_type/background.xi");
				local buttonPlayer = CMND_LOAD_IMAGE("buttonPlayer", "data/menu_custom/gacha_type/buttonPlayer" + "_" + lang + ".xi");
				local buttonPlayerSelected = CMND_LOAD_IMAGE("buttonPlayerSelected", "data/menu_custom/gacha_type/buttonPlayerSelected" + "_" + lang + ".xi");
				local buttonTechnique = CMND_LOAD_IMAGE("buttonTechnique", "data/menu_custom/gacha_type/buttonTechnique" + "_" + lang + ".xi");
				local buttonTechniqueSelected = CMND_LOAD_IMAGE("buttonTechniqueSelected", "data/menu_custom/gacha_type/buttonTechniqueSelected" + "_" + lang + ".xi");
				WaitLoading(background);
				WaitLoading(buttonPlayer);
				WaitLoading(buttonPlayerSelected);
				WaitLoading(buttonTechnique);
				WaitLoading(buttonTechniqueSelected)
				CMND_SET_ENABLE(background, true);
				CMND_SET_ENABLE(buttonPlayer, true);
				CMND_SET_ENABLE(buttonPlayerSelected, true);
				CMND_SET_ENABLE(buttonTechnique, true);

				StartBlackFadeIn(SCREEN_A, 1.0);

				gacha_type = "player";
			}
		} else if (CMND_KEY_INPUT("B", "Down")) {
			gacha_type = null;
			CMND_DELETE_IMAGE(background);
			CMND_DELETE_IMAGE(buttonPlayer);
			CMND_DELETE_IMAGE(buttonPlayerSelected);
			CMND_DELETE_IMAGE(buttonTechnique);
			CMND_DELETE_IMAGE(buttonTechniqueSelected);
			CreateSpeech("gacha_talk_refused");
			StartBrightFade(SCREEN_B, -1.0, 45.0);
			break;
		}
	}

	if (gacha_type == "player") {
		local friendshipPoint = CMND_GET_FRIENDSHIP_PT();

		if (friendshipPoint - summonNumber * 500 < 0) {
			CreateSpeech("gacha_not_enought_fp");
		} else {
			CMND_MESSAGE_REPLACE_VAL(1, friendshipPoint);
			CMND_MESSAGE_REPLACE_VAL(2, summonNumber * 500);
			CMND_MESSAGE_REPLACE_VAL(3, summonNumber);
			CMND_SET_TALK_MOTION(gachaman, true);
			CreateSpeech("gacha_confirm_price");
			local gachaConfirmQuestion = CMND_MESWIN_GET_SEL();

			if (gachaConfirmQuestion == 0)
			{
				CMND_SET_FRIENDSHIP_PT(friendshipPoint - summonNumber * 500);
				GachaSummon.Players = getRandomCharacter(playersGalaxy, summonNumber);
				GachaSummon.Status = true;
				GachaSummon.Type = "player";
				GachaSummon.Map = "mr02i03";
				GachaSummon.Pos = [95, 0, -22, 180];
				GachaSummon.SummonNumber = summonNumber;

				CMND_SND_CLOSE(bgm, 30);
				ReserveMapJump("mr10b01g", [
					0,
					0,
					0,
					0
				], true);
			} else {
				CreateSpeech("gacha_talk_refused");
				gacha_type = null;
			}
		}
	} else if (gacha_type == "technique") {
		local passionPoint = CMND_GET_PASSION_PT();

		if (passionPoint - summonNumber * 1000 < 0) {
			CreateSpeech("gacha_not_enought_pp");
		} else {
			CMND_MESSAGE_REPLACE_VAL(1, passionPoint);
			CMND_MESSAGE_REPLACE_VAL(2, summonNumber * 1000);
			CMND_MESSAGE_REPLACE_VAL(3, summonNumber);
			CMND_SET_TALK_MOTION(gachaman, true);
			CreateSpeech("gacha_confirm_price_pp");
			local gachaConfirmQuestion = CMND_MESWIN_GET_SEL();

			if (gachaConfirmQuestion == 0)
			{
				CMND_SET_PASSION_PT(passionPoint - summonNumber * 1000);
				GachaSummon.Moves = getRandomMove(movesGalaxy, summonNumber);
				GachaSummon.Status = true;
				GachaSummon.Type = "technique";
				GachaSummon.Map = "mr02i03";
				GachaSummon.Pos = [95, 0, -22, 180];
				GachaSummon.SummonNumber = summonNumber;

				CMND_SND_CLOSE(bgm, 30);
				ReserveMapJump("mr10b01g", [
					0,
					0,
					0,
					0
				], true);
					//
			} else {
				CreateSpeech("gacha_talk_refused");
				gacha_type = null;
			}
		}
	} else if (gacha_type == null) {
		// End event
		CMND_SND_CLOSE(bgm, 30);
		StartBrightFade(SCREEN_AB, -1.0, EV_FADE_SLOW);
		CMND_SET_ENABLE(gachaman, true);
		CMND_SET_ENABLE(ctrlHdl, true);
		SetDrawAndPause(true);
		SetExitRpgCamera();
		CamCtrlExit();

		local defBgmID = CMND_SND_GET_DEF_BGMID();
		local hMapSnd = CMND_SND_OPEN_BGM(defBgmID);

		while (CMND_SND_IS_LOADING(hMapSnd))
		{
			suspend();
		}

		CMND_SND_PLAY(hMapSnd);
	}
}