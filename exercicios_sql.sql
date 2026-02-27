use unip;

DROP TABLE usuarios;

create table usuarios(
cd_usuario INT(6),
nm_nome VARCHAR(30),
nm_sobrenome VARCHAR(30),
ds_email VARCHAR(50),
dt_criacao DATE,
estado char(2));

insert into usuarios
(cd_usuario, nm_nome, nm_sobrenome, ds_email, dt_criacao, estado)
VALUES
(1, 'Netuno', 'Silva', 'netuno@email.com', '2025-12-10', 'SP'),
(2, 'Maria', NULL, NULL, '2026-01-15', 'MG'),
(3, 'Joao', 'Souza', 'joao@email.com', '2026-01-20', 'SP'),
(1001, 'Ana', 'Lima', NULL, '2026-01-05', NULL);

-- EXERCICIO 1

SELECT * FROM usuarios;

SELECT nm_sobrenome, dt_criacao
FROM usuarios
WHERE nm_nome = 'Netuno';

-- EXERCICIO 2

SELECT cd_usuario, nm_nome, dt_criacao
FROM usuarios
WHERE cd_usuario = 3;

-- EXERCICIO 3

SELECT *
FROM usuarios u
WHERE u.cd_usuario IN (2, 5);

-- EXERCICIO 4

SELECT *
FROM usuarios
WHERE estado = 'SP'
AND (cd_usuario < 100 OR cd_usuario > 300);

-- EXERCICIO 5

SELECT *
FROM usuarios
WHERE nm_sobrenome IS NULL;

-- EXERCICIO 6

SELECT *
FROM usuarios
WHERE ds_email IS NULL;

-- EXERCICIO 7

SELECT *
FROM usuarios u
WHERE u.cd_usuario <> 2;

-- EXERCICIO 8

SELECT *
FROM usuarios
WHERE estado = 'SP'
AND ds_email IS NULL
AND MONTH(dt_criacao) = 12
AND YEAR(dt_criacao) = 2025;

-- EXERCICIO 9

SELECT *
FROM usuarios
WHERE estado IN ('SP', 'MG')
AND cd_usuario > 20
AND MONTH(dt_criacao) = 1
AND YEAR(dt_criacao) = 2026;

-- EXERCICIO 10

SELECT *
FROM usuarios
WHERE cd_usuario > 1000
AND estado IS NULL
AND MONTH(dt_criacao) = 1
AND YEAR(dt_criacao) = 2026;