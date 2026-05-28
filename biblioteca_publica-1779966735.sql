CREATE TABLE [autores] (
	[id_autor] int IDENTITY(1,1) NOT NULL,
	[nome] nvarchar(200) NOT NULL UNIQUE,
	[nacionalidade] nvarchar(100),
	PRIMARY KEY ([id_autor])
);
CREATE TABLE [categorias] (
	[id_categoria] int IDENTITY(1,1) NOT NULL,
	[nome_categoria] nvarchar(150) NOT NULL UNIQUE,
	PRIMARY KEY ([id_categoria])
);
CREATE TABLE [livros] (
	[id_livro] int IDENTITY(1,1) NOT NULL,
	[titulo] nvarchar(250) NOT NULL UNIQUE,
	[ano_publicacao] int UNIQUE,
	[id_autor] int NOT NULL,
	[id_categoria] int NOT NULL,
	PRIMARY KEY ([id_livro])
);
CREATE TABLE [leitores] (
	[id_leitor] int IDENTITY(1,1) NOT NULL,
	[nome] nvarchar(200) NOT NULL,
	[telefone] nvarchar(30) UNIQUE,
	PRIMARY KEY ([id_leitor])
);
CREATE TABLE [emprestimos] (
	[id_emprestimo] int IDENTITY(1,1) NOT NULL,
	[data_emprestimo] date NOT NULL,
	[data_devolucao] date,
	[id_livro] int NOT NULL,
	[id_leitor] int NOT NULL,
	PRIMARY KEY ([id_emprestimo])
);
ALTER TABLE [livros] ADD CONSTRAINT [livros_fk3] FOREIGN KEY ([id_autor]) REFERENCES [autores]([id_autor]);
ALTER TABLE [livros] ADD CONSTRAINT [livros_fk4] FOREIGN KEY ([id_categoria]) REFERENCES [categorias]([id_categoria]);
ALTER TABLE [emprestimos] ADD CONSTRAINT [emprestimos_fk3] FOREIGN KEY ([id_livro]) REFERENCES [livros]([id_livro]);
ALTER TABLE [emprestimos] ADD CONSTRAINT [emprestimos_fk4] FOREIGN KEY ([id_leitor]) REFERENCES [leitores]([id_leitor]);