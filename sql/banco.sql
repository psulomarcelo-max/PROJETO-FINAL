CREATE TABLE cliente{
    id_cliente SERIAL PRIMARY KEY,
    nome Varchar(100) NOT NULL,
    cpf Char(11) NOT NULL,
    email Varchar(150) NOT NULL,
    senha_flash	Varchar(255) NOT NULL,
    telefone Varchar(15) NOT NULL,
    cep	char(8) NOT NULL,
    logradouro Varchar(120) NOT NULL,
    numero Varchar(10) NOT NULL,
    cidade Varchar(80) NOT NULL,
    uf Char(2),
    criado_em Timestamp 
}
CREATE TABLE agencia (
    id_agencia SERIAL PRIMARY KEY,
    numero CHAR(4),
    nome VARCHAR(60) NOT NULL,
    cidade VARCHAR(80),
    uf CHAR(2),
    logradouro VARCHAR(150),
    telefone VARCHAR(15)
)

CREATE TABLE conta (
    id_conta SERIAL PRIMARY KEY,
    numero CHAR(9) UNIQUE NOT NULL,
    id_cliente INT NOT NULL,
    id_agencia INT NOT NULL,
    senha_transacao VARCHAR(255) NOT NULL,
    saldo NUMERIC(12,2) DEFAULT 0.00,
    status VARCHAR(10) DEFAULT 'Ativa',
    aberta_em TIMESTAMP,
    atualizado_em TIMESTAMP,
    FOREIGN KEY (id_cliente)
        REFERENCES cliente(id_cliente),

    FOREIGN KEY (id_agencia)
        REFERENCES agencia(id_agencia)
);


CREATE TABLE favorito (
    id_favorito SERIAL PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_conta INT NOT NULL,
    apelido VARCHAR(40),
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_cliente)
        REFERENCES cliente(id_cliente),

    FOREIGN KEY (id_conta)
        REFERENCES conta(id_conta)
);
CREATE TABLE tipo_operacao (
    id_tipo SERIAL PRIMARY KEY,
    codigo VARCHAR(12) UNIQUE NOT NULL,
    descricao VARCHAR(40) NOT NULL,
    sinal SMALLINT NOT NULL,
    ativo BOOLEAN DEFAULT TRUE
);

CREATE TABLE transferencia (
    id_transferencia SERIAL PRIMARY KEY,
    id_conta_origem INT NOT NULL,
    id_conta_destino INT NOT NULL,
    valor NUMERIC(12,2) NOT NULL,
    descricao VARCHAR(80),
    status VARCHAR(15) DEFAULT 'Pendente',
    realizada_em TIMESTAMP,
    FOREIGN KEY (id_conta_origem)
        REFERENCES conta(id_conta),

    FOREIGN KEY (id_conta_destino)
        REFERENCES conta(id_conta),
);





CREATE TABLE sessao (
    id_sessao SERIAL PRIMARY KEY,
    id_cliente INT NOT NULL,
    token VARCHAR(255) UNIQUE NOT NULL,
    ip_acesso VARCHAR(45),
    user_agent VARCHAR(255),
    criada_em TIMESTAMP,
    expira_em TIMESTAMP,
    encerrada_em TIMESTAMP,
    status VARCHAR(15) DEFAULT 'Ativa',
    FOREIGN KEY (id_cliente)
    REFERENCES cliente(id_cliente)
);


INSERT INTO cliente(nome, cpf, email, senha_flash, telefone, cep, logradouro, numero, cidade, uf)
VALUES('Paulo', '42890210855', 'poasaowow@gmail.com', '123456', '15991169889', '18430202', 'rua maria diniz vieira de souza', 'Itapetininga', 'Sp');

INSERT INTO agencia(numero, nome, cidade, uf, logradouro, telefone)
VALUES('12543', 'Pedrolins', 'Itapetininga', 'Sp','RUA Josezinho ademir aguiar','12049856993')

INSERT INTO CONTA (numero, senha_transacao, saldo, status, aberto em, atualizado_em)
valeus ('Paulo Marcelo', 'Senh@Cont@', '10,00', 'Ativa', '2026-11-27 10:00:00', '2026-11-30 12:00:00');

INSERT INTO sessão(token, ip_acesso, user_agente,criada_em, expira_em ,encerrada_em, status)
VALUES('090318239392404','324252627282455','agente','2026-10-22  20:00:00','2030-12-25  20:00:00','2027-05-20 20
', 'Ativo');

INSERT INTO (descricao, status )
VALUES('Faça sua trasnferencia aqui','Ativo' )

INSERT INTO (apelido, criado_em)
Values('Jonas', '2026-11-27 10:00:00')


INSERT INTO operacao (valor, saldo_apos, descricao, realizada_em)
valeus ('20,00', '30,00', 'deposito', 2026-11-27 13:00:00)