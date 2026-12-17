# Livraria

Sistema web de uma livraria, feito com **ASP.NET Core MVC** e **MySQL**. A pessoa usuária cria uma conta, entra no sistema e cadastra livros no acervo.

Projeto de estudo do curso Técnico em Desenvolvimento de Sistemas (ETEC).

## O que o sistema faz

- **Cadastro de usuário** com nome, e-mail e senha. A senha é guardada como *hash* (`PasswordHasher` do ASP.NET Identity), nunca em texto puro.
- **Login e logout** com sessão (expira após 30 minutos sem uso).
- **Cadastro de livros** com ISBN, nome, descrição e valor. O sistema não aceita dois livros com o mesmo ISBN.
- **Rotas protegidas**: quem não está logado é redirecionado para a tela de login.
- Mensagens de sucesso e de erro de validação nos formulários.

## Tecnologias

| Camada | Tecnologia |
| --- | --- |
| Linguagem / plataforma | C# 13, .NET 9 |
| Web | ASP.NET Core MVC (Controllers + Views Razor) |
| Acesso a dados | Entity Framework Core 9 + Pomelo (MySQL) |
| Banco de dados | MySQL |
| Interface | Bootstrap e jQuery |

## Estrutura

```
Livraria-Projeto/
├── script.txt          # script SQL que cria o banco dbLivraria e as tabelas
└── Livraria/
    ├── Controllers/    # ContaController (login/cadastro) e LivroController
    ├── Models/         # Livro, Login e o contexto do Entity Framework
    ├── Views/          # telas Razor
    ├── Program.cs      # configuração (MySQL, sessão, hash de senha, rotas)
    └── appsettings.json
```

## Banco de dados

O arquivo [`script.txt`](script.txt) cria o banco `dbLivraria` com duas tabelas:

- `login` — usuários (`id`, `nome`, `email` único, `senhahash`)
- `livro` — acervo (`id`, `isbn` único, `nome`, `descricao`, `valor`)

## Como executar

Pré-requisitos: [.NET 9 SDK](https://dotnet.microsoft.com/download) e um servidor MySQL.

1. Rode o conteúdo de `script.txt` no MySQL para criar o banco e as tabelas.
2. Na pasta `Livraria/`, copie `appsettings.Development.example.json` para `appsettings.Development.json` e coloque os dados da sua conexão local:

   ```json
   {
     "ConnectionStrings": {
       "ConexaoMySQL": "Server=localhost;Database=dbLivraria;User=SEU_USUARIO;Password=SUA_SENHA;"
     }
   }
   ```

   Esse arquivo é só da sua máquina: **nunca envie a sua senha ao GitHub.**
3. Execute:

   ```powershell
   cd Livraria
   dotnet run
   ```

4. Abra o endereço que o terminal mostrar. A página inicial é a tela de login.

## Próximos passos

- Listar, editar e excluir livros.
- Criar as tabelas por *migrations* do Entity Framework em vez do script SQL.

---

Feito por [@womanu](https://github.com/womanu).
