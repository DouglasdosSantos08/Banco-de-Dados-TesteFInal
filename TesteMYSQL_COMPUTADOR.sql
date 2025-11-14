create database segundoTeste       -- COMPUTADOR
DEFAULT CHARACTER SET utf8mb4
DEFAULT COLLATE utf8mb4_general_ci;

use segundoTeste;

create table Usuarios(
id int not null auto_increment, 
nome varchar (30) not null,
email varchar (30) not null,
primary key (id)
)default charset = utf8mb4;

insert into Usuarios values
(default, 'Danillo','Danillo_Galo@gmail.com'),
(default, 'Luiz','LuizHenrique@gmail.com'),
(default, 'Pedro','PedroSantos@gmail.com');

select * from usuarios;

drop database segundoTeste;


create table Computadores(
id int not null auto_increment, 
marca varchar (30) not null,
modelo varchar (30) not null,
processador varchar (30),
memoria_ram int,
usuario_id int,
foreign key (usuario_id) references Usuarios(id),
primary key (id)
)default charset = utf8mb4;

insert into Computadores values
(default, 'Dell', 'Notebook', 'Ryzen 5', '32', '1'),
(default, 'HP', 'Desktop', 'Intel Core i5', '16', '2'),
(default, 'HP', 'MacBook', 'Intel Core i6', '8', '3'),
(default, 'Dell', 'MacBook', 'Intel Core i3', '4', '1'),
(default, 'Dell', 'Desktop', 'Intel Core i8', '8', '1'),
(default, 'Dell', 'Notebook', 'Intel Core i13', '32', '1');

select * from Computadores;

-- Listar o modelo e o processador de todos os computadores

SELECT modelo, processador FROM Computadores;

-- Listar o nome dos usuários e seus respectivos computadores

select u.nome, com.modelo as Computadores from
usuarios u inner join Computadores com  
on u.id = com.usuario_id;

-- Listar os computadores com mais de 8GB de memória RAM.
SELECT memoria_ram FROM computadores
WHERE memoria_ram > 8;

-- Listar os nomes dos usuários que possuem computadores da marca 'Dell

select u.nome, m.marca as Computadores from
usuarios u inner join Computadores m  
on u.id = m.usuario_id
where m.marca = 'Dell';

-- Contar o número de computadores por marca

select marca, count(*) as quantidade from computadores
group by marca;

--  Listar as marcas de computador que possuem menos de 3 computadores

select marca, count(*) as quantidade from computadores
group by marca
having count(*) < 3;

-- Atualizar o processador do computador com ID 2 para 'Intel Core i7'

UPDATE computadores
SET processador = 'Intel Core i7'
WHERE id = '2';

--  Remover o computador com ID 6

delete from computadores
where id = '7';


