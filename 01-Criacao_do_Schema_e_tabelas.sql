-- Apaga o Schema se ele já existir
DROP SCHEMA IF EXISTS desafio_dio_ecommerce;

-- Cria o Schema, se não existir, no padrão utf8
CREATE SCHEMA IF NOT EXISTS desafio_dio_ecommerce DEFAULT CHARACTER SET utf8;

-- Seleciona o Schema para uso
USE desafio_dio_ecommerce;

-- --- Tabela de Entidades Principais ---

-- Tabela Categoria, para gerenciar melhor as categorias de cada produto
CREATE TABLE categoria (
    idCategoria INT PRIMARY KEY AUTO_INCREMENT,
    Descricao VARCHAR(100) NOT NULL,
    -- Autorreferência, para criar categorias pai dentro da própria tabela
    -- Quando nulo é a categoria Pai.
    idCategoriaPai INT NULL,
    CONSTRAINT fk_categoria_pai
       FOREIGN KEY (idCategoriaPai) REFERENCES categoria(idCategoria)
) ENGINE = InnoDB;

CREATE TABLE produto (
    idProduto INT PRIMARY KEY AUTO_INCREMENT,
    idCategoria INT NOT NULL,
    Descricao VARCHAR(255) NOT NULL,
    Valor DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT fk_produto_categoria
        FOREIGN KEY (idCategoria) REFERENCES categoria(idCategoria)
) ENGINE  = InnoDB;

CREATE TABLE fornecedor(
    idFornecedor INT PRIMARY KEY AUTO_INCREMENT,
    RazaoSocial VARCHAR(255) NOT NULL,
    CNPJ CHAR(14) NOT NULL UNIQUE
) ENGINE  = InnoDB;

CREATE TABLE estoque(
    idEstoque INT PRIMARY KEY AUTO_INCREMENT,
    Local VARCHAR(45)
) ENGINE  = InnoDB;


-- Generalizando ainda mais o endereço dos clientes.
CREATE TABLE endereco (
    idEndereco INT PRIMARY KEY AUTO_INCREMENT,
    Rua VARCHAR(45) NOT NULL,
    Numero INT NULL,
    Bairro VARCHAR(45) NOT NULL,
    Cidade VARCHAR(45) NOT NULL,
    Estado CHAR(2) NOT NULL,
    CEP CHAR(8) NOT NULL,
    Complemento VARCHAR(45)
) ENGINE  = InnoDB;

-- Generalizando e especializando so clientes para atender PF e PJ.
CREATE TABLE cliente(
    idCliente INT PRIMARY KEY AUTO_INCREMENT,
    idEndereco INT NOT NULL,
    Telefone VARCHAR(20),
    Email VARCHAR(255) UNIQUE,
    TipoCliente ENUM('PF', 'PJ') NOT NULL,
    DataCadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_Cliente_Endereco1
        FOREIGN KEY (idEndereco) REFERENCES endereco (idEndereco)
) ENGINE  = InnoDB;

-- Caso PF, possui nome, CPF e Data de Nascimento
CREATE TABLE cliente_pf (
    idCliente INT PRIMARY KEY,
    CPF CHAR(11) NOT NULL UNIQUE,
    PNome VARCHAR(10) NOT NULL,
    MNome VARCHAR(10) NOT NULL,
    LNome VARCHAR(20) NOT NULL,
    DataNascimento DATE NOT NULL,
    CONSTRAINT fk_cliente_pf_cliente
            FOREIGN KEY (idCliente)
            REFERENCES cliente (idCliente)
                ON DELETE CASCADE
) ENGINE = InnoDB;


-- Caso PJ, possui Razão Social, Nome Fantasia e CNPJ.
CREATE TABLE cliente_pj (
    idCliente INT PRIMARY KEY,
    CNPJ CHAR(14) NOT NULL UNIQUE,
    RazaoSocial VARCHAR(255) NOT NULL,
    NomeFantasia VARCHAR(255) NOT NULL,
    CONSTRAINT fk_cliente_pj_cliente
        FOREIGN KEY (idCliente)
            REFERENCES cliente (idCliente)
            ON DELETE CASCADE
) ENGINE = InnoDB;

CREATE TABLE vendedor(
    idVendedor INT PRIMARY KEY AUTO_INCREMENT,
    RazaoSocial VARCHAR(255) NOT NULL,
    CNPJ CHAR(14) NOT NULL UNIQUE,
    Local VARCHAR(45) NOT NULL
) ENGINE  = InnoDB;

-- Pedido contém o valor dos produtos, no modelo SNAPSHOT para pesquisas futuras.
-- Méto_do muito utilizado para e-commerce.
CREATE TABLE pedido (
    idPedido INT PRIMARY KEY AUTO_INCREMENT,
    Status ENUM('Em andamento', 'Processando', 'Enviado', 'Entregue') NOT NULL DEFAULT 'Processando',
    Descricao VARCHAR(255) NOT NULL,
    idCliente INT,
    Frete DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    SubTotal DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    ValorTotal DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    DataPedido TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_Pedido_Cliente1
        FOREIGN KEY (idCliente)
        REFERENCES cliente (idCliente)
            ON DELETE SET NULL
) ENGINE  = InnoDB;

-- Adicionado tabela que informa o pagamento do pedido.
CREATE TABLE pagamento (
    idPagamento INT PRIMARY KEY  AUTO_INCREMENT,
    idPedido INT NOT NULL,
    Metodo ENUM('Crédito', 'Débito', 'PIX', 'Boleto') NOT NULL,
    Valor DECIMAL(10,2) NOT NULL,
    Status ENUM('Pendente', 'Aprovado', 'Recusado', 'Estornado') NOT NULL DEFAULT 'Pendente',
    DataPagamento TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_Pagamento_Pedido
           FOREIGN KEY (idPedido) REFERENCES pedido (idPedido)
) ENGINE = InnoDB;



-- --- Tabelas de Relacionamento ---
-- Tabela de variações dos produtos, como eletrônicos com diferentes especificações
-- Ou vestimentas de variadas cores e tamanho.
CREATE TABLE produto_variacao (
    idVariacao INT PRIMARY KEY AUTO_INCREMENT,
    idProduto INT NOT NULL,
    SKU VARCHAR(50) NOT NULL UNIQUE,
    Descricao VARCHAR(100),
    Preco DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_variacao_produto
      FOREIGN KEY (idProduto) REFERENCES produto (idProduto)
          ON DELETE CASCADE
) ENGINE = InnoDB;


CREATE TABLE produto_por_vendedor(
    idVendedor INT,
    idProduto INT,
    Quantidade INT NOT NULL DEFAULT 0,
    PRIMARY KEY (idVendedor, idProduto),
    CONSTRAINT fk_Terceiro_Produto1
        FOREIGN KEY (idVendedor) REFERENCES vendedor (idVendedor),
    CONSTRAINT fk_Produto_Terceiro1
        FOREIGN KEY (idProduto) REFERENCES produto (idProduto)
) ENGINE  = InnoDB;

CREATE TABLE produto_fornecedor (
    idFornecedor INT,
    idProduto INT,
    PRIMARY KEY (idFornecedor, idProduto),
    CONSTRAINT fk_Fornecedor_Produto1
        FOREIGN KEY (idFornecedor) REFERENCES fornecedor (idFornecedor),
    CONSTRAINT fk_Produto_Fornecedor1
        FOREIGN KEY (idProduto) REFERENCES produto (idProduto)
) ENGINE  = InnoDB;

CREATE TABLE produto_estoque (
    idEstoque INT,
    Quantidade INT NOT NULL DEFAULT 0,
    idVariacao INT,
    PRIMARY KEY (idVariacao, idEstoque),
    CONSTRAINT fk_Estoque_Produto1
        FOREIGN KEY (idEstoque) REFERENCES estoque (idEstoque),
    CONSTRAINT fk_Estoque_variacao
        FOREIGN KEY (idVariacao) REFERENCES produto_variacao (idVariacao)
) ENGINE  = InnoDB;

CREATE TABLE pedido_produto (
    idPedido INT,
    Quantidade INT NOT NULL,
    idVariacao INT,
    ValorUnitario DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    PRIMARY KEY (idVariacao, idPedido),
    CONSTRAINT fk_Pedido_Produto1
        FOREIGN KEY (idPedido) REFERENCES pedido (idPedido)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_Pedido_variacao
    FOREIGN KEY (idVariacao) REFERENCES produto_variacao (idVariacao)
) ENGINE  = InnoDB;