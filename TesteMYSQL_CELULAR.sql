create database terceiroTeste       -- CELULAR
DEFAULT CHARACTER SET utf8mb4
DEFAULT COLLATE utf8mb4_general_ci;

use terceiroTeste;

drop database terceiroTeste;

create table Usuarios(
id int not null auto_increment, 
nome varchar (30) not null,
primary key (id)
)default charset = utf8mb4;

insert into Usuarios values
(default, 'Douglas'),
(default, 'João'),
(default, 'Marcos'),
(default, 'Pedro');

select * from Usuarios;

create table Celulares(
id int not null auto_increment, 
marca varchar (30) not null,
modelo varchar (30) not null,
SistemaOperacional varchar (30),
memoria_ram int,
usuario_id int,
foreign key (usuario_id) references Usuarios(id),
primary key (id)
)default charset = utf8mb4;

select * from Celulares;

drop table celulares;

insert into Celulares values
(default, 'Sansung', 'Galaxy J1 2016', 'Android', '8', '1'),
(default, 'Motorola', 'G22', 'Android', '128', '1'),
(default, 'Apple', 'Iphone 16 Pro Max', 'IOS', '128', '2'),
(default, 'Apple', 'Iphone 14', 'IOS', '256', '2'),
(default, 'Apple', 'Iphone 15 Pro Max', 'IOS', '128', '2'),
(default, 'Apple', 'Iphone 13', 'IOS', '128', '2'),
(default, 'Apple', 'Iphone 16', 'IOS', '256', '2'),
(default, 'Motorola', 'G23', 'Android', '256', '4'),
(default, 'Sansung', 'Galaxy s23', 'Android', '128', '4'),
(default, 'Sansung', 'Galaxy s22', 'Android', '128', '3'),
(default, 'Sansung', 'Galaxy s21', 'Android', '128', '3'),
(default, 'Motorola', 'G24', 'Android', '256', '3'),
(default, 'Apple', 'Iphone 16 Pro Max', 'IOS', '128', '2'),
(default, 'Apple', 'Iphone 14', 'IOS', '256', '2'),
(default, 'Apple', 'Iphone 15 Pro Max', 'IOS', '128', '2'),
(default, 'Apple', 'Iphone 13', 'IOS', '128', '2'),
(default, 'Apple', 'Iphone 16', 'IOS', '256', '2'),
(default, 'Apple', 'Iphone 11', 'IOS', '256', '2');

-- Listar a marca e o modelo de todos os celulares

SELECT marca, modelo FROM Celulares;

-- Listar o nome dos proprietários e seus respectivos celulares

select u.nome, c.modelo as Celulares from
usuarios u inner join Celulares c  
on u.id = c.usuario_id;

-- Listar os celulares com sistema operacional 'Android'

SELECT modelo, SIstemaOperacional FROM Celulares
WHERE SIstemaOperacional = 'Android';

--  Listar os nomes dos proprietários que possuem celulares da marca 'Sansung'

select u.nome, m.marca as Celulares from
usuarios u inner join celulares m  
on u.id = m.usuario_id
where marca = 'sansung';

-- Contar o número de celulares por sistema operacional

select SistemaOperacional, count(*) as quantidade from celulares
group by sistemaOperacional;

-- Listar os sistemas operacionais que possuem mais de 10 celulares cadastrados

select SistemaOperacional, count(*) as quantidade from celulares
group by SistemaOperacional
having count(*) > 10;

-- Atualizar o sistema operacional do celular com ID 4 para 'iOS'.

UPDATE celulares
SET sistemaOperacional = 'IOS'
WHERE id = '4';

--  Remover o celular com ID 9

delete from Celulares
where id = '9';





