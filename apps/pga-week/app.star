# PGA Week (64x32): one custom look per week of the 2027 PGA Tour.
# Mon-Wed: event / course / three holes. Thu-Sun: event / leaderboard x2 / two holes.
# Leaderboard: ESPN public golf feed. Everything else is built in, so the
# screens still work with no network.
# The small header feed (about 20 KB) names this week's events; the full
# scoreboard is over 1 MB.
EVENTS = [
    {"img": "assets/amex.png", "name": "AMERICAN EXP.", "key": "AMERICAN EXPRESS", "s": (2027, 1, 21), "e": (2027, 1, 24), "city": "LA QUINTA CA", "course": "PGA WEST", "par": 72, "yds": 7210, "main": "#0A5AC8", "acc": "#FFFFFF", "opp": False, "holes": [(17, 'ALCATRAZ', 3, 168, 'ISLAND GREEN', "assets/h_amex_0.png"), (16, 'SAN ANDREAS', 5, 600, 'DEEP BUNKER', "assets/h_amex_1.png"), (18, 'COLISEUM', 4, 440, 'WATER LEFT', "assets/h_amex_2.png")]},
    {"img": "assets/sentry.png", "name": "THE SENTRY", "key": "SENTRY", "s": (2027, 1, 27), "e": (2027, 1, 30), "city": "SAN DIEGO CA", "course": "TORREY PINES S", "par": 72, "yds": 7765, "main": "#0A3C8C", "acc": "#7AD0FF", "opp": False, "holes": [(3, 'OCEAN VIEW', 3, 200, 'CLIFF BEHIND', "assets/h_sentry_0.png"), (12, 'THE BEAST', 4, 505, 'INTO THE WIND', "assets/h_sentry_1.png"), (18, 'THE POND', 5, 570, 'WATER FRONT', "assets/h_sentry_2.png")]},
    {"img": "assets/pebble.png", "name": "PEBBLE BEACH", "key": "PEBBLE", "s": (2027, 2, 4), "e": (2027, 2, 7), "city": "PEBBLE BEACH CA", "course": "PEBBLE BEACH", "par": 72, "yds": 6989, "main": "#0A4A80", "acc": "#FFE040", "opp": False, "holes": [(7, 'THE SHORT ONE', 3, 106, 'OCEAN WIND', "assets/h_pebble_0.png"), (8, 'CLIFF SHOT', 4, 428, 'OVER A COVE', "assets/h_pebble_1.png"), (18, 'THE FINISH', 5, 543, 'SEA ON LEFT', "assets/h_pebble_2.png")]},
    {"img": "assets/phoenix.png", "name": "PHOENIX OPEN", "key": "PHOENIX", "s": (2027, 2, 11), "e": (2027, 2, 14), "city": "SCOTTSDALE AZ", "course": "TPC SCOTTSDALE", "par": 71, "yds": 7261, "main": "#0A7A3C", "acc": "#FFD23C", "opp": False, "holes": [(16, 'THE COLISEUM', 3, 163, 'LOUDEST HOLE', "assets/h_phoenix_0.png"), (17, 'GO FOR IT', 4, 332, 'DRIVABLE', "assets/h_phoenix_1.png"), (15, 'ISLAND', 5, 553, 'WATER AROUND', "assets/h_phoenix_2.png")]},
    {"img": "assets/genesis.png", "name": "THE GENESIS", "key": "GENESIS INVITATIONAL", "s": (2027, 2, 18), "e": (2027, 2, 21), "city": "LOS ANGELES CA", "course": "RIVIERA", "par": 71, "yds": 7383, "main": "#6A3A1E", "acc": "#E8B87A", "opp": False, "holes": [(10, 'RISK REWARD', 4, 315, 'DRIVABLE', "assets/h_genesis_0.png"), (6, 'DONUT', 3, 199, 'SAND IN GREEN', "assets/h_genesis_1.png"), (18, 'THE BOWL', 4, 475, 'BLIND UPHILL', "assets/h_genesis_2.png")]},
    {"img": "assets/cognizant.png", "name": "COGNIZANT", "key": "COGNIZANT", "s": (2027, 2, 25), "e": (2027, 2, 28), "city": "PALM BEACH FL", "course": "PGA NATIONAL", "par": 71, "yds": 7223, "main": "#0A2A7A", "acc": "#4AD0F0", "opp": False, "holes": [(15, 'BEAR TRAP 1', 3, 179, 'WATER RIGHT', "assets/h_cognizant_0.png"), (16, 'BEAR TRAP 2', 4, 434, 'OVER WATER', "assets/h_cognizant_1.png"), (17, 'BEAR TRAP 3', 3, 175, 'WATER RIGHT', "assets/h_cognizant_2.png")]},
    {"img": "assets/cadillac.png", "name": "CADILLAC", "key": "CADILLAC", "s": (2027, 3, 4), "e": (2027, 3, 7), "city": "MIAMI FL", "course": "BLUE MONSTER", "par": 72, "yds": 7739, "main": "#1A1A3A", "acc": "#D8C050", "opp": False, "holes": [(18, 'BLUE MONSTER', 4, 473, 'WATER LEFT', "assets/h_cadillac_0.png"), (12, 'THE LONG ONE', 5, 667, 'LONGEST HOLE', "assets/h_cadillac_1.png"), (15, 'SHORT ONE', 3, 157, 'WATER', "assets/h_cadillac_2.png")]},
    {"img": "assets/players.png", "name": "THE PLAYERS", "key": "PLAYERS", "s": (2027, 3, 11), "e": (2027, 3, 14), "city": "PONTE VEDRA FL", "course": "TPC SAWGRASS", "par": 72, "yds": 7352, "main": "#0A2A5A", "acc": "#FFD23C", "opp": False, "holes": [(17, 'ISLAND GREEN', 3, 137, 'ALL OR NOTHING', "assets/h_players_0.png"), (16, 'THE GAMBLE', 5, 523, 'WATER RIGHT', "assets/h_players_1.png"), (18, 'THE FINISH', 4, 462, 'WATER LEFT', "assets/h_players_2.png")]},
    {"img": "assets/bayhill.png", "name": "ARNOLD PALMER", "key": "ARNOLD PALMER", "s": (2027, 3, 18), "e": (2027, 3, 21), "city": "ORLANDO FL", "course": "BAY HILL", "par": 72, "yds": 7466, "main": "#A01A2A", "acc": "#FFD23C", "opp": False, "holes": [(18, 'THE BATHTUB', 4, 458, 'WATER FRONT', "assets/h_bayhill_0.png"), (6, 'AROUND LAKE', 5, 555, 'BITE IT OFF', "assets/h_bayhill_1.png"), (17, 'LONG CARRY', 3, 221, 'OVER WATER', "assets/h_bayhill_2.png")]},
    {"img": "assets/houston.png", "name": "HOUSTON OPEN", "key": "HOUSTON", "s": (2027, 3, 25), "e": (2027, 3, 28), "city": "HOUSTON TX", "course": "MEMORIAL PARK", "par": 70, "yds": 7475, "main": "#0A3A7A", "acc": "#F06A1E", "opp": False, "holes": [(15, 'LOUDEST IN TX', 3, 155, 'NARROW GREEN', "assets/h_houston_0.png"), (16, 'EAGLE CHANCE', 5, 616, 'WATER', "assets/h_houston_1.png"), (14, 'THE BRUTE', 4, 529, 'LONG PAR 4', "assets/h_houston_2.png")]},
    {"img": "assets/valero.png", "name": "TEXAS OPEN", "key": "TEXAS OPEN", "s": (2027, 4, 1), "e": (2027, 4, 4), "city": "SAN ANTONIO TX", "course": "TPC SAN ANTONIO", "par": 72, "yds": 7438, "main": "#00707A", "acc": "#FFD23C", "opp": False, "holes": [(16, 'DONUT', 3, 183, 'SAND IN GREEN', "assets/h_valero_0.png"), (17, 'GO FOR IT', 4, 347, 'DRIVABLE', "assets/h_valero_1.png"), (18, 'CREEK', 5, 591, 'WATER', "assets/h_valero_2.png")]},
    {"img": "assets/masters.png", "name": "THE MASTERS", "key": "MASTERS", "s": (2027, 4, 8), "e": (2027, 4, 11), "city": "AUGUSTA GA", "course": "AUGUSTA NATL", "par": 72, "yds": 7565, "main": "#0A5A34", "acc": "#FFE040", "opp": False, "holes": [(12, 'GOLDEN BELL', 3, 155, 'RAES CREEK', "assets/h_masters_11.png"), (13, 'AZALEA', 5, 545, 'CREEK FRONT', "assets/h_masters_12.png"), (16, 'REDBUD', 3, 170, 'POND LEFT', "assets/h_masters_15.png")]},
    {"img": "assets/heritage.png", "name": "RBC HERITAGE", "key": "HERITAGE", "s": (2027, 4, 15), "e": (2027, 4, 18), "city": "HILTON HEAD SC", "course": "HARBOUR TOWN", "par": 71, "yds": 7243, "main": "#0A3A8A", "acc": "#E02430", "opp": False, "holes": [(18, 'LIGHTHOUSE', 4, 472, 'SOUND ON LEFT', "assets/h_heritage_0.png"), (17, 'MARSH', 3, 174, 'WIND', "assets/h_heritage_1.png"), (13, 'THE BOARDS', 4, 373, 'SAND AROUND', "assets/h_heritage_2.png")]},
    {"img": "assets/zurich.png", "name": "ZURICH CLASSIC", "key": "ZURICH", "s": (2027, 4, 22), "e": (2027, 4, 25), "city": "NEW ORLEANS LA", "course": "TPC LOUISIANA", "par": 72, "yds": 7425, "main": "#1E3A9A", "acc": "#FFD23C", "opp": False, "holes": [(18, 'THE FINISH', 5, 585, 'WATER RIGHT', "assets/h_zurich_0.png"), (17, 'LONG IRON', 3, 215, 'WATER LEFT', "assets/h_zurich_1.png"), (16, 'GO FOR IT', 4, 355, 'SHORT PAR 4', "assets/h_zurich_2.png")]},
    {"img": "assets/nelson.png", "name": "BYRON NELSON", "key": "BYRON NELSON", "s": (2027, 4, 29), "e": (2027, 5, 2), "city": "MCKINNEY TX", "course": "TPC CRAIG RANCH", "par": 71, "yds": 7385, "main": "#B0301A", "acc": "#FFD88A", "opp": False, "holes": [(17, 'THE RANCH', 3, 135, 'STADIUM HOLE', "assets/h_nelson_0.png"), (14, 'GO FOR IT', 4, 320, 'DRIVABLE', "assets/h_nelson_1.png"), (5, 'THE LONG ONE', 5, 640, 'LONGEST HOLE', "assets/h_nelson_2.png")]},
    {"img": "assets/valspar.png", "name": "VALSPAR", "key": "VALSPAR", "s": (2027, 5, 6), "e": (2027, 5, 9), "city": "PALM HARBOR FL", "course": "COPPERHEAD", "par": 71, "yds": 7352, "main": "#0A5A9A", "acc": "#FF4A8A", "opp": False, "holes": [(16, 'MOCCASIN', 4, 475, 'SNAKE PIT 1', "assets/h_valspar_0.png"), (17, 'RATTLER', 3, 215, 'SNAKE PIT 2', "assets/h_valspar_1.png"), (18, 'COPPERHEAD', 4, 445, 'SNAKE PIT 3', "assets/h_valspar_2.png")]},
    {"img": "assets/truist.png", "name": "TRUIST", "key": "TRUIST", "s": (2027, 5, 13), "e": (2027, 5, 16), "city": "CHARLOTTE NC", "course": "QUAIL HOLLOW", "par": 71, "yds": 7583, "main": "#4A1A7A", "acc": "#C8A0F0", "opp": False, "holes": [(16, 'GREEN MILE 1', 4, 506, 'WATER LEFT', "assets/h_truist_0.png"), (17, 'GREEN MILE 2', 3, 223, 'OVER WATER', "assets/h_truist_1.png"), (18, 'GREEN MILE 3', 4, 494, 'CREEK LEFT', "assets/h_truist_2.png")]},
    {"img": "assets/myrtle.png", "name": "MYRTLE BEACH", "key": "MYRTLE", "s": (2027, 5, 13), "e": (2027, 5, 16), "city": "MYRTLE BEACH SC", "course": "THE DUNES", "par": 71, "yds": 7347, "main": "#007A8A", "acc": "#FFD23C", "opp": True, "holes": [(13, 'WATERLOO', 5, 625, 'AROUND LAKE', "assets/h_myrtle_0.png"), (14, 'THE BRUTE', 4, 500, 'HARDEST HOLE', "assets/h_myrtle_1.png"), (9, 'OCEAN HOLE', 3, 219, 'SEA WIND', "assets/h_myrtle_2.png")]},
    {"img": "assets/pgachamp.png", "name": "PGA CHAMP.", "key": "PGA CHAMPIONSHIP", "s": (2027, 5, 20), "e": (2027, 5, 23), "city": "FRISCO TX", "course": "FIELDS RANCH E", "par": 72, "yds": 0, "main": "#0A1E4A", "acc": "#E8C24A", "opp": False, "holes": [(18, 'THE FINISH', 5, 0, 'CREEK CROSSING', "assets/h_pgachamp_0.png"), (8, 'SHORT ONE', 3, 0, 'PICK A SIDE', "assets/h_pgachamp_1.png"), (7, 'GO FOR IT', 4, 0, 'SHORT PAR 4', "assets/h_pgachamp_2.png")]},
    {"img": "assets/schwab.png", "name": "THE SCHWAB", "key": "SCHWAB", "s": (2027, 5, 27), "e": (2027, 5, 30), "city": "FORT WORTH TX", "course": "COLONIAL", "par": 70, "yds": 7289, "main": "#0A2A5A", "acc": "#E8C24A", "opp": False, "holes": [(5, 'DEATH VALLEY', 4, 481, 'RIVER RIGHT', "assets/h_schwab_0.png"), (4, 'HORSESHOE', 3, 247, 'LONG PAR 3', "assets/h_schwab_1.png"), (3, 'HORSESHOE', 4, 483, 'DOGLEG LEFT', "assets/h_schwab_2.png")]},
    {"img": "assets/memorial.png", "name": "THE MEMORIAL", "key": "MEMORIAL TOURNAMENT", "s": (2027, 6, 3), "e": (2027, 6, 6), "city": "DUBLIN OH", "course": "MUIRFIELD VILL.", "par": 72, "yds": 7569, "main": "#0A4A2A", "acc": "#FFD88A", "opp": False, "holes": [(16, 'LAKE PAR 3', 3, 218, 'WATER LEFT', "assets/h_memorial_0.png"), (18, 'THE FINISH', 4, 480, 'HARDEST HOLE', "assets/h_memorial_1.png"), (15, 'EAGLE CHANCE', 5, 561, 'CREEK', "assets/h_memorial_2.png")]},
    {"img": "assets/canada.png", "name": "CANADIAN OPEN", "key": "CANADIAN", "s": (2027, 6, 10), "e": (2027, 6, 13), "city": "CALEDON ONT", "course": "TPC TORONTO", "par": 70, "yds": 7389, "main": "#C01A2A", "acc": "#FFFFFF", "opp": False, "holes": [(14, 'THE RINK', 3, 144, 'HOCKEY BOARDS', "assets/h_canada_0.png"), (18, 'THE FINISH', 5, 581, 'EAGLE CHANCE', "assets/h_canada_1.png"), (17, 'THE TEST', 4, 530, 'LONG PAR 4', "assets/h_canada_2.png")]},
    {"img": "assets/usopen.png", "name": "U.S. OPEN", "key": "U.S. OPEN", "s": (2027, 6, 17), "e": (2027, 6, 20), "city": "PEBBLE BEACH CA", "course": "PEBBLE BEACH", "par": 0, "yds": 0, "main": "#0A2A6A", "acc": "#E02A3A", "opp": False, "holes": [(7, 'THE SHORT ONE', 3, 0, 'OCEAN WIND', "assets/h_usopen_0.png"), (8, 'CLIFF SHOT', 4, 0, 'OVER A COVE', "assets/h_usopen_1.png"), (18, 'THE FINISH', 5, 0, 'SEA ON LEFT', "assets/h_usopen_2.png")]},
    {"img": "assets/travelers.png", "name": "TRAVELERS", "key": "TRAVELERS", "s": (2027, 6, 24), "e": (2027, 6, 27), "city": "CROMWELL CT", "course": "RIVER HIGHLANDS", "par": 70, "yds": 6844, "main": "#B01A2A", "acc": "#FFFFFF", "opp": False, "holes": [(15, 'GO FOR IT', 4, 296, 'LAKE LEFT', "assets/h_travelers_0.png"), (17, 'LAKE HOLE', 4, 420, 'WATER RIGHT', "assets/h_travelers_1.png"), (16, 'OVER LAKE', 3, 171, 'ALL CARRY', "assets/h_travelers_2.png")]},
    {"img": "assets/deere.png", "name": "JOHN DEERE", "key": "DEERE", "s": (2027, 7, 1), "e": (2027, 7, 4), "city": "SILVIS IL", "course": "DEERE RUN", "par": 71, "yds": 7289, "main": "#1A6A2A", "acc": "#FFD820", "opp": False, "holes": [(16, 'RIVER VIEW', 3, 158, 'ROCK RIVER', "assets/h_deere_0.png"), (14, 'GO FOR IT', 4, 361, 'SHORT PAR 4', "assets/h_deere_1.png"), (18, 'THE FINISH', 4, 476, 'POND LEFT', "assets/h_deere_2.png")]},
    {"img": "assets/scottish.png", "name": "SCOTTISH OPEN", "key": "SCOTTISH", "s": (2027, 7, 8), "e": (2027, 7, 11), "city": "NORTH BERWICK", "course": "RENAISSANCE", "par": 70, "yds": 7282, "main": "#0A3A8A", "acc": "#C8A0E0", "opp": False, "holes": [(15, 'SHORT ONE', 3, 147, 'SEA WIND', "assets/h_scottish_0.png"), (12, 'THE LONG ONE', 5, 600, 'LONGEST HOLE', "assets/h_scottish_1.png"), (18, 'THE FINISH', 4, 483, 'UPHILL', "assets/h_scottish_2.png")]},
    {"img": "assets/isco.png", "name": "ISCO CHAMP.", "key": "ISCO", "s": (2027, 7, 8), "e": (2027, 7, 11), "city": "LOUISVILLE KY", "course": "HURSTBOURNE", "par": 70, "yds": 7056, "main": "#0A5A8A", "acc": "#7AE0FF", "opp": True, "holes": [(1, 'ROUGH START', 4, 515, 'HARDEST HOLE', "assets/h_isco_0.png"), (6, 'LONG PAR 3', 3, 233, 'FEW BIRDIES', "assets/h_isco_1.png"), (18, 'THE FINISH', 4, 481, 'LONG PAR 4', "assets/h_isco_2.png")]},
    {"img": "assets/theopen.png", "name": "THE OPEN", "key": "THE OPEN", "s": (2027, 7, 15), "e": (2027, 7, 18), "city": "ST ANDREWS", "course": "THE OLD COURSE", "par": 72, "yds": 7445, "main": "#0A1E3A", "acc": "#FFE040", "opp": False, "holes": [(17, 'ROAD HOLE', 4, 495, 'HOTEL AND ROAD', "assets/h_theopen_0.png"), (18, 'TOM MORRIS', 4, 356, 'SWILCAN BRIDGE', "assets/h_theopen_1.png"), (1, 'BURN', 4, 375, 'BURN AT GREEN', "assets/h_theopen_2.png")]},
    {"img": "assets/corales.png", "name": "PUNTACANA", "key": "CORALES", "s": (2027, 7, 15), "e": (2027, 7, 18), "city": "PUNTA CANA DR", "course": "CORALES", "par": 72, "yds": 7670, "main": "#007A78", "acc": "#FFE8A0", "opp": True, "holes": [(18, 'DEVILS ELBOW', 4, 501, 'OVER THE BAY', "assets/h_corales_0.png"), (17, 'DEVILS ELBOW', 3, 214, 'OCEAN', "assets/h_corales_1.png"), (16, 'DEVILS ELBOW', 4, 461, 'CLIFFS', "assets/h_corales_2.png")]},
    {"img": "assets/threem.png", "name": "3M OPEN", "key": "3M OPEN", "s": (2027, 7, 22), "e": (2027, 7, 25), "city": "BLAINE MN", "course": "TPC TWIN CITIES", "par": 71, "yds": 7431, "main": "#C01A1A", "acc": "#FFFFFF", "opp": False, "holes": [(18, 'THE LAKE', 5, 596, 'WATER RIGHT', "assets/h_threem_0.png"), (9, 'THE BRUTE', 4, 502, 'HARDEST HOLE', "assets/h_threem_1.png"), (17, 'LAKE PAR 3', 3, 202, 'WATER', "assets/h_threem_2.png")]},
    {"img": "assets/sompo.png", "name": "SOMPO CHAMP.", "key": "SOMPO", "s": (2027, 7, 29), "e": (2027, 8, 1), "city": "NAPA CA", "course": "SILVERADO N", "par": 72, "yds": 7138, "main": "#8A1A3A", "acc": "#FFC890", "opp": False, "holes": [(18, 'EAGLE CHANCE', 5, 575, 'BIRDIE HOLE', "assets/h_sompo_0.png"), (15, 'BIG FIVE', 5, 572, 'REACHABLE', "assets/h_sompo_1.png"), (17, 'SHORT IRON', 3, 182, 'TREES', "assets/h_sompo_2.png")]},
    {"img": "assets/go.png", "name": "GO CHAMPIONSHIP", "key": "RAYMOND JAMES", "s": (2027, 8, 5), "e": (2027, 8, 8), "city": "GREENSBORO NC", "course": "SEDGEFIELD", "par": 70, "yds": 7131, "main": "#0A3A8A", "acc": "#FFD23C", "opp": False, "holes": [(18, 'THE FINISH', 4, 507, 'HARDEST HOLE', "assets/h_go_0.png"), (15, 'EAGLE CHANCE', 5, 545, 'POND', "assets/h_go_1.png"), (16, 'UPHILL', 3, 175, 'STEEP GREEN', "assets/h_go_2.png")]},
    {"img": "assets/stjude.png", "name": "ST. JUDE CHAMP.", "key": "ST. JUDE", "s": (2027, 8, 12), "e": (2027, 8, 15), "city": "MEMPHIS TN", "course": "TPC SOUTHWIND", "par": 70, "yds": 7288, "main": "#B01A3A", "acc": "#FFFFFF", "opp": False, "holes": [(11, 'ISLAND GREEN', 3, 162, 'ALL CARRY', "assets/h_stjude_0.png"), (18, 'LAKE FINISH', 4, 453, 'WATER LEFT', "assets/h_stjude_1.png"), (14, 'LONG CARRY', 3, 239, 'WATER RIGHT', "assets/h_stjude_2.png")]},
    {"img": "assets/bmw.png", "name": "BMW CHAMP.", "key": "BMW", "s": (2027, 8, 19), "e": (2027, 8, 22), "city": "JERSEY CITY NJ", "course": "LIBERTY NATL", "par": 71, "yds": 7410, "main": "#1C5AA8", "acc": "#8AE0C0", "opp": False, "holes": [(14, 'LADY LIBERTY', 3, 150, 'HARBOR WIND', "assets/h_bmw_0.png"), (18, 'THE FINISH', 4, 490, 'NYC SKYLINE', "assets/h_bmw_1.png"), (13, 'THREE SHOTS', 5, 563, 'WATER', "assets/h_bmw_2.png")]},
    {"img": "assets/tourchamp.png", "name": "TOUR CHAMP.", "key": "TOUR CHAMPIONSHIP", "s": (2027, 8, 26), "e": (2027, 8, 29), "city": "ATLANTA GA", "course": "EAST LAKE", "par": 70, "yds": 7440, "main": "#0A1E4A", "acc": "#FFD23C", "opp": False, "holes": [(15, 'THE ISLAND', 3, 215, 'WATER AROUND', "assets/h_tourchamp_0.png"), (18, 'THE FINISH', 5, 585, 'OVER THE LAKE', "assets/h_tourchamp_1.png"), (17, 'LAKE HOLE', 4, 445, 'WATER LEFT', "assets/h_tourchamp_2.png")]},
]
SCENES = ["assets/mcorner.png", "assets/mpond.png", "assets/mlane.png"]
AUGUSTA = [
    (1, "TEA OLIVE", 4, 445, "assets/fl1.png", "assets/h_masters_0.png"),
    (2, "PINK DOGWOOD", 5, 585, "assets/fl2.png", "assets/h_masters_1.png"),
    (3, "FLOWERING PEACH", 4, 350, "assets/fl3.png", "assets/h_masters_2.png"),
    (4, "FLWG CRAB APPLE", 3, 240, "assets/fl4.png", "assets/h_masters_3.png"),
    (5, "MAGNOLIA", 4, 495, "assets/fl5.png", "assets/h_masters_4.png"),
    (6, "JUNIPER", 3, 180, "assets/fl6.png", "assets/h_masters_5.png"),
    (7, "PAMPAS", 4, 450, "assets/fl7.png", "assets/h_masters_6.png"),
    (8, "YELLOW JASMINE", 5, 570, "assets/fl8.png", "assets/h_masters_7.png"),
    (9, "CAROLINA CHERRY", 4, 460, "assets/fl9.png", "assets/h_masters_8.png"),
    (10, "CAMELLIA", 4, 495, "assets/fl10.png", "assets/h_masters_9.png"),
    (11, "WHITE DOGWOOD", 4, 520, "assets/fl11.png", "assets/h_masters_10.png"),
    (12, "GOLDEN BELL", 3, 155, "assets/fl12.png", "assets/h_masters_11.png"),
    (13, "AZALEA", 5, 545, "assets/fl13.png", "assets/h_masters_12.png"),
    (14, "CHINESE FIR", 4, 440, "assets/fl14.png", "assets/h_masters_13.png"),
    (15, "FIRETHORN", 5, 550, "assets/fl15.png", "assets/h_masters_14.png"),
    (16, "REDBUD", 3, 170, "assets/fl16.png", "assets/h_masters_15.png"),
    (17, "NANDINA", 4, 450, "assets/fl17.png", "assets/h_masters_16.png"),
    (18, "HOLLY", 4, 465, "assets/fl18.png", "assets/h_masters_17.png"),
]

SB = "https://site.web.api.espn.com/apis/v2/scoreboard/header"
LB = "https://site.web.api.espn.com/apis/site/v2/sports/golf/leaderboard"
MON = ["JAN", "FEB", "MAR", "APR", "MAY", "JUN", "JUL", "AUG", "SEP", "OCT", "NOV", "DEC"]
CH = {"5x7": 7, "4x7": 7, "4x5": 5, "picopixel": 5}

def days(t):
    y, m, d = t[0], t[1], t[2]
    if m <= 2:
        y = y - 1
    era = y // 400
    yoe = y - era * 400
    doy = (153 * (m - 3 if m > 2 else m + 9) + 2) // 5 + d - 1
    return era * 146097 + yoe * 365 + yoe // 4 - yoe // 100 + doy - 719468

def today(ctx):
    return (ctx.now.unix - 5 * 3600) // 86400

def idle(ctx):
    # no tournament this week (Monday to Sunday): tour random courses instead
    t = today(ctx)
    for ev in EVENTS:
        if days(ev["s"]) - 3 <= t and t <= days(ev["e"]):
            return False
    return True

def pick(ctx):
    t = today(ctx)
    if idle(ctx):
        # a new course each minute, in a shuffled order that visits all of them
        return EVENTS[((ctx.now.unix // 60) * 13 + 5) % len(EVENTS)]
    want = ctx.inputs.get("week", "Main event") == "Opposite field event"
    main = None
    for ev in EVENTS:
        if days(ev["e"]) >= t and not ev["opp"]:
            main = ev
            break
    if main == None:
        return None
    if want:
        for ev in EVENTS:
            if ev["opp"] and ev["s"] == main["s"]:
                return ev
    return main

def fit(c, s, fonts, w):
    for f in fonts:
        if c.text_width(s, f) <= w:
            return s, f
    f = fonts[len(fonts) - 1]
    for n in range(len(s), 0, -1):
        if c.text_width(s[:n], f) <= w:
            return s[:n], f
    return "", f

def center(c, s, y, fonts, color, h, stroke = False):
    s, f = fit(c, s, fonts, 62)
    x = (64 - c.text_width(s, f)) // 2
    yy = y + (h - CH[f]) // 2
    if stroke:
        c.text_stroke(s, x, yy, f, color)
    else:
        c.text(s, x, yy, font = f, color = color)

def dates(ev):
    a, b = ev["s"], ev["e"]
    if a[1] == b[1]:
        return "%s %d-%d" % (MON[a[1] - 1], a[2], b[2])
    return "%s %d-%s %d" % (MON[a[1] - 1], a[2], MON[b[1] - 1], b[2])

def get(url, ttl, params = {}):
    r = http.get(url, params = params, ttl_seconds = ttl)
    if r["status_code"] != 200 or r["json"] == None:
        return None
    return r["json"]

FOLD = {"Å": "A", "å": "a", "ø": "o", "Ø": "O", "ö": "o", "é": "e", "á": "a", "í": "i", "ñ": "n", "ó": "o", "ú": "u", "ü": "u", "ä": "a", "É": "E", "Á": "A"}

def last(p):
    a = p.get("athlete", {}) or {}
    tm = p.get("team", {}) or {}
    n = a.get("lastName", "") or a.get("displayName", "") or tm.get("displayName", "")
    for k in FOLD:
        n = n.replace(k, FOLD[k])
    return n.upper()

def board(ctx, ev):
    t = today(ctx)
    if idle(ctx) and ctx.inputs.get("_demo", "") == "":
        return None
    if ctx.inputs.get("_demo", "") == "live":
        return {"round": "R3", "rows": [("1", "SCHEFFLER", "-14", "12"), ("T2", "MCILROY", "-12", "F"), ("T2", "ABERG", "-12", "14"), ("4", "FITZPATRICK", "-11", "F"), ("5", "MORIKAWA", "-9", "11"), ("T6", "YOUNG", "-8", "F"), ("T6", "SPIETH", "-8", "16"), ("8", "ROSE", "E", "F")]}
    if t < days(ev["s"]):
        return None
    sb = get(SB, 60, {"sport": "golf", "league": "pga"})
    if sb == None:
        return None
    eid = ""
    evs = []
    for sp in sb.get("sports", []) or []:
        for lg in sp.get("leagues", []) or []:
            evs += lg.get("events", []) or []
    for e in evs:
        if ev["key"] in e.get("name", "").upper():
            eid = str(e.get("id", ""))
    if eid == "":
        return None
    lb = get(LB, 60, {"league": "pga", "event": eid})
    if lb == None or not (lb.get("events", []) or []):
        return None
    comps = lb["events"][0].get("competitions", []) or []
    if not comps:
        return None
    st = comps[0].get("status", {}) or {}
    state = (st.get("type", {}) or {}).get("state", "")
    if state == "pre":
        return None
    ps = sorted(comps[0].get("competitors", []) or [], key = lambda p: p.get("sortOrder", 9999) or 9999)
    rows = []
    for p in ps[:8]:
        s = p.get("status", {}) or {}
        thru = s.get("thru", 0) or 0
        name = (s.get("type", {}) or {}).get("name", "")
        th = "F" if (thru >= 18 or name == "STATUS_FINISH") else ("-" if thru == 0 else str(int(thru)))
        rows.append((((s.get("position", {}) or {}).get("displayName", "") or "-"), last(p), ((p.get("score", {}) or {}).get("displayValue", "") or "E"), th))
    if not rows:
        return None
    return {"round": "FINAL" if state == "post" else "R%d" % int(st.get("period", 1) or 1), "rows": rows}

def bar(c, ev, left, right):
    c.rect(0, 0, 63, 6, fill = ev["main"])
    w = c.text_width(right, "4x5")
    s, f = fit(c, left, ["4x5", "picopixel"], 60 - w)
    c.text(s, 1, 1, font = f, color = "#FFFFFF")
    c.text(right, 63 - w, 1, font = "4x5", color = ev["acc"])

def done(c):
    c.fill("#000000")
    c.image("assets/generic.png", 0, 0)
    center(c, "SEE YOU IN 2028", 24, ["5x7", "4x7", "4x5", "picopixel"], "#FFFFFF", 8)

def event(c, ctx):
    ev = pick(ctx)
    if ev == None:
        return done(c)
    c.fill("#000000")
    if is_masters(ev):
        c.image(SCENES[(ctx.now.unix // 60) % 3], 0, 0)
        c.rect(0, 23, 63, 31, fill = "#03401F")
        c.hline(0, 22, 64, "#FFE030")
        return center(c, ev["course"] if idle(ctx) else ev["name"], 24, ["5x7", "4x7"], "#FFE030", 8)
    c.image(ev["img"], 0, 0)
    c.rect(0, 23, 63, 31, fill = ev["main"])
    c.hline(0, 23, 64, ev["acc"])
    center(c, ev["course"] if idle(ctx) else ev["name"], 24, ["5x7", "4x7", "4x5", "picopixel"], "#FFFFFF", 8)

def next_up(ctx):
    t = today(ctx)
    for ev in EVENTS:
        if days(ev["s"]) > t and not ev["opp"]:
            return ev["name"], days(ev["s"]) - t
    return "2028 SEASON", 0

def course(c, ctx, ev):
    c.fill("#000000")
    n = days(ev["s"]) - today(ctx)
    if idle(ctx):
        nm, d = next_up(ctx)
        bar(c, ev, nm, "%dD" % d if d > 0 else "")
    else:
        bar(c, ev, dates(ev), "LIVE" if n <= 0 else ("1 DAY" if n == 1 else "%dD" % n))
    center(c, ev["course"], 8, ["5x7", "4x7", "4x5", "picopixel"], ev["acc"], 7)
    if ev["par"] > 0:
        s = "PAR %d" % ev["par"]
        if ev["yds"] > 0:
            s = s + "  %d,%s Y" % (ev["yds"] // 1000, ("00" + str(ev["yds"] % 1000))[-3:])
        center(c, s, 17, ["4x7", "4x5", "picopixel"], "#FFFFFF", 7)
    else:
        center(c, "SETUP TBA", 17, ["4x7"], "#FFFFFF", 7)
    center(c, ev["city"], 26, ["4x5", "picopixel"], "#8FA0B4", 5)

def wrap2(c, s, w):
    out = [""]
    for word in s.split(" "):
        t = (out[-1] + " " + word) if out[-1] else word
        if c.text_width(t, "picopixel") <= w:
            out[-1] = t
        else:
            out.append(word)
    if len(out) == 2 and len(out[1]) == 1 and " " in out[0]:
        k = out[0].rfind(" ")
        out = [out[0][:k], out[0][k + 1:] + " " + out[1]]
    return out[:2]

def hole(c, ev, i):
    n, nick, par, yds, note, art = ev["holes"][i]
    c.fill("#000000")
    bar(c, ev, nick, "P%d" % par)
    c.image(art, 38, 8)
    s = str(n)
    c.text(s, 0, 9, font = "8x10", color = ev["acc"])
    x = c.text_width(s, "8x10") + 2
    if yds > 0:
        c.text(str(yds), x, 9, font = "4x5", color = "#FFFFFF")
        c.text("YDS", x, 15, font = "picopixel", color = "#8FA0B4")
    y = 21
    for line in wrap2(c, note, 37):
        c.text(line, 0, y, font = "picopixel", color = "#FFFFFF")
        y += 6

def is_masters(ev):
    return ev["key"] == "MASTERS"

# Masters week: all 18 holes take turns, three at a time, a new set each minute.
def mhole(c, ctx, j):
    n, nick, par, yds, flower, art = AUGUSTA[((ctx.now.unix // 60) % 6) * 3 + j]
    c.fill("#03301C")
    c.rect(0, 0, 63, 6, fill = "#0A6A3C")
    s, f = fit(c, nick, ["4x5", "picopixel"], 62)
    c.text(s, 1, 1, font = f, color = "#FFE030")
    c.image(flower, 0, 9)
    c.image(art, 38, 8)
    t = str(n)
    c.text(t, 30 - c.text_width(t, "5x7") // 2, 9, font = "5x7", color = "#FFFFFF")
    t = "P%d" % par
    c.text(t, 30 - c.text_width(t, "4x5") // 2, 18, font = "4x5", color = "#FFE030")
    t = str(yds)
    c.text(t, 30 - c.text_width(t, "4x5") // 2, 25, font = "4x5", color = "#FFFFFF")

# Masters leaderboard: white board, green letters, red numbers under par.
def mrows(c, b, start):
    c.fill("#F6F3E6")
    c.rect(0, 0, 63, 6, fill = "#0A5A34")
    c.text("LEADERS", 1, 1, font = "4x5", color = "#FFE030")
    w = c.text_width(b["round"], "4x5")
    c.text(b["round"], 63 - w, 1, font = "4x5", color = "#FFFFFF")
    y = 8
    for r in b["rows"][start:start + 4]:
        pos = r[0].lstrip("T")
        c.text(pos, 0, y, font = "picopixel", color = "#0A5A34")
        sw = c.text_width(r[2], "picopixel")
        c.text(r[2], 54 - sw, y, font = "picopixel", color = "#D01020" if r[2].startswith("-") else "#0A5A34")
        tw = c.text_width(r[3], "picopixel")
        c.text(r[3], 63 - tw, y, font = "picopixel", color = "#5A6A60")
        s, f = fit(c, r[1], ["4x5", "picopixel"], 55 - sw - 6)
        c.text(s, 6, y, font = f, color = "#063A22")
        y += 6
    for y in (13, 19, 25):
        c.hline(0, y, 64, "#C4D2C0")
    c.vline(4, 7, 25, "#C4D2C0")

def rows(c, ev, b, start):
    c.fill("#000000")
    bar(c, ev, ev["name"], b["round"])
    y = 8
    for r in b["rows"][start:start + 4]:
        col = "#FF4A4A" if r[2].startswith("-") else ("#6FA8FF" if r[2].startswith("+") else "#FFFFFF")
        pos = r[0].lstrip("T")
        c.text(pos, 0, y, font = "picopixel", color = ev["acc"])
        px = c.text_width(pos, "picopixel") + 2
        tw = c.text_width(r[3], "picopixel")
        c.text(r[3], 63 - tw, y, font = "picopixel", color = "#8FA0B4")
        sw = c.text_width(r[2], "picopixel")
        c.text(r[2], 54 - sw, y, font = "picopixel", color = col)
        s, f = fit(c, r[1], ["4x5", "picopixel"], 55 - sw - 1 - px)
        c.text(s, px, y, font = f, color = "#FFFFFF")
        y += 6

def page(c, ctx, i):
    ev = pick(ctx)
    if ev == None:
        return done(c)
    b = board(ctx, ev)
    if is_masters(ev):
        if b != None and i < 4 and len(b["rows"]) > (i - 2) * 4:
            return mrows(c, b, (i - 2) * 4)
        if i == 2:
            return course(c, ctx, ev)
        return mhole(c, ctx, i - 3)
    if b != None:
        if i == 2:
            return rows(c, ev, b, 0)
        if i == 3 and len(b["rows"]) > 4:
            return rows(c, ev, b, 4)
        if i == 3:
            return course(c, ctx, ev)
        return hole(c, ev, i - 4)
    if i == 2:
        return course(c, ctx, ev)
    return hole(c, ev, i - 3)

def p2(c, ctx):
    page(c, ctx, 2)

def p3(c, ctx):
    page(c, ctx, 3)

def p4(c, ctx):
    page(c, ctx, 4)

def p5(c, ctx):
    page(c, ctx, 5)
