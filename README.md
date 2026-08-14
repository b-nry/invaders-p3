# INVADERS

![Tela inicial no código fonte](invaders-imagem.png)

Um clone do jogo Space Invaders criado em Assembly P3.

---

## Sobre P3

Assembly P3 é uma linguagem criada no Instituto Superior Técnico, em Lisboa, para o fictício processador P3 para fins didáticos. Pela natureza não existente do processador, é necessário utilizar um emulador para executar seus programas.



## Compilação e Execução

Para compilar e iniciar no Linux, garanta que tenha os arquivos necessários e execute o script `run.sh`. Em outro sistema operacional, pode ser adaptado.


OBSERVAÇÕES: 
- É necessário ter tanto o arquivo p3as-linux executável ou seu equivalente de outro sistema operacional, o emulador de Assembly P3 (p3sim.jar) e Java (para executar o emulador).
- Na interface gráfica do emulador, é necessário adicionar as interrupções manualmente. São elas:
    - INT0: Mover para a esquerda
    - INT1: Mover para a direita
    - INT2: Atirar
    - INT3: Iniciar (é recomendada a barra de espaço para coerência com o texto do jogo)
