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

playersCS <- [
	Player("Biggsy", "para_cp0018", "C", true, false),
	Player("Smiley", "para_cp0019", "B", false, false),
	Player("Skinny", "para_cp0020", "C", false, false),
	Player("Smarty", "para_cp0039", "D", false, false),
	Player("Chunky", "para_cp0040", "D", false, false),
	Player("Tiny", "para_cp0050", "E", false, false),
	Player("Hairy", "para_cp0057", "B", false, false),
	Player("Spikey", "para_cp0058", "C", false, false),
	Player("Creepy", "para_cp0059", "D", false, false),
	Player("Fei Rune", "para_cp0060", "S", false, true),
	Player("Vladimir Blade", "para_cp0077", "S", false, true),
	Player("Goldie Lemmon", "para_cp0078", "S", false, true),
	Player("Sor", "para_cp0079", "S", false, true),
	Player("Ichimasa", "para_cp0080", "C", false, false),
	Player("Jingo", "para_cp0097", "C", false, false),
	Player("Gorota", "para_cp0098", "C", false, false),
	Player("Shishimaru", "para_cp0099", "C", false, false),
	Player("Tasuke", "para_cp0100", "A", false, false),
	Player("Nobunaga Oda", "para_cp0117", "S", false, false),
	Player("Tokichiro Kinoshita", "para_cp0118", "A", false, false),
	Player("Juana de Arco", "para_cp0119", "S", false, false),
	Player("La Hire", "para_cp0120", "A", false, false),
	Player("Gilles de Rais", "para_cp0137", "Z", false, false),
	Player("Liu Bei", "para_cp0138", "S", true, false),
	Player("Guan Yu", "para_cp0139", "A", false, false),
	Player("Zhang Fei", "para_cp0140", "A", false, false),
	Player("Zhuge Liang", "para_cp0157", "S", false, true),
	Player("Cao Cao", "para_cp0158", "S", false, true),
	Player("Soji Okita", "para_cp0159", "S", false, false),
	Player("Ryoma Sakamoto", "para_cp0160", "S", false, false),
	Player("Arturo", "para_cp0169", "Z", false, false),
	Player("Hotel", "para_cp0177", "C", true, true),
	Player("Oscar", "para_cp0178", "B", false, false),
	Player("Eco", "para_cp0179", "E", false, false),
	Player("Golf", "para_cp0180", "E", false, false),
	Player("Charlie", "para_cp0181", "E", false, false),
	Player("Lima", "para_cp0182", "B", false, true),
	Player("Bravo", "para_cp0183", "D", false, false),
	Player("India", "para_cp0184", "E", false, false),
	Player("Julieta", "para_cp0185", "B", false, false),
	Player("Alfa", "para_cp0186", "S", false, true),
	Player("Mike", "para_cp0187", "A", false, false),
	Player("Uniform", "para_cp0188", "D", true, false),
	Player("Tango", "para_cp0189", "E", false, false),
	Player("Zulu", "para_cp0190", "D", false, false),
	Player("X-Ray", "para_cp0191", "C", false, false),
	Player("Delta", "para_cp0192", "E", false, false),
	Player("Kilo", "para_cp0193", "C", false, false),
	Player("Foxtrot", "para_cp0194", "B", false, false),
	Player("Noviembre", "para_cp0195", "A", false, false),
	Player("Beta", "para_cp0196", "S", false, true),
	Player("Romeo", "para_cp0197", "A", true, true),
	Player("Papa", "para_cp0198", "B", false, false),
	Player("Quebec", "para_cp0199", "B", false, false),
	Player("Sierra", "para_cp0200", "C", false, false),
	Player("Gamma", "para_cp0217", "S", false, true),
	//Player("FB-101X", "para_cp0218", "E", true, false),
	//Player("FB-102X", "para_cp0219", "E", false, false),
	//Player("FB-103X", "para_cp0220", "E", false, false),
	//Player("FB-104X", "para_cp0237", "E", false, false),
	//Player("FB-105X", "para_cp0238", "E", false, false),
	//Player("FB-106X", "para_cp0239", "E", false, false),
	//Player("FB-107X", "para_cp0240", "E", false, false),
	//Player("FB-108X", "para_cp0257", "E", false, false),
	//Player("FB-109X", "para_cp0258", "E", false, false),
	//Player("FB-110X", "para_cp0259", "E", false, false),
	//Player("FB-111X", "para_cp0260", "E", false, false),
	Player("Norimaru Gazen", "para_cp0261", "C", true, true),
	Player("Sokichi Kitagami", "para_cp0262", "D", false, false),
	Player("Hoichiro Ashiguro", "para_cp0263", "C", false, false),
	Player("Hanbee Yabe", "para_cp0264", "D", false, false),
	Player("Ikkatsu Kano", "para_cp0265", "C", false, false),
	Player("Denbee Asama", "para_cp0266", "E", false, false),
	Player("Ginji Santetsu", "para_cp0267", "E", false, false),
	Player("Denrai Ochimura", "para_cp0268", "C", false, false),
	Player("Senji Kudo", "para_cp0269", "D", false, false),
	Player("Taian Inaba", "para_cp0270", "A", false, true),
	Player("Korin Maebayashi", "para_cp0271", "B", false, false),
	Player("Mikimaru Ujiki", "para_cp0272", "C", false, false),
	Player("Doshin Yomoyama", "para_cp0273", "C", false, false),
	Player("Tenkei Yazu", "para_cp0274", "C", false, false),
	Player("Hokuro Ayabe", "para_cp0275", "D", false, false),
	Player("Kaburo Hayama", "para_cp0276", "C", false, false),
	//Player("Soldado de terracota 1", "para_cp0277", "E", true, false),
	//Player("Soldado de terracota 2", "para_cp0278", "E", false, false),
	//Player("Soldado de terracota 3", "para_cp0279", "E", false, false),
	//Player("Soldado de terracota 4", "para_cp0280", "E", false, false),
	//Player("Soldado de terracota 5", "para_cp0297", "E", false, false),
	//Player("Soldado de terracota 6", "para_cp0298", "E", false, true),
	//Player("Soldado de terracota 7", "para_cp0299", "E", false, false),
	//Player("Soldado de terracota 8", "para_cp0300", "E", false, true),
	//Player("Soldado de terracota 9", "para_cp0317", "E", false, false),
	//Player("Soldado de terracota 10", "para_cp0318", "E", false, true),
	//Player("Soldado de terracota 11", "para_cp0319", "E", false, true),
	Player("Eka", "para_cp0320", "A", true, true),
	Player("Dva", "para_cp0337", "D", false, false),
	Player("Tyrah", "para_cp0338", "B", false, false),
	Player("Catvari", "para_cp0339", "D", false, false),
	Player("Panca", "para_cp0340", "C", false, false),
	Player("Sas", "para_cp0352", "D", false, false),
	Player("Sapta", "para_cp0353", "C", false, false),
	Player("Asta", "para_cp0354", "C", false, false),
	Player("Navan", "para_cp0355", "C", false, true),
	Player("Zanark Avalonic", "para_cp0356", "S", false, true),
	Player("Dasan", "para_cp0357", "A", false, true),
	Player("Sata", "para_cp0358", "C", false, false),
	Player("Sahasra", "para_cp0359", "D", false, false),
	Player("Ayuta", "para_cp0360", "D", false, false),
	Player("Laksha", "para_cp0372", "D", false, false),
	Player("Niyuta", "para_cp0373", "D", false, false),
	Player("Vee Wai", "para_cp0374", "A", true, true),
	Player("Dee Vee", "para_cp0375", "A", false, true),
	Player("Ayt Bee", "para_cp0376", "A", false, true),
	Player("En Sicks", "para_cp0377", "A", false, true),
	Player("Wun Ell", "para_cp0378", "A", false, true),
	Player("Zed Kyu", "para_cp0379", "A", false, true),
	Player("Kay Zirro", "para_cp0380", "A", false, true),
	Player("Cee Eff", "para_cp0392", "A", false, true),
	Player("Ar Ecks", "para_cp0393", "S", false, true),
	Player("Em Tee", "para_cp0394", "A", false, true),
	Player("Ough Cee", "para_cp0395", "S", false, true),
	Player("Jay Yuu", "para_cp0396", "B", false, true),
	Player("Faiv Ess", "para_cp0397", "B", false, true),
	Player("Tu Eigh", "para_cp0398", "A", false, true),
	Player("Aye Nort", "para_cp0399", "B", false, true),
	Player("Ji Tenn", "para_cp0400", "B", false, true),
	Player("Feduhm", "para_cp0417", "A", true, true),
	Player("Tsync", "para_cp0418", "B", false, true),
	Player("Driss", "para_cp0419", "B", false, false),
	Player("Ludeau", "para_cp0420", "C", false, false),
	Player("Deos", "para_cp0437", "D", false, false),
	Player("Grigham", "para_cp0438", "D", false, false),
	Player("Zatang", "para_cp0439", "D", false, false),
	Player("Rodh", "para_cp0440", "A", false, true),
	Player("Djibz", "para_cp0447", "D", false, false),
	Player("Garreau", "para_cp0448", "A", false, true),
	Player("Steiyah", "para_cp0449", "B", false, false),
	Player("Mhadoor", "para_cp0450", "D", false, false),
	Player("Heyze", "para_cp0451", "D", false, false),
	Player("Kuhrach", "para_cp0452", "C", false, false),
	Player("Torhm", "para_cp0453", "E", false, false),
	Player("Bhufa", "para_cp0454", "A", true, true),
	Player("Zohtan", "para_cp0455", "B", false, false),
	Player("Mustah", "para_cp0456", "B", false, false),
	Player("Mohrir", "para_cp0457", "C", false, false),
	Player("Ghimus", "para_cp0458", "B", false, false),
	Player("Tzeikh", "para_cp0459", "B", false, true),
	Player("Miehd", "para_cp0460", "C", false, false),
	Player("Mehr", "para_cp0461", "S", false, true),
	Player("Ghiris", "para_cp0462", "S", false, true),
	Player("Chell", "para_cp0463", "B", false, true),
	Player("Zetoh", "para_cp0464", "A", false, true),
	Player("Enimaux", "para_cp0465", "E", false, false),
	Player("Darehn", "para_cp0466", "B", false, false),
	Player("Mabhi", "para_cp0467", "C", false, false),
	Player("Nahrje", "para_cp0468", "D", false, false),
	Player("Veneth", "para_cp0469", "D", false, false),
	Player("Chitoh", "para_cp0470", "A", true, true),
	Player("Kazach", "para_cp0471", "C", false, false),
	Player("Fumh", "para_cp0472", "C", false, false),
	Player("Gumille", "para_cp0473", "E", false, false),
	Player("Yurkeh", "para_cp0474", "A", false, true),
	Player("Rokah", "para_cp0475", "C", false, false),
	Player("Pinoh", "para_cp0476", "B", false, false),
	Player("Tahk", "para_cp0477", "D", false, false),
	Player("Dekih", "para_cp0478", "B", false, true),
	Player("Yuh", "para_cp0479", "B", false, true),
	Player("Bhabass", "para_cp0480", "D", false, false),
	Player("Sheenai", "para_cp0481", "D", false, false),
	Player("Tessell", "para_cp0482", "D", false, false),
	Player("Chikka", "para_cp0483", "E", false, false),
	Player("Mahrsa", "para_cp0484", "C", false, false),
	Player("Kohlt", "para_cp0485", "A", true, true),
	Player("Eidah", "para_cp0486", "A", false, false),
	Player("Hamstah", "para_cp0487", "A", false, true),
	Player("Mouton", "para_cp0488", "D", false, false),
	Player("Swihn", "para_cp0489", "B", false, false),
	Player("Felis", "para_cp0490", "A", false, true),
	Player("Psitta", "para_cp0491", "A", false, false),
	Player("Simeon Ayp", "para_cp0492", "S", false, true),
	Player("Canis", "para_cp0493", "A", false, true),
	Player("Sinapis", "para_cp0494", "D", false, false),
	Player("Chincha", "para_cp0495", "D", false, false),
	Player("Vora", "para_cp0496", "C", false, false),
	Player("Snoshu", "para_cp0497", "C", false, false),
	Player("Rosmarus", "para_cp0498", "E", false, false),
	Player("Canthrup", "para_cp0499", "S", true, true),
	Player("Fuss", "para_cp0500", "S", false, true),
	Player("Errer", "para_cp0501", "D", false, true),
	Player("O'Mann", "para_cp0502", "C", false, false),
	Player("Selene", "para_cp0503", "C", false, false),
	Player("Garrou", "para_cp0504", "C", false, false),
	Player("Woo", "para_cp0505", "D", false, false),
	Player("Bullet", "para_cp0506", "B", false, false),
	Player("Thrope", "para_cp0507", "B", false, true),
	Player("Wolfram Vulpeen", "para_cp0508", "S", false, true),
	Player("Kayon", "para_cp0509", "S", false, true),
	Player("Sizor", "para_cp0510", "S", true, true),
	Player("Innwater", "para_cp0511", "S", false, true),
	Player("Waters", "para_cp0512", "E", false, false),
	Player("Fogg", "para_cp0513", "E", false, false),
	Player("Viper", "para_cp0514", "E", false, false),
	Player("Walker", "para_cp0515", "B", false, true),
	Player("Filia", "para_cp0516", "C", false, false),
	Player("Mumford", "para_cp0517", "D", false, false),
	Player("Desmodus Drakul", "para_cp0518", "S", false, true),
	Player("Stake", "para_cp0519", "A", false, true),
	Player("Flexion", "para_cp0520", "S", false, true),
	Player("FB-101X", "para_cp0521", "E", true, false),
	Player("FB-102X", "para_cp0522", "E", false, false),
	Player("FB-103X", "para_cp0523", "E", false, false),
	Player("FB-104X", "para_cp0524", "E", false, false),
	Player("FB-105X", "para_cp0525", "E", false, false),
	Player("FB-106X", "para_cp0526", "E", false, false),
	Player("FB-107X", "para_cp0527", "E", false, false),
	Player("FB-108X", "para_cp0528", "E", false, false),
	Player("FB-109X", "para_cp0529", "E", false, false),
	Player("FB-110X", "para_cp0530", "E", false, false),
	Player("FB-111X", "para_cp0531", "E", false, false),
	Player("Soldado de terracota 1", "para_cp0532", "E", true, false),
	Player("Soldado de terracota 2", "para_cp0533", "E", false, false),
	Player("Soldado de terracota 3", "para_cp0534", "E", false, false),
	Player("Soldado de terracota 4", "para_cp0535", "E", false, false),
	Player("Soldado de terracota 5", "para_cp0536", "E", false, false),
	Player("Soldado de terracota 6", "para_cp0537", "E", false, true),
	Player("Soldado de terracota 7", "para_cp0538", "E", false, false),
	Player("Soldado de terracota 8", "para_cp0539", "E", false, true),
	Player("Soldado de terracota 9", "para_cp0540", "E", false, false),
	Player("Soldado de terracota 10", "para_cp0541", "E", false, true),
	Player("Soldado de terracota 11", "para_cp0542", "E", false, true),
	Player("Mark Evans", "para_cp0543", "Z", true, false),
	Player("David Samford", "para_cp0544", "Z", false, false),
	Player("Jack Wallside", "para_cp0545", "Z", false, false),
	Player("Hurley Kane", "para_cp0546", "Z", false, false),
	Player("Nathan Swift", "para_cp0547", "Z", false, false),
	Player("Caleb Stonewall", "para_cp0548", "Z", false, false),
	Player("Jude Sharp", "para_cp0549", "Z", false, false),
	Player("Kevin Dragonfly", "para_cp0550", "Z", false, false),
	Player("Xavier Schiller", "para_cp0551", "Z", false, false),
	Player("Shawn Froste", "para_cp0552", "Z", false, false),
	Player("Axel Blaze", "para_cp0553", "Z", false, false),
	Player("Lotus", "para_cp0554", "S", true, true),
	Player("Magnol", "para_cp0555", "E", false, false),
	Player("Tulip", "para_cp0556", "D", false, true),
	Player("Argyr", "para_cp0557", "D", false, false),
	Player("Laven", "para_cp0558", "E", false, false),
	Player("Viol", "para_cp0559", "B", false, false),
	Player("Dandy", "para_cp0560", "B", false, false),
	Player("Chamomile", "para_cp0561", "S", false, false),
	Player("Orchid", "para_cp0562", "D", false, false),
	Player("Aster", "para_cp0563", "S", false, true),
	Player("Gentian", "para_cp0564", "A", false, true),
	Player("Flora", "para_cp0565", "S", false, true),
	Player("Sterne", "para_cp0566", "A", false, false),
	Player("Sable Tatter", "para_cp0567", "C", false, false),
	Player("Severin Volei", "para_cp0568", "E", false, false),
	Player("Daryl Floor", "para_cp0569", "C", false, false),
	Player("Trixy Wonder", "para_cp0570", "C", false, false),
	Player("Toya Boyde", "para_cp0571", "E", false, false),
	Player("Shona Shopbell", "para_cp0572", "E", false, false),
	Player("Amir Rika", "para_cp0573", "C", false, false),
	Player("Beata Pummel", "para_cp0574", "D", false, false),
	Player("Seth Paynter", "para_cp0575", "E", false, false),
	Player("Sue Accharin", "para_cp0576", "B", false, false),
	Player("Tom Skipper", "para_cp0577", "A", false, false),
	Player("Raleigh Greenstreet", "para_cp0578", "E", false, false),
	Player("Francis Paine", "para_cp0579", "E", false, false),
	Player("Adelpha Lovelace", "para_cp0580", "D", false, false),
	Player("Scorpia Venin", "para_cp0581", "D", false, false),
	Player("Montaine Skalin", "para_cp0582", "E", false, false),
	Player("Bernadette Stoker", "para_cp0583", "B", false, true),
	Player("Roland Lex", "para_cp0584", "C", false, false),
	Player("Gram Vineela", "para_cp0585", "C", false, false),
	Player("Baron Blackgold", "para_cp0586", "E", false, false),
	Player("Sunil Rahman", "para_cp0587", "A", false, false),
	Player("Zip Windrush", "para_cp0588", "E", false, false),
	Player("Jimmy Mach", "para_cp0589", "B", false, false),
	Player("Phil Occifer", "para_cp0590", "B", false, false),
	Player("Sally Tare", "para_cp0591", "B", false, false),
	Player("Rick Shaw", "para_cp0592", "D", false, false),
	Player("Cole Stoaker", "para_cp0593", "B", false, false),
	Player("Harpo Kendrick", "para_cp0594", "C", false, false),
	Player("Vick Pointer", "para_cp0595", "E", false, false),
	Player("Anna Bugeisha", "para_cp0596", "B", false, false),
	Player("Sam Willing", "para_cp0597", "C", false, false),
	Player("Lionel Silent", "para_cp0598", "D", false, false),
	Player("Alfie Fine", "para_cp0599", "B", false, false),
	Player("Pete Parrish", "para_cp0600", "D", false, false),
	Player("Regina Raffles", "para_cp0601", "E", false, false),
	Player("Carmen Aria", "para_cp0602", "E", false, false),
	Player("Tim Roubadour", "para_cp0603", "D", false, false),
	Player("Lou Fauntleroy", "para_cp0604", "B", false, false),
	Player("Michael Shako", "para_cp0605", "E", false, false),
	Player("Marina Coaster", "para_cp0606", "E", false, false),
	Player("Fada Prendi", "para_cp0607", "D", false, false),
	Player("Kelly Scrivens", "para_cp0608", "E", false, false),
	Player("Keshia Readingplace", "para_cp0609", "B", false, false),
	Player("Robyn Weaver", "para_cp0610", "B", false, false),
	Player("Carol Fairfoot", "para_cp0611", "E", false, false),
	Player("Alexis Watchorn", "para_cp0612", "C", false, false),
	Player("Concordia Choral", "para_cp0613", "D", false, false),
	Player("Bella Shaded", "para_cp0614", "E", false, false),
	Player("Eugene Conwell", "para_cp0615", "B", false, true),
	Player("Grover Noggin", "para_cp0616", "D", false, false),
	Player("Nev Puffer", "para_cp0617", "C", false, false),
	Player("Wally Cooper", "para_cp0618", "C", false, false),
	Player("Lou Beigh", "para_cp0619", "C", false, false),
	Player("Cody Fink", "para_cp0620", "E", false, false),
	Player("Herbie Garnet", "para_cp0621", "D", false, false),
	Player("Sunniffa Scentgood", "para_cp0622", "D", false, false),
	Player("Ria Vivalist", "para_cp0623", "C", false, false),
	Player("Connie Fuchsia", "para_cp0624", "D", false, false),
	Player("Flick Screening", "para_cp0625", "E", false, false),
	Player("Si Sosman", "para_cp0626", "D", false, false),
	Player("Eddy Steady", "para_cp0627", "D", false, false),
	Player("Tom Bulldown", "para_cp0628", "D", false, false),
	Player("Percy Coldstair", "para_cp0629", "E", false, true),
	Player("Tony Sanzang", "para_cp0630", "B", false, false),
	Player("Tia Cruz", "para_cp0631", "C", false, false),
	Player("Doug Waterman", "para_cp0632", "E", false, false),
	Player("May Jarrett", "para_cp0633", "B", false, false),
	Player("Philippa Konik", "para_cp0634", "B", false, false),
	Player("Indy Ferrante", "para_cp0635", "E", false, false),
	Player("Ace Server", "para_cp0636", "C", false, false),
	Player("Shep Woolacombe", "para_cp0637", "D", false, false),
	Player("Marcy Laise", "para_cp0638", "C", false, false),
	Player("Oz Tier", "para_cp0639", "E", false, false),
	Player("Isla Pullens", "para_cp0640", "C", false, true),
	Player("George Winters", "para_cp0641", "D", false, false),
	Player("Chauncey Slinka", "para_cp0642", "D", false, false),
	Player("Verne Spring", "para_cp0643", "D", false, false),
	Player("Alan Sumner", "para_cp0644", "C", false, false),
	Player("Ted Autumn", "para_cp0645", "D", false, false),
	Player("Elsa Roamer", "para_cp0646", "D", false, false),
	Player("Aurie Garmer", "para_cp0647", "B", false, false),
	Player("Monarch Rome", "para_cp0648", "D", false, false),
	Player("Steven Nevets", "para_cp0649", "D", false, false),
	Player("Julia Mason", "para_cp0650", "C", false, false),
	Player("Irving Gusher", "para_cp0651", "D", false, false),
	Player("Ian Watchen", "para_cp0652", "C", false, false),
	Player("Adora Shivers", "para_cp0653", "E", false, false),
	Player("Mat Halled", "para_cp0654", "D", false, false),
	Player("Gerald Gerund", "para_cp0655", "C", false, false),
	Player("Chuckie Roper", "para_cp0656", "D", false, false),
	Player("Heidi Rood", "para_cp0657", "C", false, false),
	Player("Jan Jared", "para_cp0658", "D", false, false),
	Player("Curtis Carson", "para_cp0659", "D", false, false),
	Player("Odette Musetta", "para_cp0660", "E", false, false),
	Player("Snezhana White", "para_cp0661", "B", false, false),
	Player("Jess Winkles", "para_cp0662", "E", false, false),
	Player("Esther Egerer", "para_cp0663", "B", false, false),
	Player("Bert Neptune", "para_cp0664", "D", false, false),
	Player("Tracy Tracker", "para_cp0665", "C", false, false),
	Player("Ian Flappable", "para_cp0666", "B", false, false),
	Player("Gustav Weathervane", "para_cp0667", "C", false, false),
	Player("Aaron Gossamer", "para_cp0668", "E", false, false),
	Player("Bella Baker", "para_cp0669", "B", false, false),
	Player("Phil Harmonic", "para_cp0670", "E", false, false),
	Player("Hank Ershef", "para_cp0671", "D", false, false),
	Player("Clara Tompkins", "para_cp0672", "B", false, false),
	Player("Wally Waymire", "para_cp0673", "C", false, false),
	Player("Harriet Reaching", "para_cp0674", "C", false, false),
	Player("Flora Summars", "para_cp0675", "E", false, false),
	Player("Virginia Goldstein", "para_cp0676", "B", false, false),
	Player("Olivia Baker", "para_cp0677", "E", false, false),
	Player("Chloe Glazier", "para_cp0678", "D", false, false),
	Player("Aurelia Dingle", "para_cp0679", "A", false, false),
	Player("Andy", "para_cp0680", "A", false, false),
	Player("Miles Ryan", "para_cp0681", "A", false, false),
	Player("Paul Peabody", "para_cp0682", "A", false, false),
	Player("Sagaminator", "para_cp0683", "S", false, false),
	Player("Johan Tassman", "para_cp0684", "A", false, false),
	Player("Sail Bluesea", "para_cp0685", "A", false, false),
	Player("Mark Gambling", "para_cp0686", "B", false, false),
	Player("Adrian Speed", "para_cp0687", "B", false, false),
	Player("Thomas Feldt", "para_cp0688", "S", false, false),
	Player("Maddie Moonlight", "para_cp0689", "B", false, true),
	Player("Riku Matsushita", "para_cp0690", "S", false, false),
	Player("Nelly Raimon", "para_cp0691", "S", false, false),
	Player("Celia Hills", "para_cp0692", "S", false, false),
	Player("Silvia Woods", "para_cp0693", "S", false, false),
	Player("Camellia Travis", "para_cp0694", "S", false, false),
	Player("Percival Travis", "para_cp0695", "S", false, false),
	Player("Charley Horse", "para_cp0696", "C", false, false),
	Player("Chester Horse padre", "para_cp0697", "A", false, false),
	Player("Alex Zabel", "para_cp0698", "Z", false, false),
	Player("Byron Love", "para_cp0699", "Z", false, false),
	Player("Austin Hobbes", "para_cp0700", "Z", false, false),
	Player("Jordan Greenway", "para_cp0701", "S", false, false),
	Player("Dave Quagmire", "para_cp0702", "S", false, false),
	Player("Faythe Heeler", "para_cp0703", "B", false, false),
	Player("Hermana de Tezcat", "para_cp0704", "A", false, false),
	Player("Julia Blaze", "para_cp0705", "A", false, false),
	Player("Gammon Checker", "para_cp0706", "A", false, false),
	Player("Srta. Hanabayashi", "para_cp0707", "B", false, false),
	Player("Katsu", "para_cp0708", "B", false, false),
	Player("Aslei Rune", "para_cp0709", "A", false, false),
	Player("Shintaro Nakaoka", "para_cp0710", "B", false, false),
	Player("Carlos", "para_cp0711", "A", false, false),
	Player("Nagahide Niwa", "para_cp0712", "A", false, false),
	Player("Toshiie Maeda", "para_cp0713", "A", false, false),
	Player("Isami Kondo", "para_cp0714", "B", false, false),
	Player("Sandi Bay", "para_cp0715", "E", false, true),
	Player("Meg Imai", "para_cp0716", "B", false, false),
	Player("Ori Gami", "para_cp0717", "D", false, false),
	Player("?lise la Transe", "para_cp0718", "B", false, false),
	Player("Mei Gongzhu", "para_cp0719", "B", false, false),
	Player("Toshihito Ishida", "para_cp0720", "C", false, false),
	Player("Liana Moonicorn", "para_cp0721", "D", false, false),
	Player("Ai Machina", "para_cp0722", "B", false, false),
	Player("Crester Lipp", "para_cp0723", "E", false, false),
	Player("Wade Posey", "para_cp0724", "D", false, false),
	Player("Leila Sway", "para_cp0725", "C", false, false),
	Player("Stan Proud", "para_cp0726", "D", false, false),
	Player("Grub Munsch", "para_cp0727", "B", false, false),
	Player("Lave Hato", "para_cp0728", "B", false, false),
	Player("Kwa Fiyur", "para_cp0729", "C", false, false),
	Player("Trigo Teah", "para_cp0730", "D", false, false),
	Player("Johnny Kato", "para_cp0731", "D", false, false),
	Player("Chaa Mehn", "para_cp0732", "D", false, true),
	Player("Wowah Zumu", "para_cp0733", "C", false, false),
	Player("Tey Liadika", "para_cp0734", "D", false, false),
	Player("Pyon Pyon", "para_cp0735", "E", false, false),
	Player("Jeku Hydia", "para_cp0736", "D", false, false),
	Player("Asbe Stostumi", "para_cp0737", "D", false, false),
	Player("Sayo Nakamise", "para_cp0738", "E", false, false),
	Player("Konano Futsuno", "para_cp0739", "D", false, false),
	Player("An Tafuri", "para_cp0740", "C", false, false),
	Player("Konomi Kodawara", "para_cp0741", "D", false, true),
	Player("Haname Sasakure", "para_cp0742", "C", false, false),
	Player("Masaichi Motoyoshi", "para_cp0743", "C", false, false),
	Player("Dennosuke Tokuni", "para_cp0744", "B", false, false),
	Player("Susuru Hanawa", "para_cp0745", "B", false, false),
	Player("Jetaime Horitara", "para_cp0746", "C", false, false),
	Player("Souta Hayari", "para_cp0747", "B", false, false),
	Player("Emosuke Rokudo", "para_cp0748", "E", false, false),
	Player("Kippoji Ani", "para_cp0749", "C", false, false),
	Player("Jinpei Ashiga", "para_cp0750", "E", false, false),
	Player("Utamaro Kusuri", "para_cp0751", "D", false, false),
	Player("Nirasane Nebuka", "para_cp0752", "C", false, false),
	Player("Bon Homie", "para_cp0753", "D", false, false),
	Player("Marc Mystique", "para_cp0754", "C", false, false),
	Player("Giselle Roque", "para_cp0755", "E", false, false),
	Player("Esme la Transe", "para_cp0756", "B", false, false),
	Player("Phil de Rol", "para_cp0757", "E", false, false),
	Player("Lupin Wolfe", "para_cp0758", "C", false, false),
	Player("Ruff LeGrand", "para_cp0759", "D", false, false),
	Player("Champ Pignon", "para_cp0760", "D", false, false),
	Player("Hugo Sauvage", "para_cp0761", "D", false, false),
	Player("Constance Durand", "para_cp0762", "C", false, false),
	Player("Erneste LaRue", "para_cp0763", "C", false, false),
	Player("Will Reynard", "para_cp0764", "E", false, false),
	Player("Roost Dubois", "para_cp0765", "C", false, false),
	Player("Herman Chauvin", "para_cp0766", "B", false, false),
	Player("Saul Première", "para_cp0767", "B", false, false),
	Player("Genko Ka", "para_cp0768", "D", false, false),
	Player("Kakui Ten", "para_cp0769", "C", false, false),
	Player("Kocho Kyo", "para_cp0770", "E", false, false),
	Player("Choen Ryo", "para_cp0771", "B", false, false),
	Player("Shinken Gaku", "para_cp0772", "E", false, false),
	Player("Kyohi Sho", "para_cp0773", "D", false, false),
	Player("Ryuun Cho", "para_cp0774", "D", false, false),
	Player("Chomo Ba", "para_cp0775", "B", false, false),
	Player("Kanchu Ko", "para_cp0776", "C", false, false),
	Player("Hakki Kyo", "para_cp0777", "D", false, false),
	Player("Nizo Koda", "para_cp0778", "D", false, false),
	Player("Ryo Terada", "para_cp0779", "C", false, false),
	Player("Senjiro Kohama", "para_cp0780", "B", false, false),
	Player("Senzo Takamori", "para_cp0781", "C", false, false),
	Player("Kojuro Katsuragi", "para_cp0782", "D", false, false),
	Player("Senkuro Hajime", "para_cp0783", "D", false, false),
	Player("Samey Kondo", "para_cp0784", "D", false, false),
	Player("Hachinoshin Nitta", "para_cp0785", "D", false, false),
	Player("Munetsugu Niseya", "para_cp0786", "D", false, false),
	Player("Taiji Kinetsuki", "para_cp0787", "B", false, false),
	Player("Mai Assamu", "para_cp0788", "D", false, false),
	Player("Yuki Oolong", "para_cp0789", "C", false, false),
	Player("Matsuri Chai", "para_cp0790", "C", false, false),
	Player("Macha Green", "para_cp0791", "D", false, false),
	Player("Mimi Ceylon", "para_cp0792", "B", false, false),
	Player("Kim Terberry", "para_cp0793", "D", false, false),
	Player("Chester Mann", "para_cp0794", "C", false, false),
	Player("Rick Warwick", "para_cp0795", "E", false, false),
	Player("May Fayeux", "para_cp0796", "E", false, false),
	Player("Eddie Burroughs", "para_cp0797", "B", false, false),
	Player("Scott Chegwin", "para_cp0798", "E", false, false),
	Player("Jor Braykur", "para_cp0799", "D", false, false),
	Player("Pam Duff", "para_cp0800", "C", false, false),
	Player("Phil English", "para_cp0801", "C", false, false),
	Player("Neville Foodcake", "para_cp0802", "C", false, false),
	Player("Fae Grimm", "para_cp0803", "D", false, false),
	Player("Sloan Hinge", "para_cp0804", "C", false, false),
	Player("Winnie Hull", "para_cp0805", "D", false, false),
	Player("Sylvain Elph", "para_cp0806", "B", false, false),
	Player("Vic Longboat", "para_cp0807", "B", false, false),
	Player("Gezun Dight", "para_cp0808", "D", false, false),
	Player("Rei Nurtur", "para_cp0809", "E", false, false),
	Player("Zato Memmor", "para_cp0810", "E", false, false),
	Player("Dijea Graffin", "para_cp0811", "D", false, false),
	Player("Agnethe Presari", "para_cp0812", "D", false, false),
	Player("Endura Vigil", "para_cp0813", "E", false, true),
	Player("Giv'r Trupal", "para_cp0814", "C", false, false),
	Player("Onor Doodad", "para_cp0815", "D", false, false),
	Player("Xander Ice", "para_cp0816", "D", false, false),
	Player("Mmor Pegg", "para_cp0817", "C", false, false),
	Player("Fei Rune", "para_cp0818", "Z", false, true),
	Player("Vladimir Blade", "para_cp0819", "Z", false, true),
	Player("Arion Sherwind", "para_cp0820", "Z", false, true),
	Player("Riccardo Di Rigo", "para_cp0821", "Z", false, true),
	Player("Gabriel Garc?a", "para_cp0822", "Z", false, true),
	Player("Sol Daystar", "para_cp0823", "Z", false, true),
	Player("Jean-Pierre Lapin", "para_cp0824", "Z", false, true),
	Player("Sor", "para_cp0825", "Z", false, true),
	Player("Fei Rune", "para_cp0826", "Z", false, true),
	Player("Ryoma Nishiki", "para_cp0827", "Z", false, true),
	Player("Victor Blade", "para_cp0828", "Z", false, true),
	Player("Goldie Lemmon", "para_cp0829", "Z", false, true),
	Player("Arion Sherwind", "para_cp0830", "Z", false, true),
	Player("Bailong", "para_cp0831", "Z", false, true),
	Player("Zanark Avalonic", "para_cp0832", "Z", false, true),
	Player("Zanark Avalonic", "para_cp0833", "Z", false, true),
	Player("Romeo", "para_cp0834", "S", true, true),
	Player("Oscar", "para_cp0835", "S", false, false),
	Player("Kilo", "para_cp0836", "S", false, false),
	Player("Papa", "para_cp0837", "S", false, false),
	Player("Quebec", "para_cp0838", "S", false, false),
	Player("Lima", "para_cp0839", "S", false, true),
	Player("Noviembre", "para_cp0840", "S", false, false),
	Player("Sierra", "para_cp0841", "S", false, false),
	Player("Julieta", "para_cp0842", "S", false, false),
	Player("Gamma", "para_cp0843", "Z", false, true),
	Player("Mike", "para_cp0844", "S", false, false),
	Player("Vee Wai", "para_cp0845", "S", true, true),
	Player("Dee Vee", "para_cp0846", "S", false, true),
	Player("Ayt Bee", "para_cp0847", "S", false, true),
	Player("En Sicks", "para_cp0848", "S", false, true),
	Player("Wun Ell", "para_cp0849", "S", false, true),
	Player("Zed Kyu", "para_cp0850", "S", false, true),
	Player("Kay Zirro", "para_cp0851", "S", false, true),
	Player("Cee Eff", "para_cp0852", "S", false, true),
	Player("Ar Ecks", "para_cp0853", "Z", false, true),
	Player("Em Tee", "para_cp0854", "S", false, true),
	Player("Ough Cee", "para_cp0855", "S", false, true),
	Player("Jay Yuu", "para_cp0856", "A", false, true),
	Player("Faiv Ess", "para_cp0857", "A", false, true),
	Player("Tu Eigh", "para_cp0858", "S", false, true),
	Player("Aye Nort", "para_cp0859", "A", false, true),
	Player("Ji Tenn", "para_cp0860", "A", false, true),
	Player("Flora", "para_cp0861", "Z", false, true),
	Player("Simeon Ayp", "para_cp0862", "Z", false, true),
	Player("Wolfram Vulpeen", "para_cp0863", "Z", false, true),
	Player("Desmodus Drakul", "para_cp0864", "Z", false, true),
	Player("Varian Sherblade", "para_cp0865", "Z", false, false),
	Player("Riguel Di Garcia", "para_cp0866", "Z", false, false),
	Player("Gaio Carzio", "para_cp0867", "Z", false, false),
	Player("Boris Longsword", "para_cp0868", "Z", false, false),
	Player("Taichi Galoc", "para_cp0869", "Z", false, false),
	Player("Marco Sheven", "para_cp0870", "Z", false, false),
	Player("Asher Friore", "para_cp0871", "Z", false, false),
	Player("Jace Shone", "para_cp0872", "Z", false, false),
	Player("Van Yamano", "para_cp0873", "S", false, false),
	Player("Hiro Hughes", "para_cp0874", "S", false, false),
	Player("Fanqs Kamagen", "para_cp0875", "E", false, false),
	Player("Eoin Geary", "para_cp0876", "D", false, false),
	Player("Graham Awn", "para_cp0877", "B", false, false),
	Player("Keenan Mustard", "para_cp0878", "D", false, false),
	Player("Suzy Stamp", "para_cp0879", "B", false, false),
	Player("Peachy Keen", "para_cp0880", "C", false, false),
	Player("Brick DeVille", "para_cp0881", "C", false, false),
	Player("Breeze Skyler", "para_cp0882", "E", false, false),
	Player("Mecamark", "para_cp0883", "S", true, true),
	Player("Synch Rogram", "para_cp0884", "C", false, false),
	Player("C-Bear", "para_cp0885", "B", false, false),
	Player("Lunete Taliesin", "para_cp0886", "B", false, false),
	Player("Hershel Layton", "para_cp0887", "Z", false, false),
	Player("Luke Triton", "para_cp0888", "S", false, false),
	Player("Emmy Altava", "para_cp0889", "S", false, false),
	Player("Silvain Hache", "para_cp0890", "S", false, true),
	Player("Goldus Janque", "para_cp0891", "S", true, true),
	Player("Sting Xiang", "para_cp0892", "S", false, true),
	Player("Venom Braggard", "para_cp0893", "S", false, true),
	Player("Redd Hazzard", "para_cp0894", "S", false, true),
]

movesCS <- [
    Move("Rempart fractal", "ihd0024", "B"),
    Move("Tacle fantôme", "ihd0025", "D"),
    Move("La tour", "ihd0026", "B"),
    Move("Tornade du ptérosaure", "ihd0027", "Z"),
    Move("Aspir-attaque", "ihd0028", "A"),
    Move("Bobine électrique", "ihd0029", "D"),
    Move("Illusion éblouissante", "ihd0030", "Z"),
    Move("Jungle sauvage", "ihd0031", "S"),
    Move("Magnétisme", "ihd0032", "B"),
    Move("Tacle de la mort", "ihd0033", "E"),
    Move("Corolle minérale", "ihd0034", "A"),
    Move("La flamme", "ihd0035", "S"),
    Move("Pâte gluante", "ihd0036", "B"),
    Move("Torpille de feu", "ihd0037", "B"),
    Move("Forteresse d'une nuit", "ihd0038", "C"),
    Move("Festival floral", "ihd0039", "A"),
    Move("Ravin d'Okehazama", "ihd0040", "B"),
    Move("Acrobotte", "ihd0041", "S"),
    Move("Saut extréme", "ihd0042", "B"),
    Move("Obstruction électrique", "ihd0043", "C"),
    Move("Champ de mines", "ihd0044", "Z"),
    Move("Onde répulsive", "ihk0019", "D"),
    Move("Torse d'acier", "ihk0020", "E"),
    Move("Brèche de lumière", "ihk0021", "Z"),
    Move("Trombe de pétales", "ihk0022", "D"),
    Move("Réception neutralisante", "ihk0023", "Z"),
    Move("Giroparade", "ihk0024", "B"),
    Move("Trou de ver", "ihk0025", "C"),
    Move("Protecto-bulle", "ihk0026", "D"),
    Move("Arrêt tornade", "ihk0027", "Z"),
    Move("Mains de l'infini", "ihk0028", "S"),
    Move("Poing foudroyant", "ihk0029", "B"),
    Move("Main céleste X", "ihk0030", "S"),
    Move("Lame de sable", "ihk0031", "S"),
    Move("Bouclier d'énergie", "ihk0032", "D"),
    Move("Arrêt surprise", "ihk0033", "C"),
    Move("Force cinétique", "ihk0034", "C"),
    Move("Double main céleste", "ihk0035", "S"),
    Move("Chant des Trois Royaumes", "ihk0036", "Z"),
    Move("Déchaînement croissant de lune", "ihk0037", "Z"),
    Move("Main de pingouins", "ihk0038", "Z"),
    Move("Répulsion", "ihk0039", "S"),
    Move("Attaque ventriculaire", "iho0025", "B"),
    Move("Essorage rapide", "iho0026", "D"),
    Move("Instant céleste", "iho0027", "A"),
    Move("Percée d'Éole", "iho0028", "S"),
    Move("Électrocution", "iho0029", "C"),
    Move("Impact guidé", "iho0030", "C"),
    Move("Transfert spatial", "iho0031", "D"),
    Move("L'oil du cyclone", "iho0032", "Z"),
    Move("Croix du Sud", "iho0033", "B"),
    Move("Une-deux solitaire", "iho0034", "E"),
    Move("Attaque explosive", "iho0035", "A"),
    Move("Tacle fulgurant", "iho0036", "A"),
    Move("Tacle du héron", "iho0037", "C"),
    Move("Feinte de la taupe", "iho0038", "E"),
    Move("Grand courant des ténèbres", "iho0039", "S"),
    Move("Epée du roi", "iho0040", "Z"),
    Move("Confusion", "iho0041", "E"),
    Move("Suppression", "iho0042", "Z"),
    Move("Ruée ordonnée", "iho0043", "A"),
    Move("Sauve-cabri", "iho0044", "B"),
    Move("Déploiement de leurres", "iho0045", "S"),
    Move("Lièvre bondissant", "ihs0036", "D"),
    Move("Tir gyroscopique", "ihs0037", "D"),
    Move("Mâchoire jurassique", "ihs0038", "C"),
    Move("Ballon plasma", "ihs0039", "B"),
    Move("Fission fusion", "ihs0040", "B"),
    Move("Le typhon", "ihs0041", "B"),
    Move("Savoir suprême", "ihs0042", "A"),
    Move("Loup légendaire", "ihs0043", "A"),
    Move("Tourbillon du dragon", "ihs0044", "Z"),
    Move("Impact nordique", "ihs0045", "A"),
    Move("Vague stellaire", "ihs0046", "B"),
    Move("Triangle de la mort ultime", "ihs0047", "Z"),
    Move("Rupture du continuum", "ihs0048", "Z"),
    Move("Gungnir", "ihs0049", "B"),
    Move("Frappe gaussienne", "ihs0050", "C"),
    Move("Propulsion éphémère", "ihs0051", "S"),
    Move("Tir astral", "ihs0052", "C"),
    Move("Éruption solaire", "ihs0053", "A"),
    Move("Tir d'arquebuse", "ihs0054", "B"),
    Move("Flèche de Cupidon", "ihs0055", "B"),
    Move("Batte toute-puissante", "ihs0056", "C"),
    Move("Tourbillon de feu", "ihs0057", "A"),
    Move("Frappe du tigre", "ihs0058", "B"),
    Move("Impact explosif", "ihs0059", "C"),
    Move("Tir cataclysme", "ihs0060", "S"),
    Move("Engrenage accélérateur", "ihs0061", "E"),
    Move("Comète du chaos", "ihs0062", "Z"),
    Move("Éclispe planétaire", "ihs0063", "B"),
    Move("Soleils jumeaux", "ihs0064", "S"),
    Move("Éclair pulvérisant", "ihs0065", "S"),
    Move("Tempête solaire", "ihs0066", "S"),
    Move("Vent déchaîné", "ihs0067", "S"),
    Move("Lance des ténèbres", "ihs0068", "S"),
    Move("Sentence de la rose", "ihs0069", "B"),
    Move("F. Triple tornade de feu", "ihs0070", "Z"),
    Move("Double choc", "ihs0071", "S"),
    Move("Lièvre bondissant surpuissant", "ihs0072", "S"),
    Move("Particules élémentaires", "ihs0073", "A"),
    Move("Enfant du tonnerre", "ihs0074", "S"),
    Move("Manchot empereur N°3", "ihs0075", "S"),
    Move("Katana chrysanthème", "ihs0076", "S"),
    Move("Épée d'Odin", "ihs0077", "A"),
    Move("Rafale d'obus", "ihs0078", "Z"),
    Move("Tir pétri", "ihs0079", "B"),
    Move("Tir de défense torsadé", "ihs0080", "S"),
    Move("Rayonnement majestueux", "ihs0081", "S"),
    Move("Big Bang Slash", "ihs0082", "S"),
    Move("Attaque Oméga", "ihs0083", "Z"),
    Move("Hurlement bestial", "ihs0084", "Z"),
    Move("Morsure du vampire", "ihs0085", "Z"),
    Move("Nocturne", "ihs0086", "Z"),
    Move("Avenir funeste", "ihs0087", "S"),
    Move("Tir double hélice", "ihs0088", "A"),
    Move("Je suis le Tout-Puissant", "ihs0089", "Z"),
    Move("Attaque équipe ultime", "ihs0090", "Z"),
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

	playersCS.clear();
	movesCS.clear();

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

		GachaSummon.Players = getRandomCharacter(playersCS, summonNumber);
		GachaSummon.Status = true;
		GachaSummon.Type = "player";
		GachaSummon.Map = "mr02i23";
		GachaSummon.Pos = [40, 0, -20, 180];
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

		GachaSummon.Moves = getRandomMove(movesCS, summonNumber);
		GachaSummon.Status = true;
		GachaSummon.Type = "technique";
		GachaSummon.Map = "mr02i23";
		GachaSummon.Pos = [40, 0, -20, 180];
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
				GachaSummon.Players = getRandomCharacter(playersCS, summonNumber);
				GachaSummon.Status = true;
				GachaSummon.Type = "player";
				GachaSummon.Map = "mr02i23";
				GachaSummon.Pos = [40, 0, -20, 180];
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
				GachaSummon.Moves = getRandomMove(movesCS, summonNumber);
				GachaSummon.Status = true;
				GachaSummon.Type = "technique";
				GachaSummon.Map = "mr02i23";
				GachaSummon.Pos = [40, 0, -20, 180];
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