-- ARQUIVO: inserts.sql
-- Objetivo: Povoar o banco com dados iniciais

-- 1. Inserindo Clientes
INSERT INTO CLIENTE (nome, cpf, email, telefone, data_nascimento) VALUES 
('João da Silva', '111.111.111-11', 'joao@email.com', '(11) 99999-1111', '12/05/1990'),
('Maria Oliveira', '222.222.222-22', 'maria@email.com', '(11) 99999-2222', '20/10/1985'),
('Carlos Souza', '333.333.333-33', 'carlos@email.com', '(11) 99999-3333', '15/01/2000'),
('Ana Pereira', '444.444.444-44', 'ana@email.com', '(11) 97777-4444', '05/08/1995');

-- 2. Inserindo Barbeiros
INSERT INTO BARBEIRO (nome, telefone, turno) VALUES 
('Mestre Navalha', '(11) 98888-1111', 'Manhã'),
('Sr. Tesoura', '(11) 98888-2222', 'Tarde'),
('Barba Negra', '(11) 98888-3333', 'Noite');

-- 3. Inserindo Serviços
INSERT INTO SERVICO (nome_servico, descricao, valor_atual) VALUES 
('Corte Clássico', 'Corte tradicional com tesoura e acabamento', 40.00),
('Barba Modelada', 'Barba feita na navalha com toalha quente', 30.00),
('Combo Completo', 'Corte de cabelo + Barba terapia', 60.00),
('Sobrancelha', 'Limpeza e desenho de sobrancelha', 15.00);

-- 4. Inserindo Agendamentos
INSERT INTO AGENDAMENTO (data_hora, status, valor_cobrado, id_cliente, id_barbeiro, id_servico) VALUES 
('20/11/2023 10:00', 'Agendado', 40.00, 1, 1, 1),
('20/11/2023 14:30', 'Concluído', 60.00, 2, 2, 3),
('21/11/2023 09:00', 'Cancelado', 30.00, 3, 1, 2),
('21/11/2023 11:00', 'Agendado', 60.00, 1, 3, 3);