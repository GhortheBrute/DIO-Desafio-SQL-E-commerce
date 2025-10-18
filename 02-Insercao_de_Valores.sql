-- Valores de inserção criados por IA

-- Seleciona o Schema para uso
USE desafio_dio_ecommerce;

-- 1. Categorias (com hierarquia)
INSERT INTO categoria (idCategoria, Descricao, idCategoriaPai) VALUES
                                                                   (1, 'Eletrônicos', NULL),
                                                                   (2, 'Moda', NULL),
                                                                   (3, 'Casa e Cozinha', NULL),
                                                                   (4, 'Livros', NULL),
                                                                   (5, 'Smartphones', 1),
                                                                   (6, 'Notebooks', 1),
                                                                   (7, 'Camisetas', 2),
                                                                   (8, 'Calças', 2),
                                                                   (9, 'Eletrodomésticos', 3),
                                                                   (10, 'Ficção Científica', 4);

-- 2. Endereços
INSERT INTO endereco (Rua, Numero, Bairro, Cidade, Estado, CEP, Complemento) VALUES
                                                                                 ('Rua das Flores', 123, 'Centro', 'São Paulo', 'SP', '01001000', 'Apto 101'),
                                                                                 ('Avenida Brasil', 456, 'Copacabana', 'Rio de Janeiro', 'RJ', '22020001', NULL),
                                                                                 ('Rua da Praia', 789, 'Boa Viagem', 'Recife', 'PE', '51011000', 'Casa B'),
                                                                                 ('Avenida Paulista', 1578, 'Bela Vista', 'São Paulo', 'SP', '01310200', 'Conjunto 82'),
                                                                                 ('Rua 24 Horas', 10, 'Centro Cívico', 'Curitiba', 'PR', '80530000', NULL),
                                                                                 ('Avenida Afonso Pena', 2000, 'Funcionários', 'Belo Horizonte', 'MG', '30130005', 'Sala 503'),
                                                                                 ('Rua dos Navegantes', 300, 'Pina', 'Recife', 'PE', '51021010', 'Apto 2201'),
                                                                                 ('Avenida Sete de Setembro', 3500, 'Batel', 'Curitiba', 'PR', '80240000', 'Loja 12');

-- 3. Estoques (Locais Físicos)
INSERT INTO estoque (Local) VALUES
                                ('Galpão Principal - SP'),
                                ('Centro de Distribuição - RJ'),
                                ('Depósito Regional - PR');

-- 4. Fornecedores
INSERT INTO fornecedor (RazaoSocial, CNPJ) VALUES
                                               ('Global Eletrônicos S.A.', '11222333000144'),
                                               ('Editora Saber Infinito Ltda.', '44555666000177'),
                                               ('Vest Bem Confecções', '77888999000100'),
                                               ('Casa & Cia Utilidades', '12345678000199');

-- 5. Vendedores (Marketplace)
INSERT INTO vendedor (RazaoSocial, CNPJ, Local) VALUES
                                                    ('Tech Vendas Online', '99888777000166', 'São Paulo'),
                                                    ('Book Store Digital', '66555444000133', 'Curitiba'),
                                                    ('Outlet da Moda', '33222111000100', 'Belo Horizonte');

-- 6. Clientes (Tabela Base)
-- Inserindo 8 clientes, 5 PF e 3 PJ
INSERT INTO cliente (idEndereco, Telefone, Email, TipoCliente) VALUES
                                                                   (1, '11987654321', 'maria.santos@email.com', 'PF'),
                                                                   (2, '21912345678', 'joao.almeida@email.com', 'PF'),
                                                                   (3, '81988887777', 'ana.ribeiro@email.com', 'PF'),
                                                                   (4, '1133334444', 'contato@techsolutions.com', 'PJ'),
                                                                   (5, '41999998888', 'beatriz.lima@email.com', 'PF'),
                                                                   (6, '3132221111', 'compras@construtoraglobal.com', 'PJ'),
                                                                   (7, '81987651234', 'juliana.barbosa@email.com', 'PF'),
                                                                   (8, '4130302020', 'adm@graficarapida.com.br', 'PJ');

-- 7. Clientes PF (Especialização)
INSERT INTO cliente_pf (idCliente, CPF, PNome, MNome, LNome, DataNascimento) VALUES
                                                                                 (1, '12345678901', 'Maria', 'Silva', 'Santos', '1990-05-15'),
                                                                                 (2, '98765432109', 'João', 'Pereira', 'Almeida', '1985-11-20'),
                                                                                 (3, '11122233344', 'Ana', 'Costa', 'Ribeiro', '2000-01-30'),
                                                                                 (5, '99988877766', 'Beatriz', 'Oliveira', 'Lima', '1998-03-25'),
                                                                                 (7, '77788899900', 'Juliana', 'Rodrigues', 'Barbosa', '1995-09-05');

-- 8. Clientes PJ (Especialização)
INSERT INTO cliente_pj (idCliente, CNPJ, RazaoSocial, NomeFantasia) VALUES
                                                                        (4, '55666777000188', 'Tech Solutions e Consultoria Ltda', 'Tech Solutions'),
                                                                        (6, '33222111000100', 'Construtora Global Engenharia S.A.', 'Global Engenharia'),
                                                                        (8, '10203040000150', 'Gráfica Rápida Curitiba ME', 'Gráfica Rápida');

-- 9. Produtos (Container genérico)
INSERT INTO produto (idCategoria, Descricao, Valor) VALUES
                                                        (5, 'Smartphone Modelo X', 2500.00),
                                                        (6, 'Notebook Pro Edition', 5500.00),
                                                        (7, 'Camiseta Básica Gola V', 79.90),
                                                        (10, 'Crônicas de Gelo e Fogo', 199.90),
                                                        (9, 'Air Fryer 5L Digital', 450.00);

-- 10. Variações de Produtos (SKUs)
INSERT INTO produto_variacao (idProduto, SKU, Descricao, Preco) VALUES
-- Variações do Smartphone (idProduto=1)
(1, 'SPX-PT-128', 'Cor: Preto, Armazenamento: 128GB', 2499.90),
(1, 'SPX-PT-256', 'Cor: Preto, Armazenamento: 256GB', 2899.90),
(1, 'SPX-AZ-128', 'Cor: Azul, Armazenamento: 128GB', 2499.90),
-- Variações do Notebook (idProduto=2)
(2, 'NBP-CZ-16-512', 'Cor: Cinza Espacial, RAM: 16GB, SSD: 512GB', 5499.00),
(2, 'NBP-CZ-32-1TB', 'Cor: Cinza Espacial, RAM: 32GB, SSD: 1TB', 6999.00),
-- Variações da Camiseta (idProduto=3)
(3, 'CMV-BR-P', 'Cor: Branca, Tamanho: P', 79.90),
(3, 'CMV-BR-M', 'Cor: Branca, Tamanho: M', 79.90),
(3, 'CMV-BR-G', 'Cor: Branca, Tamanho: G', 89.90),
(3, 'CMV-PT-M', 'Cor: Preta, Tamanho: M', 79.90),
(3, 'CMV-PT-G', 'Cor: Preta, Tamanho: G', 89.90),
-- Variações do Livro (idProduto=4)
(4, 'CGF-CP-PTBR', 'Capa Comum, Idioma: Português', 199.90),
(4, 'CGF-CD-PTBR', 'Capa Dura, Idioma: Português', 289.90),
-- Variação da Air Fryer (idProduto=5)
(5, 'AF5-PT-220V', 'Cor: Preta, Voltagem: 220V', 449.99);

-- 11. Estoque de Produtos (baseado nas variações/SKUs)
INSERT INTO produto_estoque (idVariacao, idEstoque, Quantidade) VALUES
                                                                    (1, 1, 50), (2, 1, 25), (3, 1, 40), -- Smartphones no Galpão SP
                                                                    (4, 1, 30), (5, 1, 10),             -- Notebooks no Galpão SP
                                                                    (6, 2, 100), (7, 2, 150), (8, 2, 120), -- Camisetas Brancas no CD RJ
                                                                    (9, 2, 150), (10, 2, 110),            -- Camisetas Pretas no CD RJ
                                                                    (11, 3, 80), (12, 3, 40),             -- Livros no Depósito PR
                                                                    (13, 1, 60), (13, 3, 25);            -- Air Fryer no Galpão SP e no Depósito PR

-- 12. Produtos e Fornecedores
INSERT INTO produto_fornecedor (idFornecedor, idProduto) VALUES
                                                             (1, 1), (1, 2), (1, 5), -- Global Eletrônicos
                                                             (2, 4),                 -- Editora Saber Infinito
                                                             (3, 3),                 -- Vest Bem Confecções
                                                             (4, 5);                 -- Casa & Cia também fornece a Air Fryer

-- 13. Produtos por Vendedor (Marketplace)
-- Vendedor 1 vende eletrônicos
INSERT INTO produto_por_vendedor (idVendedor, idProduto, Quantidade) VALUES
                                                                         (1, 1, 15), -- Tech Vendas Online vende o "Smartphone Modelo X"
                                                                         (1, 2, 5);  -- Tech Vendas Online vende o "Notebook Pro Edition"
-- Vendedor 2 vende livros
INSERT INTO produto_por_vendedor (idVendedor, idProduto, Quantidade) VALUES
    (2, 4, 50); -- Book Store Digital vende "Crônicas de Gelo e Fogo"
-- Vendedor 3 vende moda
INSERT INTO produto_por_vendedor (idVendedor, idProduto, Quantidade) VALUES
    (3, 3, 200);-- Outlet da Moda vende a "Camiseta Básica Gola V"

-- 14. Pedidos (com totais já calculados)
-- Pedido 1
INSERT INTO pedido (Status, Descricao, idCliente, Frete, SubTotal, ValorTotal, DataPedido) VALUES
    ('Entregue', 'Compra de eletrônicos pessoal', 1, 25.50, 2898.90, 2924.40, '2025-08-10 14:30:00');
-- Pedido 2
INSERT INTO pedido (Status, Descricao, idCliente, Frete, SubTotal, ValorTotal, DataPedido) VALUES
    ('Entregue', 'Presente de aniversário', 2, 15.00, 279.80, 294.80, '2025-08-15 10:00:00');
-- Pedido 3
INSERT INTO pedido (Status, Descricao, idCliente, Frete, SubTotal, ValorTotal, DataPedido) VALUES
    ('Enviado', 'Compra para a empresa', 4, 80.00, 12498.00, 12578.00, '2025-09-01 18:45:00');
-- Pedido 4
INSERT INTO pedido (Status, Descricao, idCliente, Frete, SubTotal, ValorTotal, DataPedido) VALUES
    ('Processando', 'Roupas para o verão', 5, 22.75, 249.70, 272.45, '2025-10-15 11:20:00');
-- Pedido 5
INSERT INTO pedido (Status, Descricao, idCliente, Frete, SubTotal, ValorTotal, DataPedido) VALUES
    ('Entregue', 'Material de escritório', 8, 0.00, 289.90, 289.90, '2025-09-25 09:05:00');

-- 15. Itens dos Pedidos (ligando pedido à variação específica)
INSERT INTO pedido_produto (idPedido, idVariacao, Quantidade, ValorUnitario) VALUES
-- Itens Pedido 1
(1, 1, 1, 2499.90), -- 1x Smartphone Preto 128GB
(1, 13, 1, 399.00), -- 1x Air Fryer (com preço promocional na época)
-- Itens Pedido 2
(2, 9, 2, 79.90),   -- 2x Camiseta Preta M
(2, 8, 1, 89.90),   -- 1x Camiseta Branca G
(2, 6, 1, 30.00), -- 1x Camiseta Branca P (promoção)
-- Itens Pedido 3
(3, 4, 2, 5499.00), -- 2x Notebook 16GB RAM
(3, 2, 1, 2899.90),  -- 1x Smartphone Preto 256GB (no pedido o preço era diferente)
-- Itens Pedido 4
(4, 7, 2, 79.90),   -- 2x Camiseta Branca M
(4, 10, 1, 89.90),  -- 1x Camiseta Preta G
-- Itens Pedido 5
(5, 12, 1, 289.90);  -- 1x Livro Capa Dura

-- 16. Pagamentos
INSERT INTO pagamento (idPedido, Metodo, Valor, Status) VALUES
                                                            (1, 'Crédito', 2924.40, 'Aprovado'),
                                                            (2, 'PIX', 294.80, 'Aprovado'),
                                                            (3, 'Boleto', 12578.00, 'Aprovado'),
                                                            (4, 'Crédito', 272.45, 'Pendente'),
                                                            (5, 'PIX', 289.90, 'Aprovado');