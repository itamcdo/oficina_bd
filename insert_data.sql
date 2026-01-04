USE oficina;

INSERT INTO Cliente (nome, telefone, email, tipo_cliente) VALUES
('João Silva','11999998888','joao@email.com','PF'),
('Oficina XYZ LTDA','1133332222','contato@xyz.com','PJ');

INSERT INTO Veiculo (id_cliente, marca, modelo, placa, ano) VALUES
(1,'Toyota','Corolla','ABC1234',2018),
(1,'Honda','Civic','XYZ5678',2020);

INSERT INTO Funcionario (nome, cargo, telefone, email) VALUES
('Carlos Mecânico','Mecânico','11911112222','carlos@oficina.com'),
('Ana Atendente','Atendente','11922223333','ana@oficina.com');

INSERT INTO Servico (descricao, preco) VALUES
('Troca de óleo', 150.00),
('Alinhamento', 200.00),
('Freio', 300.00);

INSERT INTO Ordem_Servico (id_cliente, id_veiculo, id_funcionario, status) VALUES
(1,1,1,'Aberta'),
(1,2,1,'Concluída');

INSERT INTO Ordem_Servico_Servico (id_ordem, id_servico, quantidade, preco_unitario) VALUES
(1,1,1,150.00),
(1,2,1,200.00),
(2,3,2,300.00);
