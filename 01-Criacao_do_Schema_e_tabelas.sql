-- Apaga o Schema se ele já existir
DROP SCHEMA IF EXISTS desafio_dio_ecommerce;

-- Cria o Schema, se não existir, no padrão utf8
CREATE SCHEMA IF NOT EXISTS desafio_dio_ecommerce DEFAULT CHARACTER SET utf8;

-- Seleciona o Schema para uso
USE desafio_dio_ecommerce;

-- --- Tabela de Entidades Principais ---

CREATE TABLE produto (
    idProduto INT PRIMARY KEY AUTO_INCREMENT,
    Categoria VARCHAR(45) NOT NULL,
    Descricao VARCHAR(255) NOT NULL,
    Valor DECIMAL(10,2) DEFAULT 0.00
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

CREATE TABLE cliente(
    idCliente INT PRIMARY KEY AUTO_INCREMENT,
    PNome VARCHAR(10) NOT NULL,
    MNome VARCHAR(10) NOT NULL,
    LNome VARCHAR(20) NOT NULL,
    CPF CHAR(11) NOT NULL UNIQUE,
    idEndereco INT NOT NULL,
    DataNascimento DATE NOT NULL,
    CONSTRAINT fk_Cliente_Endereco1
        FOREIGN KEY (idEndereco)
        REFERENCES endereco (idEndereco)
) ENGINE  = InnoDB;

CREATE TABLE vendedor(
    idVendedor INT PRIMARY KEY AUTO_INCREMENT,
    Razao VARCHAR(255) NOT NULL,
    CNPJ CHAR(14) NOT NULL UNIQUE,
    Local VARCHAR(45) NOT NULL
) ENGINE  = InnoDB;

CREATE TABLE pedido (
    idPedido INT PRIMARY KEY AUTO_INCREMENT,
    Status ENUM('Em andamento', 'Processando', 'Enviado', 'Entregue') DEFAULT 'Processando',
    Descricao VARCHAR(255) NOT NULL,
    idCliente INT NOT NULL,
    Frete DECIMAL(10,2) DEFAULT 0.00,
    DataPedido TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_Pedido_Cliente1
        FOREIGN KEY (idCliente)
        REFERENCES cliente (idCliente)
            ON DELETE SET NULL
) ENGINE  = InnoDB;

-- --- Tabelas de Relacionamento ---

CREATE TABLE produto_por_vendedor(
    idTerceiro INT,
    idProduto INT,
    Quantidade INT DEFAULT 0,
    PRIMARY KEY (idTerceiro, idProduto),
    CONSTRAINT fk_Terceiro_Produto1
        FOREIGN KEY (idTerceiro)
        REFERENCES vendedor (idVendedor),
    CONSTRAINT fk_Produto_Terceiro1
        FOREIGN KEY (idProduto)
        REFERENCES produto (idProduto)
) ENGINE  = InnoDB;

CREATE TABLE produto_fornecedor (
    idFornecedor INT,
    idProduto INT,
    PRIMARY KEY (idFornecedor, idProduto),
    CONSTRAINT fk_Fornecedor_Produto1
        FOREIGN KEY (idFornecedor)
        REFERENCES fornecedor (idFornecedor),
    CONSTRAINT fk_Produto_Fornecedor1
        FOREIGN KEY (idProduto)
        REFERENCES produto (idProduto)
) ENGINE  = InnoDB;

CREATE TABLE produto_estoque (
    idProduto INT,
    idEstoque INT,
    PRIMARY KEY (idProduto, idEstoque),
    CONSTRAINT fk_Produto_Estoque1
        FOREIGN KEY (idProduto)
        REFERENCES produto (idProduto),
    CONSTRAINT fk_Estoque_Produto1
        FOREIGN KEY (idEstoque)
        REFERENCES estoque (idEstoque)
) ENGINE  = InnoDB;

CREATE TABLE pedido_produto (
    idProduto INT,
    idPedido INT,
    Quantidade INT NOT NULL,
    ValorUnitario DECIMAL(10,2) DEFAULT 0.00,
    PRIMARY KEY (idProduto, idPedido),
    CONSTRAINT fk_Produto_Pedido1
        FOREIGN KEY (idProduto)
        REFERENCES produto (idProduto)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_Pedido_Produto1
        FOREIGN KEY (idPedido)
        REFERENCES pedido (idPedido)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE  = InnoDB;