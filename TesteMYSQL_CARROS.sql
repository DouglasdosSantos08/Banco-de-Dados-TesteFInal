create database primeiroteste       -- CARRO
DEFAULT CHARACTER SET utf8mb4
DEFAULT COLLATE utf8mb4_general_ci;

use primeiroteste;


-- Criando a tabela Clientes
create table Cliente(
id int not null auto_increment, 
nome varchar (30) not null,
idade int,
primary key (id)
)default charset = utf8mb4;

insert into Cliente values
(default, 'Victor','20'),
(default, 'Ryan','24'),
(default, 'Felipe','30');


drop database primeiroteste;


select * from cliente;

-- Criando a tabela Carros
create table Carros(
id int not null auto_increment, 
marca varchar (30) not null,
modelo varchar (30) not null,
ano varchar(4),
cliente_id int,
foreign key (cliente_id) references Cliente(id),
primary key (id)
)default charset = utf8mb4;

insert into carros values
(default, 'Honda', 'Civic', '2008', '1'),
(default, 'Fiat', 'Uno', '2012', '2'),
(default, 'Toyota', 'Corolla', '2016', '3'),
(default, 'Honda', 'City', '2018', '1'),
(default, 'Honda', 'fit', '2020', '1'),
(default, 'Honda', 'HRV', '2021', '1'),
(default, 'Honda', 'CRV', '2016', '1'),
(default, 'Honda', 'NSX', '2018', '1'),
(default, 'Honda', 'TypeR', '2022', '1');

select * from carros;
drop table carros;


-- Listar a marca e o modelo de todos os carros
SELECT marca, modelo FROM Carros;

-- Listar o nome dos proprietários e seus respectivos carros

select c.nome, ca.modelo as carro from
cliente c inner join carros ca  
on c.id = ca.cliente_id;

-- Listar os carros fabricados antes de 2010

SELECT modelo, ano FROM carros
WHERE ano < 2010;

-- . Listar os nomes dos proprietários que possuem carros da marca 'Toyota'.
select c.nome, ca.modelo as carro from -- juntando duas tabelas
cliente c inner join carros ca  -- cliente juntando com pedido
on c.id = ca.cliente_id
where ca.marca = 'toyota';

-- Contar o número de carros por marca

select marca, count(*) as quantidade from carros
group by marca;

-- Listar as marcas de carro que possuem mais de 5 carros cadastrados

select marca, count(*) as quantidade from carros
group by marca
having count(*) > 5;

-- Atualizar o ano do carro com ID 3 para 2015 

UPDATE carros
SET ano = '2015'
WHERE id = '3';

--  Remover o carro com ID 7

delete from carros
where id = '7';






