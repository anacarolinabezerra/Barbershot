-- ARQUIVO: select.sql
-- Objetivo: Relatórios e consultas no banco

-- Consulta 1: Agenda Completa (JOIN entre 4 tabelas)
SELECT 
    A.data_hora AS Data_Agendamento,
    C.nome AS Nome_Cliente,
    C.telefone AS Contato_Cliente,
    B.nome AS Nome_Barbeiro,
    S.nome_servico AS Servico_Realizado,
    S.valor_atual AS Valor,
    A.status
FROM AGENDAMENTO A
    JOIN CLIENTE C ON A.id_cliente = C.id_cliente
    JOIN BARBEIRO B ON A.id_barbeiro = B.id_barbeiro
    JOIN SERVICO S ON A.id_servico = S.id_servico;

-- Consulta 2: Apenas agendamentos Concluídos
SELECT * FROM AGENDAMENTO WHERE status = 'Concluído';

-- Consulta 3: Ranking de Preços
SELECT nome_servico, valor_atual FROM SERVICO ORDER BY valor_atual DESC;

-- Consulta 4: Produtividade dos Barbeiros
SELECT B.nome, COUNT(A.id_agendamento) AS Total FROM BARBEIRO B
JOIN AGENDAMENTO A ON B.id_barbeiro = A.id_barbeiro GROUP BY B.nome;