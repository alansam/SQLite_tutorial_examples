-- memory database

ATTACH DATABASE ':memory:' AS placenames;

CREATE TABLE IF NOT EXISTS placenames.names (
    nr        INTEGER PRIMARY KEY,
    spelt     TEXT,
    sounded   TEXT,
    latitude  REAL,
    longitude REAL
  );

INSERT INTO placenames.names (
    spelt,
    sounded,
    latitude,
    longitude
  )
  VALUES
    -- North
    ('Berwick',           'Berrick',            55.76868,   -2.00537),
    ('Alnwick',           'Annick',             55.41318,   -1.70563),
    ('Bamburgh',          'Bamburra',           55.60652,   -1.71704),
    ('Boulmer',           'Boomer',             55.42214,   -1.58123),
    ('Cowpen',            'Coopen',             55.12728,   -1.54033),
    ('Ulgham',            'Uffam',              55.22427,   -1.63567),
    ('Cambois',           'Cammis',             55.15758,   -1.52818),
    ('Prudhoe',           'Prudda',             54.96123,   -1.85321),
    ('Bellingham',        'Bellinjam',          55.14376,   -2.25517),
    ('Brougham',          'Broom',              54.64816,   -2.73191),
    ('Torpenhow',         'Trepenna',           54.74598,   -3.24052),
    ('Keswick',           'Kezzick',            54.60159,   -3.13871),
    ('Sedbergh',          'Sedber',             54.32380,   -2.52536),
    ('Guiseborough',      'Gizbra',             54.53514,   -1.05409),
    ('Rievaulx',          'Reevo',              54.25948,   -1.11542),
    ('Masham',            'Massum',             54.22271,   -1.65679),
    ('Knaresborough',     'Nairzbra',           54.01016,   -1.46964),
    ('Quernmore',         'Kwormer',            54.04156,   -2.74081),
    ('Haysham',           'Heesham',            54.04814,   -2.89223),
    ('Keighley',          'Keethly',            53.86730,   -1.90961),
    ('Goosnargh',         'Goozner',            53.85668,   -2.66541),
    ('Mytholmroyd',       'Mythumroyd',         53.73069,   -1.98247),
    ('Brough',            'Bruff',              53.72726,   -0.57018),
    ('Bacup',             'Baycup',             53.70282,   -2.20164),
    ('Tintwistle',        'Tinsel',             53.47155,   -1.97178),
    ('Meols',             'Mells',              53.40079,   -3.16333),
    ('Aigburth',          'Egbuth',             53.37570,   -2.94099),
    ('Altrincham',        'Oltringhum',         53.38810,   -2.35146),
    ('Eyam',              'Eem',                53.28421,   -1.67138),
    ('Cholmondeley',      'Chumly',             53.04972,   -2.66937),
    -- Southwest
    ('Warwick',           'Worrick',            52.28129,   -1.58735 ),
    ('Alcester',          'Olster',             52.21366,   -1.87098 ),
    ('Leominster',        'Lemster',            52.22707,   -2.74201 ),
    ('Worcester',         'Wooster',            52.19089,   -2.22107 ),
    ('Towcester',         'Toaster',            52.13196,   -0.98834 ),
    ('Gloucester',        'Gloster',            51.84855,   -2.16743 ),
    ('Bicester',          'Bister',             51.89664,   -1.14675 ),
    ('Berkeley',          'Barkly',             51.69129,   -2.45899 ),
    ('Marlborough',       'Mawlbra',            51.42203,   -1.73006 ),
    ('Frome',             'Froom',              51.22959,   -2.32487 ),
    ('Salisbury',         'Solzbry',            51.06864,   -1.79404 ),
    ('Beaminster',        'Bemminster',         50.80912,   -2.73902 ),
    ('Woolfardisworthy',  'Woolsery',           50.96433,   -4.37732 ),
    ('Puncknowle',        'Punnel',             50.69585,   -2.66034 ),
    ('Teignmouth',        'Tinmuth',            50.54760,   -3.50369 ),
    ('Fowey',             'Foy',                50.33637,   -4.63840 ),
    ('Mousehole',         'Mowzel',             50.08195,   -5.53959 ),
    -- Eastanglia
    ('Stiffkey',          'Stewkee',            52.94771,    0.93230 ),
    ('Happisburgh',       'Hayzbruh',           52.82246,    1.53226 ),
    ('Reepham',           'Reefum',             52.76261,    1.10996 ),
    ('Costessey',         'Cossy',              52.65916,    1.21013 ),
    ('Swaffham',          'Swoffum',            52.64681,    0.68853 ),
    ('Wisbech',           'Wizbeech',           52.66443,    0.16186 ),
    ('Norwich',           'Norridge',           52.62864,    1.29209 ),
    ('Postwick',          'Pozzick',            52.61976,    1.38908 ),
    ('Wymondham',         'Windum',             52.57022,    1.11291 ),
    ('Garboldisham',      'Garbulshum',         52.39775,    0.94811 ),
    ('Dunwich',           'Dunnitch',           52.27460,    1.62571 ),
    ('Bury St. Edmunds',  'Berry St. Edmunds',  52.24693,    0.71115 ),
    ('Leiston',           'Laystun',            52.20794,    1.57661 ),
    ('Haughley',          'Hawlee',             52.22123,    0.96560 ),
    ('Aldeburgh',         'Awlbra',             52.15205,    1.60138 ),
    -- South-east
    ('Woburn',            'Woebun',             51.98864,   -0.61904 ),
    ('Leighton Buzzard',  'Layton Buzzard',     51.91750,   -0.65783 ),
    ('Theydon Bois',      'Thaydun Boyz',       51.67142,    0.10078 ),
    ('Beaconsfield',      'Beckonsfield',       51.61034,   -0.64548 ),
    ('Meopham',           'Meppum',             51.36946,    0.36025 ),
    ('Stoke Poges',       'Stoke Poejiz',       51.54772,   -0.58520 ),
    ('Ewelme',            'Yooelm',             51.61898,   -1.07094 ),
    ('Wickhambreaux',     'Wickumbrew',         51.28736,    1.18392 ),
    ('Teynham',           'Tenum',              51.33297,    0.80789 ),
    ('Mereworth',         'Merryworth',         51.25859,    0.37635 ),
    ('Wrotham',           'Rootum',             51.30887,    0.31084 ),
    ('Ightham',           'Eyetum',             51.28619,    0.28486 ),
    ('Reigate',           'Ryegate',            51.24058,   -0.20561 ),
    ('Reading',           'Redding',            51.45689,   -0.97014 ),
    ('Tonbridge',         'Tunbrij',            51.19249,    0.27209 ),
    ('Guilford',          'Gilford',            51.23228,   -0.57630 ),
    ('Folkestone',        'Fokestun',           51.07994,    1.18095 ),
    ('Lympne',            'Lim',                51.07783,    1.02821 ),
    ('Cuckfield',         'Kookfield',          51.00650,   -0.14211 ),
    ('Slaugham',          'Slaffum',            51.05356,   -0.20044 ),
    ('Herstmonceux',      'Herstmonzoo',        50.88952,    0.32313 ),
    ('Firle',             'Firl',               50.84580,    0.08691 ),
    ('Steyning',          'Stenning',           50.88796,   -0.32814 ),
    ('Bosham',            'Bozzum',             50.83322,   -0.85070 ),
    ('Beaulieu',          'Bewlee',             50.81832,   -1.45188 ),
    ('Grenwich Meridian', 'Grenich Meridian',   51.47781,   -0.00147 )
  ;

SELECT
    rowid                       AS  'RowID',
    nr                          AS  'Number',
    spelt                       AS  'Name *',
    sounded                     AS  'Sounded',
    FORMAT('%10.5f', latitude)  AS  'º Latitude',
    FORMAT('%10.5f', longitude) AS  'º Longitude'
  FROM
    placenames.names
  ORDER BY
    spelt
  ;

.databases

.tables

