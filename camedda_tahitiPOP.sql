

INSERT INTO utente (nome_utente, nascita, mail_cell, password, tipo, portafoglio, affiliate, fragile)
VALUES 
('Guest1', NULL, NULL, NULL, 'guest', NULL, NULL, NULL),
('Guest2', NULL, NULL, NULL, 'guest', NULL, NULL, NULL),
('Guest3', NULL, NULL, NULL, 'guest', NULL, NULL, NULL),
('Paperino', '1990-01-01', 'Paperino@mail.com', 'pquaqua', 'streamer', 10000.00, 'si', 'no'),
('Topolino', '1985-02-15', 'topolino@mail.com', 'pmioabd2', 'streamer', 900.00, 'no', 'no'),
('minnie', '1992-03-20', 'mousdg@mail.com', 'password3', 'streamer', 500.00, 'si', 'si'),
('goku', '1990-04-10', 'goku@mail.com', '<asaffas', 'registrato', 100.00, 'no', 'si'),
('Pluto', '1988-05-25', 'pluto@mail.com', 'sdf458llo', 'registrato', 150.00, 'no', 'no'),
('Pippo', '1995-07-15', 'pippo@mail.com', '3pipp00n', 'registrato', 0.00, 'no', 'no'),
('Mario', '1983-09-01', 'Mario@mail.com', 'paregds6', 'registrato', 200.00, 'no', 'no');



INSERT INTO hosting (URL_ip, amministratore)
VALUES 
('host1', 'admin1'),
('host2', 'admin2'),
('host3', 'admin3')
;

INSERT INTO canale (nome_canale, streamer, tipo, immagine, trailer, descrizione, amministratore_canale, URL_ip, somma, data_pagamento)
VALUES 
('CanalePaperino', 'Paperino', 'streamer', 'Immagine1', 'Trailer1', 'Descrizione1', 'goku', 'host1', 1000.00, '2024-02-15'),
('CanaleTopolino', 'Topolino', 'streamer', 'Immagine2', 'Trailer2', 'Descrizione2', 'Pippo', 'host2', 500.00, '2024-02-15'),
('CanaleMinnie', 'minnie', 'streamer', 'Immagine3', 'Trailer3', 'Descrizione3', 'Mario', 'host3', 250.00, '2024-02-15');


INSERT INTO social (nome_social, link, canale)
VALUES 
('Facebook', 'https://www.facebook.com/CanalePaperino', 'CanalePaperino'),
('Twitter', 'https://twitter.com/CanalePaperino', 'CanalePaperino'),
('Instagram', 'https://www.instagram.com/CanalePaperino', 'CanalePaperino'),
('Facebook', 'https://www.facebook.com/CanaleTopolino', 'CanaleTopolino'),
('Twitter', 'https://twitter.com/CanaleTopolino', 'CanaleTopolino'),
('Instagram', 'https://www.instagram.com/CanaleTopolino', 'CanaleTopolino'),
('Facebook', 'https://www.facebook.com/CanaleMinnie', 'CanaleMinnie'),
('Twitter', 'https://twitter.com/CanaleMinnie', 'CanaleMinnie'),
('Instagram', 'https://www.instagram.com/CanaleMinnie', 'CanaleMinnie');


INSERT INTO schedule (streamer, data, ora, titolo)
VALUES 
('Paperino', '2024-02-15', '12:00:00', 'Tutorial di gioco in diretta'),
('Paperino', '2024-02-16', '14:30:00', 'Recensione delle ultime novità'),
('Paperino', '2024-02-17', '18:00:00', 'Domande e risposte con gli spettatori'),
('Topolino', '2024-02-15', '10:00:00', 'Giornata in diretta da Disneyland'),
('Topolino', '2024-02-16', '15:45:00', 'Topolino in cucina: Ricette del giorno'),
('Topolino', '2024-02-18', '20:30:00', 'Recensione film Disney'),
('minnie', '2024-02-15', '11:30:00', 'Live di makeup: Creazione di look unici'),
('minnie', '2024-02-17', '17:15:00', 'Chiacchierata e consigli di stile'),
('minnie', '2024-02-19', '22:00:00', 'Minnie risponde agli haters');



INSERT INTO live (streamer, titolo, categoria, durata, esclusiva, fragile, hastag_emoji, data)
VALUES 
('Paperino', 'Live di gioco', 'Gaming', 200.5, 'no', 'no', '#GamingFun', '2024-02-15'),
('Paperino', 'Recensione novità', 'Recensioni', 120.5, 'si', 'no', '#RecensioniTop', '2024-02-13'),
('Paperino', 'Q&A con gli spettatori', 'Intrattenimento', 230.0, 'no', 'no', '#DomandeRisposte', '2024-01-17'),
('Topolino', 'Live da Disneyland', 'Viaggi', 310.0, 'no', 'no', '#DisneyMagic', '2024-02-15'),
('Topolino', 'Cucinando con Topolino', 'Cucina', 200.5, 'no', 'si', '#TopolinoInCucina', '2024-02-05'),
('Topolino', 'Recensione film Disney', 'Recensioni', 120.5, 'si', 'no', '#DisneyFilm', '2024-01-18'),
('minnie', 'Live di makeup', 'Bellezza', 220.0, 'no', 'no', '#MakeupArt', '2024-02-15'),
('minnie', 'Chiacchierata di stile', 'Stile', 111.5, 'no', 'no', '#ChiacchiereDiStile', '2024-02-14'),
('minnie', 'Fashion Show', 'Moda', 211.5, 'si', 'si', '#FashionShow', '2024-01-19');




INSERT INTO pagamento_passato (canale, admin, host, data, importo, scadenza)
VALUES 
('CanalePaperino', 'goku', 'host1', '2024-02-15', 500.00, '2024-02-28'),
('CanalePaperino', 'goku', 'host1', '2024-02-16', 300.00, '2024-03-15'),
('CanalePaperino', 'goku', 'host1', '2024-02-17', 200.00, '2024-03-31'),
('CanaleTopolino', 'Pippo', 'host2', '2024-02-15', 250.00, '2024-02-28'),
('CanaleTopolino', 'Pippo', 'host2', '2024-02-16', 150.00, '2024-03-15'),
('CanaleTopolino', 'Pippo', 'host2', '2024-02-18', 100.00, '2024-03-31'),
('CanaleMinnie', 'Mario', 'host3', '2024-02-15', 125.00, '2024-02-28'),
('CanaleMinnie', 'Mario', 'host3', '2024-02-17', 75.00, '2024-03-15'),
('CanaleMinnie', 'Mario', 'host3', '2024-02-19', 50.00, '2024-03-31');

----------------------------------------------------------------------------------------------------------
INSERT INTO abbonamento_passato (utente, canale, importo, sub, data_inizio, data_fine)
VALUES 
('Paperino', 'CanalePaperino', 50.00, 'mensile', '2024-01-01', '2024-01-31'),
('Paperino', 'CanalePaperino', 100.00, 'trimestrale', '2023-12-01', '2024-02-29'),
('Topolino', 'CanaleTopolino', 75.00, 'mensile', '2024-01-15', '2024-02-14'),
('Topolino', 'CanaleTopolino', 150.00, 'annuale', '2024-01-01', '2025-01-01'),
('minnie', 'CanaleMinnie', 25.00, 'mensile', '2024-02-01', '2024-02-29'),
('minnie', 'CanaleMinnie', 50.00, 'trimestrale', '2024-01-01', '2024-03-31'),
('goku', 'CanalePaperino', 20.00, 'mensile', '2024-02-01', '2024-02-29'),
('goku', 'CanalePaperino', 40.00, 'trimestrale', '2024-01-01', '2024-03-31'),
('Pluto', 'CanaleTopolino', 30.00, 'mensile', '2024-02-15', '2024-03-14'),
('Pluto', 'CanaleTopolino', 60.00, 'semestrale', '2024-01-01', '2024-06-30');

--------------------------------------------------------------------------------------------------

INSERT INTO notifica (streamer, live, categoria, testo)
VALUES 
('Paperino', 'Live di gioco', 'Gaming', 'Nuova live di gioco in diretta! Non perdertela!'),
('Topolino', 'Live da Disneyland', 'Viaggi', 'Unisciti a noi per un avventura magica da Disneyland!'),
('minnie', 'Fashion Show', 'Moda', 'Il fashion show sta per iniziare! Scopri le ultime tendenze di moda!'),
('Paperino', 'Recensione novità', 'Recensioni', 'Scopri le nostre opinioni sulle ultime novità!'),
('Topolino', 'Cucinando con Topolino', 'Cucina', 'Vieni a cucinare con noi! Oggi imparerai una ricetta speciale!'),
('minnie', 'Chiacchierata di stile', 'Stile', 'Stiamo per parlare di stile e bellezza! Unisciti a noi!'),
('Paperino', 'Q&A con gli spettatori', 'Intrattenimento', 'Hai domande per me? Vi aspetto per una sessione di domande e risposte!'),
('Topolino', 'Recensione film Disney', 'Recensioni', 'Oggi parleremo dei migliori film Disney di sempre! Non mancare!'),
('minnie', 'Live di makeup', 'Bellezza', 'Vieni a scoprire i miei segreti di makeup!');



INSERT INTO clip (Streamer, live, categoria, titolo, num_visual, canale, salvata)
VALUES 
('Paperino', 'Live di gioco', 'Gaming', 'Clip1', 1000, 'CanalePaperino', 'si'),
('Paperino', 'Recensione novità', 'Recensioni', 'Clip2', 800, 'CanalePaperino', 'no'),
('Topolino', 'Live da Disneyland', 'Viaggi', 'Clip3', 1200, 'CanaleTopolino', 'si'),
('Topolino', 'Cucinando con Topolino', 'Cucina', 'Clip4', 900, 'CanaleTopolino', 'no'),
('minnie', 'Live di makeup', 'Bellezza', 'Clip5', 1100, 'CanaleMinnie', 'si'),
('minnie', 'Chiacchierata di stile', 'Stile', 'Clip6', 750, 'CanaleMinnie', 'no'),
('Paperino', 'Live di gioco', 'Gaming', 'Clip7', 950, 'CanalePaperino', 'si'),
('Topolino', 'Recensione film Disney', 'Recensioni', 'Clip8', 850, 'CanaleTopolino', 'si'),
('minnie', 'Fashion Show', 'Moda', 'Clip9', 1000, 'CanaleMinnie', 'no'),
('Paperino', 'Q&A con gli spettatori', 'Intrattenimento', 'Clip10', 700, 'CanalePaperino', 'si');



INSERT INTO video (titolo_video, live, categoria, streamer, num_visual, esclusivo, fragile, canale, salvato)
VALUES
('Video1', 'Live di gioco', 'Gaming', 'Paperino', 5000, 'si', 'no', 'CanalePaperino', 'si'),
('Video2', 'Recensione novità', 'Recensioni', 'Paperino', 3000, 'no', 'no', 'CanalePaperino', 'si'),
('Video3', 'Q&A con gli spettatori', 'Intrattenimento', 'Paperino', 2000, 'no', 'no', 'CanalePaperino', 'no'),
('Video4', 'Live da Disneyland', 'Viaggi', 'Topolino', 4500, 'si', 'no', 'CanaleTopolino', 'no'),
('Video5', 'Cucinando con Topolino', 'Cucina', 'Topolino', 2700, 'no', 'si', 'CanaleTopolino', 'si'),
('Video6', 'Recensione film Disney', 'Recensioni', 'Topolino', 1800, 'si', 'no', 'CanaleTopolino', 'no'),
('Video7', 'Live di makeup', 'Bellezza', 'minnie', 4000, 'no', 'no', 'CanaleMinnie', 'si'),
('Video8', 'Chiacchierata di stile', 'Stile', 'minnie', 2400, 'no', 'no', 'CanaleMinnie', 'si'),
('Video9', 'Fashion Show', 'Moda', 'minnie', 1600, 'si', 'si', 'CanaleMinnie', 'no'),
('Video10', 'Live di gioco', 'Gaming', 'Paperino', 3500, 'no', 'no', 'CanalePaperino', 'si');





INSERT INTO utente_premium (utente, tipo, canale, premium, follow, data, sub, importo)
VALUES 
('Paperino', 'streamer', 'CanalePaperino', 'si', 'no', '2024-02-15', 'sub4', 40.00),
('Topolino', 'streamer', 'CanaleTopolino', 'si', 'si', '2024-02-15', 'sub5', 50.00),
('minnie', 'streamer', 'CanaleMinnie', 'si', 'no', '2024-02-15', 'sub6', 60.00),
('goku', 'registrato', 'CanalePaperino', 'si', 'si', '2024-02-15', 'sub7', 70.00),
('Pluto', 'registrato', 'CanaleTopolino', 'si', 'no', '2024-02-15', 'sub8', 80.00),
('Pippo', 'registrato', 'CanaleMinnie', 'si', 'si', '2024-02-15', 'sub9', 90.00),
('Mario', 'registrato', 'CanalePaperino', 'si', 'si', '2024-02-15', 'sub10', 100.00),
('Paperino', 'streamer', 'CanaleMinnie', 'si', 'si', '2024-02-01', 'sub11', 120.00);


INSERT INTO suggerite (utente, canale, live, categoria, streamer)
VALUES 
('goku', 'CanalePaperino', 'Live di gioco', 'Gaming', 'Paperino'),
('Paperino', 'CanaleMinnie', 'Live di makeup', 'Bellezza', 'minnie'),
('Mario', 'CanalePaperino', 'Live di gioco', 'Gaming', 'Paperino'),
('Pluto', 'CanaleTopolino', 'Cucinando con Topolino', 'Cucina', 'Topolino'),
('goku', 'CanalePaperino', 'Recensione novità', 'Recensioni', 'Paperino');


INSERT INTO donazione (donatore, tipo_donatore, streamer, tipo_streamer, id_pagamento, metodo_pagamento, somma, testo_mesaggio)
VALUES 

('goku', 'registrato', 'Paperino', 'streamer', 4, 'PayPal', 25.00, 'Supporto per il live di oggi'),
('Pluto', 'registrato', 'Topolino', 'streamer', 5, 'PayPal', 30.00, 'Per il fantastico live da Disneyland'),
('Pippo', 'registrato', 'minnie', 'streamer', 6, 'Credit Card', 40.00, 'Apprezzamento per la chiacchierata di stile'),
('Mario', 'registrato', 'Paperino', 'streamer', 7, 'Bitcoin', 35.00, 'Per la recensione delle ultime novità'),
('Paperino', 'streamer', 'Topolino', 'streamer', 8, 'PayPal', 45.00, 'Supporto per la cucina con Topolino'),
('minnie', 'streamer', 'minnie', 'streamer', 9, 'Credit Card', 50.00, 'Grazie per il live di makeup'),
('Topolino', 'streamer', 'Paperino', 'streamer', 10, 'PayPal', 55.00, 'Per la recensione dei film Disney');




INSERT INTO chat_privata (utente, c_utente, tipo, streamer, testo, data)
VALUES 
('Paperino', 'CanaleMinnie', 'streamer', 'minnie', 'Ciao Minnie, come va?', '2024-02-11'),
('goku', 'CanalePaperino', 'streamer', 'Paperino', 'Ciao Paperiono, quando sarà il prossimo live di makeup?', CURRENT_DATE),
('Paperino', 'CanalePaperino', 'registrato', 'goku', 'Ciao Goku, il prossimo live di makeup sarà domani alle 18:00!', '2024-02-01'),
('Pluto', 'CanaleTopolino', 'streamer', 'Topolino', 'Ciao Topolino, hai in programma qualche live oggi?', CURRENT_DATE),
('Topolino', 'CanaleTopolino', 'registrato', 'Pluto', 'Ciao Pluto, sì farò un live di gioco alle 15:00!', '2024-02-12');





INSERT INTO messaggia (mittente, c_mittente, destinatario, c_destinatario, testo, data)
VALUES 
('Paperino', 'CanaleMinnie', 'minnie', 'CanaleMinnie', 'Ciao Topolina, come stai?', '2024-02-15'),
('minnie', 'CanaleMinnie', 'Paperino', 'CanaleMinnie', 'Ciao Paperino, tutto bene grazie!', '2024-02-15'),
('Pluto', 'CanaleTopolino', 'Topolino', 'CanaleTopolino', 'Ciao Topolino, hai visto l ultimo film Disney?', '2024-02-16'),
('Topolino', 'CanaleTopolino', 'Pluto', 'CanaleTopolino', 'Ciao Pluto, sì l ho visto! È fantastico!', '2024-02-16'),
('goku', 'CanalePaperino', 'Paperino', 'CanalePaperino', 'Ciao Paperino, ti va di fare una live insieme domani?', '2024-02-17'),
('Paperino', 'CanalePaperino', 'goku', 'CanalePaperino', 'Certo Goku, mi piacerebbe! Che argomento preferisci?', '2024-02-17');









INSERT INTO votano (utente, canale, live, categoria, streamer, voto)
VALUES
    ('Mario', 'CanalePaperino', 'Live di gioco', 'Gaming', 'Paperino', 9),
    ('Pluto', 'CanaleTopolino', 'Live da Disneyland', 'Viaggi', 'Topolino', 8),
    ('goku',  'CanalePaperino', 'Live di gioco', 'Gaming', 'Paperino', 7),
    ('Pippo', 'CanaleMinnie', 'Live di makeup', 'Bellezza', 'minnie', 6),
    ('Paperino', 'CanaleMinnie', 'Live di makeup', 'Bellezza', 'minnie', 10),
    ('Pluto', 'CanaleTopolino', 'Cucinando con Topolino', 'Cucina' ,'Topolino', 2);
	




INSERT INTO chat (streamer, live, durata_live, categoria, testo, emoji, minuto, nome_utente)
VALUES
('Paperino', 'Live di gioco', 200.5, 'Gaming', 'Che divertimento!', '😄', 7, 'Guest1'),
('Topolino', 'Cucinando con Topolino', 200.5, 'Cucina', 'Questa ricetta è fantastica!', '👨‍🍳', 30, 'Guest2'),
('minnie', 'Live di makeup', 220.0, 'Bellezza', 'Mi piace molto il tuo trucco!', '💄', 45, 'Guest3'),
('Paperino', 'Recensione novità', 120.5, 'Recensioni', 'Dovreste assolutamente provare questo gioco!', '🎮', 60, 'Paperino'),
('Topolino', 'Recensione film Disney', 120.5, 'Recensioni', 'Il film è davvero magico!', '🎥', 75, 'Topolino'),
('minnie', 'Fashion Show', 211.5, 'Moda', 'Questo vestito è bellissimo!', '👗', 90, 'minnie'),
('Paperino', 'Q&A con gli spettatori', 230.0, 'Intrattenimento', 'Grazie a tutti per le domande!', '🎤', 105, 'Paperino'),
('Topolino', 'Live da Disneyland', 310.0, 'Viaggi', 'Disneyland è il posto più magico sulla terra!', '🏰', 120, 'Topolino'),
('minnie', 'Chiacchierata di stile', 111.5, 'Stile', 'Qual è il tuo marchio preferito?', '👠', 13, 'minnie'),
('Paperino', 'Recensione novità', 120.5, 'Recensioni', 'Questa è la migliore novità di sempre!', '🎉', 15, 'Guest1');




INSERT INTO ha_accesso (utente, canale, live, categoria, streamer, esclusiva)
VALUES 
('Mario', 'CanalePaperino', 'Recensione novità', 'Recensioni', 'Paperino', 'si'),
('goku', 'CanalePaperino', 'Recensione novità', 'Recensioni', 'Paperino', 'si'),
('Pippo', 'CanaleMinnie', 'Fashion Show', 'Moda' ,'minnie', 'si'),
('Pluto', 'CanaleTopolino', 'Recensione film Disney', 'Recensioni', 'Topolino', 'si');




INSERT INTO guarda (utente, live, categoria, streamer)
VALUES 
('Guest1', 'Live di gioco', 'Gaming', 'Paperino'),
('Guest2', 'Recensione novità', 'Recensioni', 'Paperino'),
('Guest3', 'Q&A con gli spettatori', 'Intrattenimento', 'Paperino'),
('goku', 'Live da Disneyland', 'Viaggi', 'Topolino'),
('Pluto', 'Cucinando con Topolino', 'Cucina', 'Topolino'),
('Pippo', 'Recensione film Disney', 'Recensioni', 'Topolino'),
('minnie', 'Live di makeup', 'Bellezza', 'minnie'),
('Mario', 'Chiacchierata di stile', 'Stile', 'minnie'),
('Topolino', 'Fashion Show', 'Moda', 'minnie'),
('Paperino', 'Live di gioco', 'Gaming', 'Paperino');





INSERT INTO cerca (utente, streamer, live, categoria, hastag_emoji)
VALUES 
('Paperino', 'Paperino', 'Live di gioco', 'Gaming', '#GamingFun'),
('Paperino', 'Paperino', 'Recensione novità', 'Recensioni', '#RecensioniTop'),
('Topolino', 'Topolino', 'Live da Disneyland', 'Viaggi', '#DisneyMagic'),
('Topolino', 'Topolino', 'Cucinando con Topolino', 'Cucina', '#TopolinoInCucina'),
('minnie', 'minnie', 'Live di makeup', 'Bellezza', '#MakeupArt'),
('minnie', 'minnie', 'Chiacchierata di stile', 'Stile', '#ChiacchiereDiStile'),
('goku', 'Paperino', 'Live di gioco', 'Gaming', '#GamingFun'),
('Pluto', 'Topolino', 'Cucinando con Topolino', 'Cucina', '#TopolinoInCucina'),
('Pippo', 'Topolino', 'Recensione film Disney', 'Recensioni', '#DisneyFilm'),
('Mario', 'minnie', 'Fashion Show', 'Moda', '#FashionShow'),
('Guest1', 'Topolino', 'Cucinando con Topolino', 'Cucina', '#TopolinoInCucina'),
('Guest2', 'Paperino', 'Live di gioco', 'Gaming', '#FashionShow'),
('Guest3', 'minnie', 'Live di makeup', 'Bellezza', '#MakeupArt'),
('minnie', 'Topolino', 'Live da Disneyland', 'Viaggi', '#DisneyMagic');






INSERT INTO invia (streamer, live, categoria, utente, canale)
VALUES 
    ('Paperino', 'Live di gioco', 'Gaming', 'Mario', 'CanalePaperino'),
    ('Paperino', 'Live di gioco', 'Gaming', 'goku', 'CanalePaperino'),
    ('Topolino', 'Cucinando con Topolino', 'Cucina', 'Pluto', 'CanaleTopolino'),
    ('minnie', 'Chiacchierata di stile', 'Stile', 'minnie', 'CanaleMinnie'),
    ('minnie', 'Chiacchierata di stile', 'Stile', 'Paperino', 'CanaleMinnie');







INSERT INTO gestisce (host, canale, utente_fake, data_inizio_gestione)
VALUES 
    ('host1', 'CanalePaperino', 'Guest1', '2024-02-15 12:50:00' ),
    ('host2', 'CanaleTopolino', 'Guest1', '2024-02-16 12:30:00'),
    ('host3', 'CanaleMinnie', 'Guest3', '2024-02-17 12:40:00'),
    ('host2', 'CanalePaperino', 'Guest2', '2024-02-18 15:40:00'),
    ('host2', 'CanaleTopolino', 'Guest3', '2024-02-19 17:10:00'),
    ('host3', 'CanaleMinnie', 'Guest1', '2024-02-20 18:20:00'),
    ('host1', 'CanalePaperino', 'Guest3', '2024-02-21 15:40:00'),
    ('host2', 'CanaleTopolino', 'Guest2', '2024-02-22 16:20:00'),
    ('host3', 'CanaleMinnie', 'Guest2', '2024-02-23 17:32:00'),
    ('host1', 'CanalePaperino', 'Guest2', '2024-02-24 17:50:00');