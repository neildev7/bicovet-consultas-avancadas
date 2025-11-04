
CREATE DATABASE focinho_e_bico_vet;
USE focinho_e_bico_vet;


CREATE TABLE tutor (
    idTutor INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    telefone VARCHAR(15),
    email VARCHAR(100) UNIQUE NOT NULL,
    endereco VARCHAR(255) NOT NULL
);

CREATE TABLE animal (
    idAnimal INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    especie VARCHAR(50) NOT NULL,
    raca VARCHAR(50),
    data_nascimento DATE,
    sexo ENUM('M', 'F') NOT NULL,
    porte ENUM('Pequeno', 'Médio', 'Grande') NOT NULL,
    idTutor INT,
    FOREIGN KEY (idTutor) REFERENCES tutor(idTutor)
);

CREATE TABLE veterinario (
    idVeterinario INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    CRMV VARCHAR(20) UNIQUE NOT NULL,
    telefone VARCHAR(15),
    email VARCHAR(100)
);

CREATE TABLE consulta (
    idConsulta INT AUTO_INCREMENT PRIMARY KEY,
    data_consulta DATETIME NOT NULL,
    diagnostico TEXT,
    observacoes TEXT,
    custo_aplicado DECIMAL(10,2),
    idAnimal INT NOT NULL,
    idVeterinario INT NOT NULL,
    FOREIGN KEY (idAnimal) REFERENCES animal(idAnimal),
    FOREIGN KEY (idVeterinario) REFERENCES veterinario(idVeterinario)
);

CREATE TABLE prescricao (
    idPrescricao INT AUTO_INCREMENT PRIMARY KEY,
    medicamento VARCHAR(100) NOT NULL,
    via_administracao ENUM('Oral','Tópica','Injetável') NOT NULL,
    dosagem VARCHAR(50) NOT NULL,
    instrucoes TEXT,
    idConsulta INT,
    FOREIGN KEY (idConsulta) REFERENCES consulta(idConsulta)
);

CREATE TABLE especialidade (
    idEspecialidade INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

/* --- ADIÇÃO DA TABELA INTERMEDIÁRIA (M:N) --- */
CREATE TABLE veterinario_especialidade (
    idVeterinario INT,
    idEspecialidade INT,
    PRIMARY KEY (idVeterinario, idEspecialidade),
    FOREIGN KEY (idVeterinario) REFERENCES veterinario(idVeterinario),
    FOREIGN KEY (idEspecialidade) REFERENCES especialidade(idEspecialidade)
);

CREATE TABLE agendamento (
    idAgendamento INT AUTO_INCREMENT PRIMARY KEY,
    data_hora DATETIME NOT NULL,
    status ENUM('Pendente', 'Confirmado', 'Cancelado') NOT NULL,
    observacoes TEXT,
    idAnimal INT NOT NULL,
    idVeterinario INT NOT NULL,
    FOREIGN KEY (idAnimal) REFERENCES animal(idAnimal),
    FOREIGN KEY (idVeterinario) REFERENCES veterinario(idVeterinario)
);

CREATE TABLE procedimento (
    idProcedimento INT AUTO_INCREMENT PRIMARY KEY,
    tipo VARCHAR(100) NOT NULL,
    descricao TEXT,
    duracao INT,
    valor DECIMAL(10,2) NOT NULL,
    idConsulta INT NOT NULL,
    FOREIGN KEY (idConsulta) REFERENCES consulta(idConsulta)
);

CREATE TABLE fatura (
    idFatura INT AUTO_INCREMENT PRIMARY KEY,
    data_emissao DATETIME NOT NULL,
    valor_total DECIMAL(10,2) NOT NULL,
    idTutor INT NOT NULL,
    FOREIGN KEY (idTutor) REFERENCES tutor(idTutor)
);

CREATE TABLE pagamento (
    idPagamento INT AUTO_INCREMENT PRIMARY KEY,
    data_pagamento DATETIME NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    tipo ENUM('Dinheiro','Cartao','Pix') NOT NULL,
    idFatura INT NOT NULL,
    FOREIGN KEY (idFatura) REFERENCES fatura(idFatura)
);

CREATE TABLE vacina (
    idVacina INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    intervalo_dias INT NOT NULL
);

CREATE TABLE aplicacao_vacina (
    idAplicacaoVacina INT AUTO_INCREMENT PRIMARY KEY,
    data_aplicacao DATETIME NOT NULL,
    dose_reforco DATETIME,
    proxima_dose DATETIME,
    idVacina INT NOT NULL,
    idAnimal INT NOT NULL,
    idVeterinario INT NOT NULL,
    FOREIGN KEY (idVacina) REFERENCES vacina(idVacina),
    FOREIGN KEY (idAnimal) REFERENCES animal(idAnimal),
    FOREIGN KEY (idVeterinario) REFERENCES veterinario(idVeterinario)
);


INSERT INTO tutor (nome, telefone, email, endereco) VALUES
('Neil Lopes', '11999990001', 'neil@email.com', 'Rua A, 123'),
('Maria Julia', '11988880002', 'maria@email.com', 'Rua B, 456'),
('Carlos Silva', '11977770003', 'carlos@email.com', 'Rua C, 789'),
('Fernanda Lima', '11966660004', 'fernanda@email.com', 'Rua D, 321'),
('João Pedro', '11955550005', 'joao@email.com', 'Rua E, 654');

INSERT INTO animal (nome, especie, raca, data_nascimento, sexo, porte, idTutor) VALUES
('Rex', 'Cachorro', 'Labrador', '2020-01-10', 'M', 'Grande', 1),
('Mimi', 'Gato', 'Siames', '2019-05-12', 'F', 'Pequeno', 2),
('Toby', 'Cachorro', 'Bulldog', '2018-03-15', 'M', 'Médio', 3),
('Luna', 'Gato', 'Persa', '2021-07-22', 'F', 'Pequeno', 4),
('Max', 'Cachorro', 'Vira-lata', '2017-11-30', 'M', 'Grande', 5);

INSERT INTO veterinario (nome, CRMV, telefone, email) VALUES
('Dr. Ricardo', 'CRMV12345', '11911112222', 'ricardo@vet.com'),
('Dra. Ana', 'CRMV23456', '11922223333', NULL),
('Dr. Paulo', 'CRMV34567', NULL, 'paulo@vet.com'),
('Dra. Mariana', 'CRMV45678', '11944445555', 'mariana@vet.com'),
('Dr. João', 'CRMV56789', '11955556666', NULL);

INSERT INTO especialidade (nome) VALUES
('Cardiologia'),
('Dermatologia'),
('Cirurgia Geral'),
('Clínico Geral');

INSERT INTO veterinario_especialidade (idVeterinario, idEspecialidade) VALUES
(1, 1), -- Dr. Ricardo (Cardiologia)
(1, 3), -- Dr. Ricardo (Cirurgia Geral)
(2, 2), -- Dra. Ana (Dermatologia)
(4, 2), -- Dra. Mariana (Dermatologia)
(5, 4); -- Dr. João (Clínico Geral)
-- Dr. Paulo (id 3) fica sem especialidade para o teste do LEFT JOIN

INSERT INTO consulta (data_consulta, diagnostico, observacoes, custo_aplicado, idAnimal, idVeterinario) VALUES
('2025-10-01 10:00:00', 'Gripe canina', 'Tomar cuidado com temperatura', 200, 1, 1),
('2025-10-01 11:00:00', 'Vacinação felina', 'Dose reforço', 100, 2, 2),
('2025-10-02 14:00:00', 'Dermatite', 'Hidratar pele', 150, 3, 3),
('2025-10-02 15:00:00', 'Check-up geral', 'Atenção à dieta', 120, 4, 4),
('2025-10-03 09:00:00', NULL, 'Em observação', 80, 5, 5);

INSERT INTO prescricao (medicamento, via_administracao, dosagem, instrucoes, idConsulta) VALUES
('Remédio A', 'Oral', '1x/dia', 'Comer após o alimento', 1),
('Remédio B', 'Tópica', '2x/dia', 'Aplicar na pele', 2),
('Remédio C', 'Injetável', '1x/dia', 'Aplicar no consultório', 3),
('Remédio D', 'Oral', '3x/dia', 'Evitar banho', 4),
('Remédio E', 'Tópica', '2x/dia', 'Usar pomada', 5);

INSERT INTO agendamento (data_hora, status, observacoes, idAnimal, idVeterinario) VALUES
('2025-11-10 10:00:00', 'Pendente', NULL, 1, 1),
('2025-11-10 11:00:00', 'Confirmado', 'Cliente pediu urgência', 2, 2),
('2025-11-11 14:00:00', 'Cancelado', NULL, 3, 3),
('2025-11-12 15:00:00', 'Confirmado', NULL, 4, 4),
('2025-11-12 09:00:00', 'Pendente', 'Aguardando tutor', 5, 5);

INSERT INTO procedimento (tipo, descricao, duracao, valor, idConsulta) VALUES
('Cirurgia', 'Remoção de tumor', 90, 500.00, 1),
('Exame', 'Hemograma completo', 20, 120.00, 2),
('Vacinação', 'Vacina antirrábica', 15, 100.00, 3),
('Exame', 'Raio-X completo', 25, 200.00, 4),
('Limpeza dentária', 'Profilaxia oral', 45, 180.00, 5);

INSERT INTO fatura (data_emissao, valor_total, idTutor) VALUES
('2025-10-01 12:00:00', 500.00, 1),
('2025-10-01 12:00:00', 150.00, 2),
('2025-10-02 15:00:00', 100.00, 3),
('2025-10-02 16:00:00', 120.00, 4),
('2025-10-03 10:00:00', 200.00, 5);

INSERT INTO vacina (nome, intervalo_dias) VALUES
('Raiva', 365),
('Gripe', 180);

INSERT INTO aplicacao_vacina (data_aplicacao, dose_reforco, proxima_dose, idVacina, idAnimal, idVeterinario) VALUES
('2025-10-01 10:15:00', '2025-10-31 10:15:00', '2026-10-01 10:15:00', 1, 1, 1),
('2025-10-01 11:15:00', '2025-10-31 11:15:00', '2026-03-30 11:15:00', 2, 2, 2);

INSERT INTO animal (nome, especie, raca, data_nascimento, sexo, porte, idTutor)
VALUES ('Keinho', 'Coelho', 'Coelho Leão', '2021-09-09', 'M', 'Pequeno', NULL);

INSERT INTO tutor (nome, telefone, email, endereco) VALUES
('Miguel Araújo', '11977060700', 'miguel@gmail.com', 'Rua do Meio, 696');


/* 1. Liste quantos animais existem por espécie no sistema.*/
SELECT especie, COUNT(*) AS quantidade FROM animal GROUP BY especie;

/* 2. Liste espécies que possuem 2 ou mais animais cadastrados. */
SELECT especie, COUNT(*) as quantidade FROM animal GROUP BY especie HAVING COUNT(*) >= 2;

/* 3. Crie uma consulta que una:
a. Os nomes de tutores da tabela TUTOR;
b. Os nomes de veterinários da tabela VETERINARIO;
c. Inclua uma coluna chamada tipo para indicar se é Tutor ou Veterinário. */
SELECT nome AS nome_pessoa, 'Tutor' AS tipo FROM tutor
UNION 
SELECT nome AS nome_pessoa, 'Veterinário' AS tipo FROM veterinario;

/* 4. Liste os animais e seus respectivos tutores, mostrando o nome do
animal e o nome do tutor. */
SELECT a.nome AS nome_animal, t.nome AS nome_tutor
FROM animal a
JOIN tutor t ON a.idTutor = t.idTutor;

/* 5. Liste todos os veterinários e suas especialidades.
Mostre também os veterinários que ainda não têm especialidade
cadastrada. */
SELECT v.nome AS nome_veterinario, e.nome AS especialidade
FROM veterinario v
LEFT JOIN veterinario_especialidade ve ON v.idVeterinario = ve.idVeterinario
LEFT JOIN especialidade e ON ve.idEspecialidade = e.idEspecialidade;

/* 6. Liste todos os animais e seus tutores, incluindo os casos em que o
animal ainda não tem tutor cadastrado. */
SELECT a.nome AS nome_animal, t.nome AS nome_tutor
FROM animal a
LEFT JOIN tutor t ON a.idTutor = t.idTutor;

/* 7. Mostre todos os tutores e todos os animais, inclusive os tutores sem
animais e os animais sem tutor. */
SELECT t.nome AS nome_tutor, a.nome AS nome_animal
FROM tutor t
LEFT JOIN animal a ON t.idTutor = a.idTutor
UNION
SELECT t.nome AS nome_tutor, a.nome AS nome_animal
FROM tutor t
RIGHT JOIN animal a ON t.idTutor = a.idTutor;

/* 8. Crie uma consulta que mostre todas as combinações possíveis entre
veterinários e tipos de procedimento. */
SELECT v.nome AS nome_veterinario, p_tipos.tipo AS tipo_procedimento
FROM veterinario v
CROSS JOIN (SELECT DISTINCT tipo FROM procedimento) AS p_tipos;


/* 9. Liste animais cujo tutor tenha uma fatura aberta. */
SELECT DISTINCT a.nome AS nome_animal
FROM animal a
JOIN fatura f ON a.idTutor = f.idTutor
WHERE NOT (f.idFatura = ANY (SELECT idFatura FROM pagamento));

/* 10. Liste procedimentos cujo custo_base seja maior que qualquer custo
   aplicado nas consultas.  */
SELECT *
FROM procedimento
WHERE valor > ALL (SELECT custo_aplicado FROM consulta WHERE custo_aplicado IS NOT NULL);

/* 11. Liste tutores que não possuem nenhum animal cadastrado. */
SELECT nome AS nome_tutor
FROM tutor
WHERE NOT (idTutor = ANY (SELECT idTutor FROM animal WHERE idTutor IS NOT NULL));