-- Recuperação simples
SELECT * FROM Cliente;

-- Filtro
SELECT nome, telefone FROM Cliente WHERE tipo_cliente='PF';

-- Atributos derivados
SELECT os.id_ordem, SUM(oss.quantidade * oss.preco_unitario) AS total_ordem
FROM Ordem_Servico os
JOIN Ordem_Servico_Servico oss ON os.id_ordem = oss.id_ordem
GROUP BY os.id_ordem;

-- Ordenação
SELECT descricao, preco FROM Servico ORDER BY preco DESC;

-- Agrupamento com HAVING
SELECT f.nome, COUNT(os.id_ordem) AS total_ordens
FROM Funcionario f
JOIN Ordem_Servico os ON f.id_funcionario = os.id_funcionario
GROUP BY f.id_funcionario
HAVING total_ordens > 0;

-- Junção complexa
SELECT c.nome AS cliente, v.marca, v.modelo, os.status, SUM(oss.quantidade * oss.preco_unitario) AS total
FROM Ordem_Servico os
JOIN Cliente c ON os.id_cliente = c.id_cliente
JOIN Veiculo v ON os.id_veiculo = v.id_veiculo
JOIN Ordem_Servico_Servico oss ON os.id_ordem = oss.id_ordem
GROUP BY os.id_ordem;
