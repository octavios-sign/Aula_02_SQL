create database db_veiculos;
use db_veiculos;

create table Funcionario(      
	nome_funcionario varchar(100) not null,
	id_funcionario int not null auto_increment,
    salario decimal(10, 2) not null default 0,
    departamento varchar(50) not null
);

create table Veiculo (
	id_veiculo int primary key not null auto_increment,
    marca varchar(100) not null,
	placa varchar(10) not null unique,
    modelo varchar(50) not null,
    valor decimal(10,2) not null,
    ano_fabricacao int not null check(ano_fabricacao>=1900),
    status enum ('Disponivel', 'Vendido') not null default 'Disponivel'
);

create table Cliente (
	id_cliente int not null auto_increment primary key,
    nome varchar(100) not null,
    cnh varchar(20) not null unique,
    placa_veiculo varchar(10),
    tipo_cliente enum('Fisica','Juridica') not null,
    cartao_pagamento varchar(50) not null
);

create table Venda (
	id_venda int primary key not null auto_increment,
    valor_venda decimal(10,2) not null,
    data_venda date not null,
    id_veiculo int not null,
    id_funcionario int not null,
    id_cliente int not null,
    constraint fk_veiculo_venda foreign key (id_veiculo) references Veiculo (id_veiculo) on delete restrict,
    constraint fk_cliente_venda foreign key (id_cliente) references Cliente (id_cliente) on delete restrict,
    constraint fk_funcionario_venda foreign key (id_funcionario) references Funcionario (id_funcionario) on delete restrict
    );
    
    select * from Cliente;
    
	-- mudanças

	insert into Cliente (nome, CNH, tipo_cliente, cartao_pagamento) values
    ('Maria Oliveira' ,'11223344556', 'Fisica', '7444555566667777' );
    
    insert into Veiculo (marca, placa, modelo, valor, ano_fabricacao) values
    ('Honda', 'JKL9876', 'Civic', '120000', '2021');
    
    insert into Funcionario(nome, salario, departamento) values
    ('Lucia Elizabeth', '1800', 'vendas' );
    
    insert into Venda(valor_venda, data_venda, id_veiculo, id_cliente, id_funcionario) values
    ('118000', '2024-04-15', '1', '1', '2');
    
    -- exibindo
    select * from Cliente;
    select * from Veiculo;