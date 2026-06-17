


--inserimento di un nuovo registrato

INSERT INTO utente (nome_utente, nascita, mail_cell, password, tipo, portafoglio, affiliate, fragile)
VALUES 
('Paperina', '1993-01-30', 'quapapa@live', 'm23nnfm,w', 'registrato', 500.00, 'no', 'si');


--rimozione di un utente 
DELETE FROM utente
WHERE nome_utente = 'Guest1';



--OP1 Controllare la qualifica affiliate
select nome_utente
from utente 
where tipo = 'streamer' and affiliate='si';


-- OP5 Eliminazione commenti offensivi di ogni contenuto sulla piattaforma
DELETE From chat
WHERE testo like '%cazz%' or testo like '%fancu%';

--OP11 Controllare gli streamer in ritardo con il pagamento hostin

select streamer
from canale
where EXTRACT(YEAR FROM (data_pagamento))-EXTRACT(YEAR FROM (CURRENT_DATE))>15;


--Trova gli streamre con eta tra 40 e 30 anni con più di 2 live in programma
select distinct utente.nome_utente , count(schedule.data) as live
from schedule join utente on schedule.streamer =utente.nome_utente 
where EXTRACT(YEAR FROM (CURRENT_DATE))-EXTRACT(YEAR FROM (Utente.nascita)) between 30 and 40 
group by utente.nome_utente
having count(schedule.data)>=2 
order by live