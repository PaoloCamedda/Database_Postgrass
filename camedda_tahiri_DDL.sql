

CREATE TABLE utente
(
    nome_utente varchar (60) unique NOT NULL primary key,
    nascita date CHECK (EXTRACT(YEAR FROM AGE(CURRENT_DATE, nascita)) >= 18) ,
    mail_cell varchar (30),
    password varchar (30),
    tipo varchar (60) not null,
    portafoglio  numeric(10, 2),
    affiliate varchar (2),
    fragile varchar (2),
   unique(nome_utente,tipo),
    CHECK ((nome_utente is not null AND tipo = 'guest'and nascita is null and password is null and mail_cell is null and fragile is null and portafoglio is null ) OR 
	( tipo = 'registrato' or tipo ='streamer' AND mail_cell IS NOT NULL and password is not null and nascita is not null and portafoglio is not null))
);

CREATE TABLE hosting
(
    URL_ip varchar(60) PRIMARY KEY,
    amministratore varchar(60)    
);

CREATE TABLE canale
(
    nome_canale varchar (60) NOT NULL,
    streamer varchar (60) NOT NULL ,
    tipo varchar (60),
    immagine varchar (60),
    trailer varchar(60), 
    descrizione varchar (600),
    amministratore_canale varchar (60) not null references utente (nome_utente) on delete cascade , 
    URL_ip varchar (60) references hosting(URL_ip) on delete cascade,
    somma numeric(10, 2),
    data_pagamento date,
    CONSTRAINT PK_canale PRIMARY KEY (nome_canale),
    UNIQUE (streamer, nome_canale),
    unique(nome_canale,amministratore_canale),
FOREIGN KEY (streamer, tipo) REFERENCES utente(nome_utente,tipo)on delete cascade
    
);


CREATE TABLE social
(
    nome_social varchar(60),
    link varchar(60) NOT NULL,
    canale varchar(60) NOT NULL  references canale (nome_canale)on delete cascade ,
    CONSTRAINT PK_social PRIMARY KEY (link)
);



CREATE TABLE schedule
(
    streamer varchar(60) references utente (nome_utente) on delete cascade   ,
    data date,
    ora time,
    titolo varchar(60),   
     PRIMARY KEY (streamer,data,ora) 
);

CREATE TABLE live
(
    streamer varchar(60) REFERENCES utente(nome_utente)on delete cascade ,
    titolo varchar(60),
    categoria varchar(60),
    durata numeric(10),
    esclusiva varchar(2),
    fragile varchar(2),
    hastag_emoji varchar(60),
    data date not null,
    PRIMARY KEY (streamer, titolo, categoria),
	unique (streamer, titolo, categoria,durata),
	unique (streamer, titolo, categoria,esclusiva),
    CHECK (data <= CURRENT_DATE)
);
------------------------------------------------------------------
CREATE TABLE pagamento_passato
(
    canale varchar(60),
    admin varchar(60),
    host varchar(60)references hosting(URL_ip)on delete cascade,
    data date,
    importo numeric(10, 2),
    scadenza varchar(60),
    PRIMARY KEY (admin, canale, host, data),
    FOREIGN KEY (canale, admin) REFERENCES canale(nome_canale, amministratore_canale)on delete cascade
);

------------------------------------------------------------------
CREATE TABLE abbonamento_passato
(
    utente varchar(60) references utente(nome_utente)on delete cascade,
    canale varchar(60) references canale(nome_canale)on delete cascade,
    importo numeric(10,2),
    sub varchar(60),
    data_inizio date,
    data_fine date,
    PRIMARY KEY (utente, canale,data_inizio)
);



CREATE TABLE gestisce
(
    host varchar(60) references hosting(URL_ip)on delete cascade,
    canale varchar(60) references canale(nome_canale) on delete cascade,
    utente_fake varchar(60) ,
    data_inizio_gestione date not null,
    PRIMARY KEY (host, canale, utente_fake),
    foreign key (utente_fake) references utente (nome_utente) on delete cascade 
);
CREATE TABLE notifica
(
    streamer varchar(60),
    live varchar(60) ,
    categoria varchar(60) ,
    testo varchar(100),
    PRIMARY KEY (streamer, live, categoria),
    FOREIGN KEY (streamer, live, categoria) REFERENCES live (streamer, titolo, categoria)on delete cascade 
);

CREATE TABLE clip
(
    Streamer varchar(60),
    live varchar(60),
    categoria varchar(60),
    titolo varchar(60),
    num_visual numeric(10),
    canale varchar(60) references canale(nome_canale) on delete cascade,
    salvata varchar(2),
    PRIMARY KEY (Streamer, categoria, live,titolo),
    FOREIGN KEY (streamer, live, categoria) REFERENCES live (streamer, titolo, categoria) on delete cascade
);

CREATE TABLE video
(
    titolo_video varchar(60),
    live varchar(60),
    categoria varchar(60),
    streamer varchar(60),
    num_visual numeric(10, 2),
    esclusivo varchar(2),
    fragile  varchar(2),
    canale varchar(60) references canale(nome_canale) on delete cascade,
    salvato varchar(2),
    PRIMARY KEY (titolo_video, live, streamer, categoria),
    FOREIGN KEY (live, streamer, categoria) REFERENCES live(titolo, streamer, categoria) on delete cascade
);



CREATE TABLE utente_premium
(
    utente varchar(60),
    tipo varchar(60) ,
	canale varchar(60) references canale (nome_canale)on delete cascade,
    premium varchar(2),
    follow varchar(2),
    data date,
    sub varchar(60),
    importo numeric(10),
    PRIMARY KEY (utente, canale),
	FOREIGN KEY (utente,tipo) references utente (nome_utente,tipo )on delete cascade,
	unique(utente,canale,tipo),
	check (tipo <>'guest')
	
);




CREATE TABLE suggerite
(
    utente varchar(60),
    canale varchar(60),
    live varchar(60),
    categoria varchar(60),
    streamer varchar(60),
    PRIMARY KEY (utente, live, canale, categoria, streamer),
     FOREIGN KEY (utente,canale) REFERENCES utente_premium (utente,canale)on delete cascade,
     FOREIGN KEY (live, streamer, categoria) REFERENCES live (titolo, streamer, categoria)on delete cascade
);

CREATE TABLE donazione
(
    donatore varchar(60),
	tipo_donatore varchar(60),
    streamer varchar(60),
	tipo_streamer varchar(60),
    id_pagamento numeric(10, 2),
    metodo_pagamento varchar(60),
    somma numeric(10,2),
    testo_mesaggio varchar(60),
    PRIMARY KEY (donatore,streamer,id_pagamento),
    FOREIGN KEY (donatore,tipo_donatore) REFERENCES utente(nome_utente,tipo) on delete cascade,
    FOREIGN KEY (streamer,tipo_streamer) REFERENCES utente(nome_utente,tipo)on delete cascade,
	CHECK (tipo_donatore <> 'guest'),
    CHECK (tipo_streamer = 'streamer')
    
);



CREATE TABLE chat_privata
(
    utente varchar(60) NOT NULL,
    c_utente varchar (60),
	tipo varchar (60),
    streamer varchar(60),
    testo varchar(600),
    data date NOT NULL,
    primary key (utente,streamer,data),
    FOREIGN KEY (utente, c_utente) REFERENCES utente_premium(utente, canale)on delete cascade,
    FOREIGN KEY (streamer,tipo) REFERENCES utente(nome_utente,tipo)on delete cascade,
	 CHECK ( tipo <> 'guest')
);



CREATE TABLE messaggia
(
    mittente varchar(60),
    c_mittente varchar(60),
    destinatario varchar(60),
    c_destinatario varchar(60),
    testo varchar(600),
    data date,
    PRIMARY KEY (mittente, destinatario, data),
    FOREIGN KEY (mittente, c_mittente) REFERENCES Utente_premium(utente,canale) on delete cascade,
    FOREIGN KEY (destinatario, c_destinatario) REFERENCES Utente_premium(utente,canale) on delete cascade
);



CREATE TABLE votano
(
    utente varchar(60),
    canale varchar(60),
    live varchar(60),
    categoria varchar(60),
    streamer varchar(60),
    voto numeric(10),
    PRIMARY KEY (utente, live, canale, categoria, streamer)  ,
     FOREIGN KEY (utente,canale) REFERENCES utente_premium (utente,canale)  on delete cascade,
     FOREIGN KEY (live, streamer, categoria) REFERENCES live (titolo, streamer, categoria) on delete cascade
);


CREATE TABLE chat
(
    streamer varchar(60),
    live varchar(60),
	durata_live numeric(10),
    categoria varchar(60),
    testo varchar(100),
    emoji varchar(25),
    minuto numeric(10), 
	check (minuto<=durata_live),
    nome_utente varchar(60) REFERENCES utente (nome_utente) on delete cascade,
    PRIMARY KEY (streamer, live, categoria, minuto, nome_utente)  ,
    FOREIGN KEY (live, streamer, categoria,durata_live) REFERENCES live (titolo, streamer, categoria,durata)on delete cascade
    
);

CREATE TABLE ha_accesso
(
    utente varchar(60),
    canale varchar(60),
    live varchar(60),
    categoria varchar(60),
    streamer varchar(60),
    esclusiva varchar(2),
    PRIMARY KEY (utente, live, canale, categoria, streamer),
    FOREIGN KEY (utente,canale) REFERENCES utente_premium (utente,canale) on delete cascade,
    FOREIGN KEY (live, streamer, categoria,esclusiva) REFERENCES live (titolo, streamer, categoria,esclusiva)on delete cascade,
    CHECK (esclusiva= 'si')
    
    
);




CREATE TABLE guarda
(
    utente varchar(60) REFERENCES utente(nome_utente) on delete cascade,
    live varchar(60),
    categoria varchar(60),
    streamer varchar(60),
    PRIMARY KEY (utente, streamer, live, categoria),
    FOREIGN KEY (live, streamer, categoria) REFERENCES live (titolo, streamer, categoria) on delete cascade
);




CREATE TABLE invia
(
    streamer varchar(60),
    live varchar(60),
    categoria varchar(60),
    utente varchar(60),
    canale varchar(60) ,
    PRIMARY KEY (utente, canale, streamer, live, categoria),
    FOREIGN KEY (live, streamer, categoria) REFERENCES notifica(live, streamer, categoria) on delete cascade ,
    FOREIGN KEY (utente,canale) REFERENCES utente_premium (utente,canale)on delete cascade
    
);




    CREATE TABLE cerca
(
    utente varchar(60),
    streamer varchar(60),
    live varchar(60),
    categoria varchar(60),
    hastag_emoji varchar(60),
    PRIMARY KEY (utente, streamer, live, categoria,hastag_emoji),   
    FOREIGN KEY (utente) REFERENCES utente(nome_utente) ON DELETE CASCADE,
    FOREIGN KEY (streamer,live,categoria) REFERENCES live(streamer,titolo,categoria)on delete cascade
    
);

