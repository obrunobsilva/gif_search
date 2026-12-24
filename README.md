# Buscador de GIFs

Aplicativo desenvolvido em **Flutter** para buscar e compartilhar GIFs, consumindo a API da [GIPHY](https://developers.giphy.com/).

Projeto desenvolvido durante os estudos de Flutter, colocando em prática consumo de API REST, grade de imagens e compartilhamento nativo.

## Funcionalidades

- **GIFs em alta** exibidos logo ao abrir o app, vindos da API da GIPHY
- **Busca por palavra-chave**, com resultados em grade de duas colunas
- **Carregar mais resultados** da busca, avançando a paginação da API
- **Tela de detalhes** ao tocar em um GIF, mostrando o título e a imagem em tamanho maior
- **Compartilhar GIF** pelo botão na tela de detalhes ou pressionando e segurando na grade, usando o compartilhamento nativo do aparelho
- **Indicador de carregamento** enquanto os GIFs são buscados e mensagem em caso de erro

## Tecnologias

- [Flutter](https://flutter.dev) / Dart
- API da [GIPHY](https://developers.giphy.com/) — fonte dos GIFs em alta e da busca
- `http` — requisições à API e download do GIF
- `share_plus` — compartilhamento nativo do arquivo
- `transparent_image` — placeholder transparente no carregamento das imagens
- `path_provider` — diretório temporário para o arquivo compartilhado

## Como rodar

Pré-requisito: [Flutter SDK](https://docs.flutter.dev/get-started/install) instalado.

```bash
git clone https://github.com/obrunobsilva/gif_search.git
cd gif_search
flutter pub get
flutter run
```

## Autor

Desenvolvido por **Bruno Silva** — Flutter Developer | AI Engineer.

- Instagram: [@obrunobsilva](https://instagram.com/obrunobsilva)
- LinkedIn: [@obrunobsilva](https://www.linkedin.com/in/obrunobsilva)
