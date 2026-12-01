# Escola de Música

Aplicativo Flutter simples para gerenciar aulas de uma escola de música. Permite listar, cadastrar, editar e excluir aulas, cada uma com instrumento, aluno e professor.

## Funcionalidades

- **Listar** as aulas cadastradas
- **Cadastrar** uma nova aula pelo botão `+`
- **Editar** uma aula tocando nela na lista
- **Excluir** uma aula pelo ícone de lixeira, com diálogo de confirmação
- **Validação** dos campos: não permite salvar com algum campo vazio

## Campos de uma aula

| Campo | Exemplo |
|-------|---------|
| Instrumento | Violão |
| Aluno | Ana Souza |
| Professor | Carlos Mendes |

## Estrutura do projeto

```
lib/
├── main.dart                 # App, tela de listagem e dados iniciais
└── cadastro_aula_page.dart   # Tela de cadastro e edição
```

## Como executar

### Pré-requisitos

- [Flutter SDK](https://docs.flutter.dev/get-started/install) instalado
- Um emulador, dispositivo físico ou navegador configurado

### Passos

```bash
# clone o repositório
git clone https://github.com/seu-usuario/seu-repo.git

# entre na pasta do projeto
cd seu-repo

# instale as dependências
flutter pub get

# execute o app
flutter run
```

## Observações

- Os dados ficam apenas **em memória**: ao fechar o app, as alterações são perdidas.
- O projeto usa `Map<String, String>` para representar cada aula. Uma evolução natural seria criar uma classe `Aula` e salvar os dados com `shared_preferences`, SQLite ou Firebase.

## Tecnologias

- [Flutter](https://flutter.dev/)
- [Dart](https://dart.dev/)
- Material Design

## Licença

Projeto de estudo, sem licença definida.
