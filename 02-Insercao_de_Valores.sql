-- Seleciona o Schema para uso
USE desafio_dio_ecommerce;

-- --- Populando Tabelas Principais ---

-- 1. Endereços
INSERT INTO endereco (Rua, Numero, Bairro, Cidade, Estado, CEP, Complemento) VALUES
                                                                                 ('Rua das Flores', 123, 'Centro', 'São Paulo', 'SP', '01001000', 'Apto 101'),
                                                                                 ('Avenida Brasil', 456, 'Copacabana', 'Rio de Janeiro', 'RJ', '22020001', NULL),
                                                                                 ('Rua da Praia', 789, 'Boa Viagem', 'Recife', 'PE', '51011000', 'Casa B'),
                                                                                 ('Avenida Paulista', 1578, 'Bela Vista', 'São Paulo', 'SP', '01310200', 'Conjunto 82'),
                                                                                 ('Rua 24 Horas', 10, 'Centro Cívico', 'Curitiba', 'PR', '80530000', NULL),
                                                                                 ('Avenida Afonso Pena', 2000, 'Funcionários', 'Belo Horizonte', 'MG', '30130005', 'Sala 503'),
                                                                                 ('Rua dos Navegantes', 300, 'Pina', 'Recife', 'PE', '51021010', 'Apto 2201');

-- 2. Clientes
INSERT INTO cliente (PNome, MNome, LNome, CPF, idEndereco, DataNascimento) VALUES
                                                                               ('Maria', 'Silva', 'Santos', '12345678901', 1, '1990-05-15'),
                                                                               ('João', 'Pereira', 'Almeida', '98765432109', 2, '1985-11-20'),
                                                                               ('Ana', 'Costa', 'Ribeiro', '11122233344', 3, '2000-01-30'),
                                                                               ('Carlos', 'Ferreira', 'Gomes', '55566677788', 4, '1992-07-10'),
                                                                               ('Beatriz', 'Oliveira', 'Lima', '99988877766', 5, '1998-03-25'),
                                                                               ('Lucas', 'Souza', 'Martins', '33322211100', 6, '1988-12-01'),
                                                                               ('Juliana', 'Rodrigues', 'Barbosa', '77788899900', 7, '1995-09-05'),
                                                                               ('Marcos', 'Azevedo', 'Silva', '12312312312', 1, '1991-04-12');

-- 3. Produtos
INSERT INTO produto (Categoria, Descricao, Valor) VALUES
                                                      ('Eletrônicos', 'Smartphone 5G 128GB', 1999.90),
                                                      ('Eletrônicos', 'Notebook Gamer i7 16GB RAM', 4599.50),
                                                      ('Livros', 'A Arte da Guerra - Edição de Luxo', 79.99),
                                                      ('Casa', 'Cafeteira Elétrica Programável', 249.90),
                                                      ('Moda', 'Camiseta de Algodão Orgânico', 89.90),
                                                      ('Eletrônicos', 'Fone de Ouvido Bluetooth com Cancelamento de Ruído', 399.00),
                                                      ('Livros', 'O Senhor dos Anéis - Trilogia Completa', 149.90),
                                                      ('Esportes', 'Bicicleta Aro 29 21 Marchas', 1250.00),
                                                      ('Casa', 'Jogo de Panelas Antiaderente 5 peças', 320.50),
                                                      ('Eletrônicos', 'Smart TV 4K 50 polegadas', 2899.00);

-- 4. Estoques
INSERT INTO estoque (Local) VALUES
                                ('Galpão Principal - SP'),
                                ('Centro de Distribuição - RJ'),
                                ('Depósito Regional - PE');

-- 5. Fornecedores
INSERT INTO fornecedor (RazaoSocial, CNPJ) VALUES
                                               ('Eletrônicos Brasil S.A.', '11222333000144'),
                                               ('Editora Livro Aberto Ltda.', '44555666000177'),
                                               ('Casa & Cia Utilidades', '77888999000100'),
                                               ('Esportes Radicais Importadora', '12345678000199');

-- 6. Vendedores (Terceiros)
INSERT INTO vendedor (Razao, CNPJ, Local) VALUES
                                              ('Tech Vendas Online', '99888777000166', 'São Paulo'),
                                              ('Book Store Digital', '66555444000133', 'Curitiba'),
                                              ('Varejo Moderno Ltda', '33222111000100', 'Recife');

-- 7. Pedidos
-- Status: 'Em andamento', 'Processando', 'Enviado', 'Entregue'
INSERT INTO pedido (Status, Descricao, idCliente, Frete, DataPedido) VALUES
                                                                         ('Entregue', 'Compra de eletrônicos', 1, 25.50, '2025-08-10 14:30:00'),
                                                                         ('Entregue', 'Livros para presente', 2, 15.00, '2025-08-15 10:00:00'),
                                                                         ('Enviado', 'Material para casa', 3, 30.00, '2025-09-01 18:45:00'),
                                                                         ('Processando', 'Compra de última hora', 1, 22.75, '2025-09-20 11:20:00'),
                                                                         ('Em andamento', 'Pedido grande de eletrônicos', 4, 0.00, '2025-10-01 09:05:00'),
                                                                         ('Entregue', 'Itens diversos', 5, 18.20, '2025-09-05 21:10:00'),
                                                                         ('Enviado', 'Compra para o escritório', 6, 55.40, '2025-10-10 13:00:00'),
                                                                         ('Processando', 'Presente de aniversário', 7, 12.00, '2025-10-15 16:50:00'),
                                                                         ('Entregue', 'Compra repetida', 2, 15.00, '2025-10-02 19:00:00');

-- --- Populando Tabelas de Relacionamento ---

-- 8. Produto por Vendedor (Marketplace)
INSERT INTO produto_por_vendedor (idTerceiro, idProduto, Quantidade) VALUES
                                                                         (1, 1, 50),  -- Tech Vendas Online vende Smartphone
                                                                         (1, 2, 20),  -- Tech Vendas Online vende Notebook
                                                                         (1, 6, 100), -- Tech Vendas Online vende Fone de Ouvido
                                                                         (2, 3, 200), -- Book Store Digital vende A Arte da Guerra
                                                                         (2, 7, 150), -- Book Store Digital vende O Senhor dos Anéis
                                                                         (3, 4, 80),  -- Varejo Moderno vende Cafeteira
                                                                         (3, 5, 300), -- Varejo Moderno vende Camiseta
                                                                         (3, 9, 60);  -- Varejo Moderno vende Jogo de Panelas

-- 9. Produto e Fornecedor
INSERT INTO produto_fornecedor (idFornecedor, idProduto) VALUES
                                                             (1, 1), (1, 2), (1, 6), (1, 10), -- Eletrônicos Brasil S.A.
                                                             (2, 3), (2, 7),                  -- Editora Livro Aberto
                                                             (3, 4), (3, 9),                  -- Casa & Cia
                                                             (4, 8);                          -- Esportes Radicais

-- 10. Produto em Estoque
INSERT INTO produto_estoque (idProduto, idEstoque) VALUES
                                                       (1, 1), (2, 1), -- Produtos no Galpão SP
                                                       (3, 2), (7, 2), -- Produtos no CD RJ
                                                       (4, 3), (9, 3), -- Produtos no Depósito PE
                                                       (5, 1), (6, 1), -- Mais produtos no Galpão SP
                                                       (8, 2),         -- Mais produtos no CD RJ
                                                       (10, 1);        -- TV no galpão principal

-- 11. Produtos em Pedidos
INSERT INTO pedido_produto (idPedido, idProduto, Quantidade, ValorUnitario) VALUES
                                                                                (1, 1, 1, 1999.90), -- Pedido 1: 1 Smartphone
                                                                                (1, 6, 1, 350.00),  -- Pedido 1: 1 Fone de Ouvido (preço antigo)
                                                                                (2, 3, 2, 79.99),   -- Pedido 2: 2 livros 'A Arte da Guerra'
                                                                                (2, 7, 1, 149.90),  -- Pedido 2: 1 trilogia 'O Senhor dos Anéis'
                                                                                (3, 4, 1, 249.90),  -- Pedido 3: 1 Cafeteira
                                                                                (3, 9, 1, 320.50),  -- Pedido 3: 1 Jogo de Panelas
                                                                                (4, 5, 3, 89.90),   -- Pedido 4: 3 Camisetas
                                                                                (5, 2, 2, 4500.00), -- Pedido 5: 2 Notebooks (preço antigo)
                                                                                (5, 10, 1, 2899.00),-- Pedido 5: 1 Smart TV
                                                                                (6, 5, 2, 89.90),   -- Pedido 6: 2 Camisetas
                                                                                (6, 6, 1, 399.00),  -- Pedido 6: 1 Fone de Ouvido
                                                                                (7, 2, 1, 4599.50), -- Pedido 7: 1 Notebook
                                                                                (8, 3, 1, 79.99),   -- Pedido 8: 1 livro
                                                                                (9, 7, 1, 149.90);  -- Pedido 9: 1 trilogia (compra repetida)