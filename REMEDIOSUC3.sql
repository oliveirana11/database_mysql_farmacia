#create database farmacia;
#USE farmacia;
# table remedios(
#ID INT auto_increment PRIMARY KEY,
#nome varchar(20) Not null,
#marca varchar(20),
#preco decimal(9,2) not null,
#generico char(1) not null default ('N'),
#validade date not null
#);
#Insert into remedios(nome, marca, preco, generico, validade)
#Values ('paracetamol', 'pfizer', '5.50', 'S', '2022-10-10'),
#('dipirona', 'pfizer', '8.50', 'N', '2022-05-08');
# maneira de deletar algo na linha --> DELETE FROM remedios WHERE nome = 'paracetamol';
# para mostrar as infos adicionadas na tabela SELECT*FROM remedios;
# minha tabela começou com ID 3... dai usei  para resetar --> ALTER TABLE remedios AUTO_INCREMENT = 1;
# ALTER TABLE remedios AUTO_INCREMENT = 1;
# seguido de TRUNCATE TABLE remedios; 
# depois inseri tudo de novo
#INSERT INTO remedios (nome, marca, preco, generico, validade) 
#VALUES 
 # ('paracetamol', 'pfizer', '5.50', 'S', '2022-10-10'),
  #('Dipirona', 'pfizer', '8.50', 'N', '2022-05-08');
# para ver SELECT*FROM remedios; eeeee deu certo!!!!
# Relacionamento 1:1 com remedio --> existe um remédio para uma bula --> CREATE TABLE bula (
#id_remedio INT NOT NULL PRIMARY KEY,
#data_atualizacao DATETIME,
#dados BLOB NOT NULL,
#FOREIGN KEY (id_remedio) REFERENCES remedios(ID)
#);
# Relacionamento 1:n com clientes --> 1 cliente pode comprar n remédios --> CREATE TABLE clientes (
#codigo INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
#nome VARCHAR(255) NOT NULL,
#cpf CHAR(11)
#);
# Relacionamento n:n com vendas --> 1 remedio pode estar em n vendas --> CREATE TABLE vendas( 
#codigo INT NOT NULL AUTO_INCREMENT, 
#data DATETIME NOT NULL, 
#total DECIMAL(8, 2), 
#codigo_cliente INT NOT NULL, 
#PRIMARY KEY (codigo), 
#FOREIGN KEY (codigo_cliente) 
#REFERENCES clientes(codigo) 
#);  
