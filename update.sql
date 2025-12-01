-- ARQUIVO: update.sql
-- Objetivo: Atualizações e Exclusões de dados

-- 1. Aumentar preço do corte
UPDATE SERVICO SET valor_atual = 45.00 WHERE nome_servico = 'Corte Clássico';

-- 2. Atualizar telefone de cliente
UPDATE CLIENTE SET telefone = '(11) 90000-0000' WHERE nome = 'João da Silva';

-- 3. Finalizar atendimento
UPDATE AGENDAMENTO SET status = 'Concluído' WHERE id_agendamento = 1;

-- 4. Exclusões (DELETE)
DELETE FROM SERVICO WHERE nome_servico = 'Sobrancelha';
DELETE FROM AGENDAMENTO WHERE status = 'Cancelado';
DELETE FROM CLIENTE WHERE nome = 'Ana Pereira';