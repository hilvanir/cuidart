-- Cuidart — seed das tabelas já criadas no projeto Supabase "cuidart"
-- Rodar no SQL Editor do Supabase, DEPOIS de criar uma conta de login (Auth > Users)
-- e DEPOIS de confirmar que as 6 tabelas existem e estão vazias. Não inventa doses.
-- Perfis
insert into profiles (name, role, email, phone) values
('Hilvanir','Pai — visão completa','',''),
('Allana','Mãe — visão completa','',''),
('Dra. Thais','Neuropediatra','',''),
('Escola','Boletins, adaptações e rotina escolar','',''),
('Amanda','Fonoaudióloga','',''),
('Bruna Patrão','Neuropsicopedagoga','',''),
('Simone','Fonoaudióloga','',''),
('Mel','Musicoterapeuta','',''),
('Terapeuta Ocupacional','Terapia Ocupacional','',''),
('Psicóloga ABA','Psicóloga ABA — a partir de janeiro de 2027','','');
-- Medicações (sem doses — não foram informadas)
insert into medications (name, instructions) values
('Risperidona','Em gotas de manhã e em comprimido no início da noite'),
('Ritalina','Depois do almoço, antes da aula da programação didática das 13:00 — tira a fome, precisa almoçar direito antes'),
('Canabidiol (CBD)','Em gotas, de manhã');
-- Documentos
insert into documents (title, category, doc_date, summary) values
('Sequenciamento do Exoma Completo','Exame','2023-10-01','Variante provavelmente patogênica no gene ARID2, associada à síndrome de Coffin-Siris 6.'),
('Laudo PAC','Laudo','2024-03-01','Laudo da avaliação do Processamento Auditivo Central (TPAC).'),
('Receituário','Receituário','2024-04-01','Receituário da Dra. Thais com as medicações de uso contínuo.'),
('Relatório Escolar','Relatório Escolar','2024-06-01','Relatório da escola sobre o Arthur.');
-- Mural
insert into messages (author, kind, body) values
('Hilvanir e Allana','alerta','Tomar a ritalina depois de almoçar');
-- Rotina
insert into routine_items (title, time_text) values
('Acordar e higiene','07:00'),('Café da manhã','08:00'),('Escola','08:30'),
('Almoço','12:30'),('Lanche da tarde','16:00'),('Jantar','19:00'),('Dormir','21:00');
-- Agenda — primeiras ocorrências (a recorrência semanal continua no app e no Google Calendar)
insert into appointments (title, profile_name, starts_at, ends_at, location, notes) values
('Musicoterapia com Mel - Arthur','Mel','2026-12-10T17:30:00-03:00','2026-12-10T18:00:00-03:00','','Toda quinta-feira'),
('Neuropsicopedagoga com Bruna Patrão - Arthur','Bruna Patrão','2026-12-10T18:00:00-03:00','2026-12-10T18:50:00-03:00','Climet Especialidades, Rua Professor José Assad Atalla Junior, 396 - Jardim Oreana, Boituva - SP','Toda quinta-feira'),
('Fonoaudióloga com Simone - Arthur','Simone','2026-12-11T14:30:00-03:00','2026-12-11T15:00:00-03:00','','Toda sexta-feira'),
('Psicóloga ABA - Arthur','Psicóloga ABA','2027-01-07T16:00:00-03:00','2027-01-07T16:30:00-03:00','','Toda quinta-feira, a partir de janeiro de 2027');
