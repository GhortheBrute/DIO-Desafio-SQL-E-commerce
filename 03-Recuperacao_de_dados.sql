-- Recuperando os dados de todas as tabelas

SELECT * FROM categoria;

SELECT * FROM cliente;

SELECT * FROM cliente_pf;

SELECT * FROM cliente_pj;

SELECT * FROM endereco;

SELECT * FROM estoque;

SELECT * FROM fornecedor;

SELECT * FROM pagamento;

SELECT * FROM pedido;

SELECT * FROM pedido_produto;

SELECT * FROM produto;

SELECT * FROM produto_estoque;

SELECT * FROM produto_fornecedor;

SELECT * FROM produto_por_vendedor;

SELECT * FROM produto_variacao;

SELECT * FROM vendedor;

-- Recuperação mais detalhada dos clientes

-- Recuperar informações de produtos com categoria e variação maiores que R$ 100,00

SELECT
    c.Descricao AS Categoria,
    p.Descricao AS Produto,
    pv.Descricao AS Variacao,
    Preco
FROM produto_variacao pv
LEFT JOIN produto p USING(idProduto)
INNER JOIN categoria c USING(idCategoria)
WHERE Preco > 100.00
ORDER BY Preco DESC, pv.Descricao;

-- Buscar o nome completo/nome fantasia e o respectivo endereço dos clientes

SELECT
    -- COALESCE serve para retornar o primeiro valor não nulo, sendo útil para recuperar
    -- Ou o nome completo, ou o Nome Fantasia
    COALESCE(CONCAT(PNome, ' ', MNome, ' ', LNome), NomeFantasia) AS Nome_do_Cliente,
    -- Recuperação simples da localidade.
    CONCAT(Cidade, ' - ', Estado) AS Localidade
FROM cliente c
    -- Como a coluna possui o mesmo nome em ambas as tabelas, pode-se utilizar o USING
LEFT JOIN cliente_pf pf USING (idCliente)
LEFT JOIN cliente_pj pj USING(idCliente)
INNER JOIN endereco e USING(idEndereco);

-- Recuperar a estatística dos métodos de pagamento.

SELECT
    Metodo,
    COUNT(*) AS Quantidade
FROM pagamento pg
GROUP BY Metodo;

-- Recuperando a mesma informação, mas limitado à Status 'Aprovado'
SELECT
    Metodo,
    COUNT(*) AS Quantidade
FROM pagamento pg
GROUP BY Metodo, Status
HAVING Status = 'Aprovado'; -- Méto_do ineficiente de utilizar HAVING

SELECT
    idPedido,
    SUM(Valor) AS Total_Pago
FROM pagamento pg
WHERE Status = 'Aprovado'
GROUP BY idPedido
HAVING SUM(Valor) > 1000;