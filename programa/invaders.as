;------------------------------------------------------------------------------;
; ZONA I: Definicao de constantes
;         Pseudo-instrucao : EQU
;------------------------------------------------------------------------------;
;essenciais -> endereços e valores especiais
CR					EQU     0Ah
FIM_TEXTO			EQU     '@'
IO_READ				EQU     FFFFh
IO_WRITE			EQU     FFFEh
IO_STATUS			EQU     FFFDh
INITIAL_SP			EQU     FDFFh
CURSOR				EQU     FFFCh
CURSOR_INIT			EQU     FFFFh
;caracteres
BALA				EQU		'O'
CHAR_OVNI			EQU		'X'
CHAR_OVNI2			EQU		'x'
PAREDE				EQU		'#'
VAZIO				EQU		' '
ZERO				EQU		'0'
;direções, ativações, etc
ATIVO				EQU		1d
DIREITA				EQU		1d
ESQUERDA			EQU		-1d
INATIVO				EQU		-1d
;posições
COLUNA_VIDAS		EQU		76d
MEIO_TELA			EQU		38d
POS_MSG				EQU		10d
POS_PTOS			EQU		12d
LINHA_CANHAO		EQU		21d
;tamanhos e limites
ALTURA_TELA			EQU		24d
LARGURA_TELA		EQU		80d
LIMITE_LINHA_OVNIS	EQU		19d
N_LINHAS_OVNIS		EQU		3d
TAMANHO_CANHAO		EQU		3d
TAMANHO_LINHA		EQU		81d
TAMANHO_OVNI		EQU		6d
LIMITE_ESQUERDO_CANHAO		EQU		1d
LIMITE_DIREITO_CANHAO		EQU		76d
LIMITE_ESQ_OVNI		EQU		2d
LIMITE_DIR_OVNI		EQU		78d
;temporizador
TIMER_UNITS			EQU     FFF6h ;intervalos de 100ms pra cada interrupção
ACTIVE_TIMER		EQU     FFF7h ;iniciar (1) ou parar (0) a partir do bit mais significativo
;outros
PONTOS_POR_OVNI		EQU		74d
PONTUACAO_MAXIMA	EQU		666d
UMA_LINHA			EQU		100000000b
VIDAS_INICIAIS		EQU		3d

;------------------------------------------------------------------------------;
; ZONA II: definicao de variaveis
;          Pseudo-instrucoes : WORD - palavra (16 bits)
;                              STR  - sequencia de caracteres (cada ocupa 1 palavra: 16 bits).
;          Cada caracter ocupa 1 palavra
;------------------------------------------------------------------------------;
                ORIG    8000h
;------------------------------------------------------------------------------
; Mapa
M00             STR     '################################################################################', FIM_TEXTO
M01             STR     '# PONTOS: 000                          #                            VIDAS:  3  #', FIM_TEXTO
M02             STR     '################################################################################', FIM_TEXTO
M03             STR     '#                                                                              #', FIM_TEXTO
M04             STR     '#  xXXXXx       xXXXXx       xXXXXx                                            #', FIM_TEXTO
M05             STR     '#  xXXXXx       xXXXXx       xXXXXx                                            #', FIM_TEXTO
M06             STR     '#  xXXXXx       xXXXXx       xXXXXx                                            #', FIM_TEXTO
M07             STR     '#                                                                              #', FIM_TEXTO
M08             STR     '#                                                                              #', FIM_TEXTO
M09             STR     '#                                                                              #', FIM_TEXTO
M10             STR     '#                                                                              #', FIM_TEXTO
M11             STR     '#                                                                              #', FIM_TEXTO
M12             STR     '#                                                                              #', FIM_TEXTO
M13             STR     '#                                                                              #', FIM_TEXTO
M14             STR     '#                                                                              #', FIM_TEXTO
M15             STR     '#                                                                              #', FIM_TEXTO
M16             STR     '#                                                                              #', FIM_TEXTO
M17             STR     '#                                                                              #', FIM_TEXTO
M18             STR     '#                                                                              #', FIM_TEXTO
M19             STR     '#                                                                              #', FIM_TEXTO
M20             STR     '#                                                                              #', FIM_TEXTO
M21             STR     '#                                                                              #', FIM_TEXTO
M22             STR     '#                                                                              #', FIM_TEXTO
M23             STR     '################################################################################', FIM_TEXTO
CANHAO          STR     'IOI', FIM_TEXTO
Ovnis			STR     '#  xXXXXx       xXXXXx       xXXXXx                                            #', FIM_TEXTO
	
; Desenho de um OVNI da tela inicial :D
;   .:::::.
; _/.......\_
;(__x__X__x__)

; Tela Inicial
I00             STR     '################################################################################', FIM_TEXTO
I01             STR     '#                                                                              #', FIM_TEXTO
I02             STR     '#              +++++     +     +                                               #', FIM_TEXTO
I04             STR     '#                +       + +   +                   .:::::.                     #', FIM_TEXTO
I05             STR     '#                +       +  +  +                 _/.......\_                   #', FIM_TEXTO
I03             STR     '#                +       +   + +                (__x__X__x__)                  #', FIM_TEXTO
I06             STR     '#              +++++     +     +                                               #', FIM_TEXTO
I07             STR     '#                                                     .:::::.                  #', FIM_TEXTO
I08             STR     '#                                                   _/.......\_                #', FIM_TEXTO
I09             STR     '#                    +       +         +           (__x__X__x__)               #', FIM_TEXTO
I10             STR     '#                     +     +         + +                                      #', FIM_TEXTO
I11             STR     '#                      +   +         +   +               .:::::.               #', FIM_TEXTO
I12             STR     '#                       + +         + + + +            _/.......\_             #', FIM_TEXTO
I13             STR     '#                        +         +       +          (__x__X__x__)            #', FIM_TEXTO
I14             STR     '#                                                                              #', FIM_TEXTO
I15             STR     '#                                                                              #', FIM_TEXTO
I16             STR     '#                               +++        +++++     ++++       +++++          #', FIM_TEXTO
I17             STR     '#                               +   +      +         +   +      +              #', FIM_TEXTO
I18             STR     '#                               +    +     +++++     ++++        +++           #', FIM_TEXTO
I19             STR     '#                               +   +      +         +   +          +          #', FIM_TEXTO
I20             STR     '#                               +++        +++++     +    +     +++++          #', FIM_TEXTO
I21             STR     '#   - APERTE ESPACO -                                                          #', FIM_TEXTO
I22             STR     '#                                                                              #', FIM_TEXTO
I23             STR     '################################################################################', FIM_TEXTO

MsgVitoria		STR		'PARABENS!!! VOCE VENCEU! :D          (aperte ESPACO)', FIM_TEXTO
MsgDerrota		STR		'VOCE PERDEU!!!!!! :(                 (aperte ESPACO)', FIM_TEXTO


;botões
JogoIniciado	WORD	INATIVO
TiroDado		WORD	INATIVO
TimerAtivo		WORD	INATIVO
DirecaoOvni		WORD	DIREITA
;posições
CabecaOvni		WORD	3d
ClockOvni		WORD	INATIVO
ColunaBala		WORD	0d
ColunaCanhao	WORD    38d
LinhaBala		WORD    20d
LinhaOvni		WORD	4d
PeOvni			WORD	35d
;pontos,vidas,etc
Pontos			WORD	0d
Vidas			WORD	3d
RetardoOvni		WORD	1d





;------------------------------------------------------------------------------;
; ZONA III: definicao de tabela de interrupções                                
;------------------------------------------------------------------------------;
                ORIG    FE00h                                                 
;------------------------------------------------------------------------------
INT0            WORD    MoveCanhaoEsq
INT1            WORD    MoveCanhaoDir
INT2            WORD    Atira
INT3            WORD    Inicia
INT4			WORD	Interrup4

                ORIG    FE0Fh
INT15           WORD    Timer


;------------------------------------------------------------------------------;
; ZONA IV: codigo                                                              
;        conjunto de instrucoes Assembly, ordenadas de forma a realizar        
;        as funcoes pretendidas                                                
;------------------------------------------------------------------------------;
                ORIG    0000h
;------------------------------------------------------------------------------
                JMP     Main


;------------------------------------------------------------------------------;
; Interrupção 0 - Mover nave para esquerda                                     
;------------------------------------------------------------------------------;
;chama a função MoveCanhao com o argumento ESQUERDA em R1
MoveCanhaoEsq:	PUSH		R1
				MOV			R1,				ESQUERDA
				CMP			R1,				M[TimerAtivo] ;timer inativo = menu, fim de jogo... e não pode mover aí
				JMP.NZ		MoveCanhao
				POP			R1
				RTI
 
;------------------------------------------------------------------------------;
; Interrupção 1 - Mover nave para direita                                      
;------------------------------------------------------------------------------;
;idêntica a Interrupção 0, porém envia o argumento DIREITA em R1
MoveCanhaoDir:	PUSH		R1
				MOV			R1,				DIREITA
				CMP	R1,		M[TimerAtivo]
				JMP.Z		MoveCanhao
				POP	R1
				RTI



;------------------------------------------------------------------------------;
; Interrupção 2 - Função  Atira                                                
; Diz ao programa que o jogador puxou o gatilho, e deve criar uma bala depois  
; A bala sobe no Timer mais adiante                                            
;------------------------------------------------------------------------------;
Atira:		PUSH	R1
			PUSH	R2

			;checa se já está atirando
			MOV		R1,				ATIVO
			CMP		R1,				M[TiroDado]
			JMP.Z	FimAtira
		
			;se não está atirando, atira:
			;atualiza var
			MOV		M[TiroDado],	R1
			MOV		R1,				M[ ColunaCanhao ]
			MOV		M[ColunaBala],	R1	

			;atualiza forma da nave
			MOV		R1,				VAZIO
			MOV		R2,				CANHAO
			INC		R2	
			MOV		M[R2],			R1


FimAtira:	POP     R2
			POP		R1
			RTI



;------------------------------------------------------------------------------;
; Interrupção 3 - Inicia                                                       
;------------------------------------------------------------------------------;
Inicia:		PUSH		R1
			CALL		AtivaTimer
			MOV	R1,		ATIVO
			CMP	R1,		M[JogoIniciado]
			CALL.NZ		TentaDeNovo						;se o jogo já foi iniciado antes, reseta dessa vez; evita resetar no meio da partida iniciada
			MOV			M[JogoIniciado],	R1			;se o jogo não estava iniciado antes, inicia
			POP	R1
			JMP	Timer

                

;------------------------------------------------------------------------------;
; Interrupção 4 - Debug                                                        
; Use para chamar qualquer função que quiser                                   
;------------------------------------------------------------------------------;
Interrup4:	RTI 



;------------------------------------------------------------------------------;
; Função Timer                                                                 
;------------------------------------------------------------------------------;
Timer:		PUSH		R1
			PUSH		R2
			PUSH		R3

			;checa se pode puxar outras funções associadas ao timer
			MOV			R1,					INATIVO
			CMP			R1,					M[TimerAtivo]
			JMP.Z		FimTimer
	
			;funções associadas ao Timer:	
			CALL		ConfigureTimer
			INC			M[ClockOvni]	
			MOV			R1,					M[RetardoOvni]
			CMP			R1,					M[ClockOvni]		;garante que os OVNIs serão mais lentos que o jogador, proporcional a RetardoOvni
			CALL.Z		DeslizaOvni
			;confere se o tiro foi dado e se pode subir a bala
			MOV			R1,					ATIVO
			CMP			R1,					M[TiroDado]
			JMP.NZ		FimTimer
			CALL		SobeTiro

FimTimer:	POP     	R3
			POP     	R2  
			POP     	R1
			RTI



ConfigureTimer:	PUSH	R1
                MOV		R1,					1d
                MOV		M[TIMER_UNITS],		R1
                MOV		R1,					M[TimerAtivo]	;o timer só corre com essa variável ligada
                MOV		M[ACTIVE_TIMER],	R1
				POP		R1
				RET



;------------------------------------------------------------------------------;
; Função Printar                                                               
; Responsável por escrever as telas de fundo (inicial ou mapa de jogo)         
; Busca na memória os endereços e os escreve na tela.                          
;------------------------------------------------------------------------------;
Printar:		PUSH		R1
				PUSH		R2
				PUSH		R3
				PUSH		R4

			
IniciaPrintar:	MOV     	R1,				0d ;coluna
				MOV			R2,				0d ;linha

				;Se o jogo está rolando, printar o Mapa
				MOV			R4,				ATIVO
				CMP			R4,				M[TimerAtivo]
				JMP.Z		PrintarM

;Se estamos no Menu, printar a Tela Inicial
PrintarI:		MOV			R4,				I00 		;endereco da string da tela inicial
				JMP			CyclePrintar
;Se não estamos no Menu, printar o Mapa
PrintarM:		MOV			R4,				M00 		;endereco da string do mapa de jogo
;				JMP			CyclePrintar

CyclePrintar:	MOV     	R3,				M[R4]		;char do mapa/inicio
                MOV     	M[CURSOR],		R1			
                MOV     	M[IO_WRITE],	R3
                INC     	R4
                INC     	R1
                CMP     	R3,				FIM_TEXTO
                JMP.NZ  	CyclePrintar
				
				;se chegamos no fim de uma string, passamos para baixo, até o final da tela
                INC     	R2
                MOV     	R1,				R2
                SHL     	R1,				8d
                CMP     	R2,				ALTURA_TELA
                JMP.NZ		CyclePrintar
				
				;printamos a nave caso estejamos na partida
				MOV			R3,				INATIVO
				CMP			R3,				M[TimerAtivo]
				JMP.Z		FimPrintar	
				CALL		AtualizaCanhao

FimPrintar:		POP			R4
				POP			R3
				POP			R2
				POP			R1
				RET
 

;------------------------------------------------------------------------------;
; Função AtualizaCanhao                                                        
; Escreve o canhão na tela (não na memória)                                    
;------------------------------------------------------------------------------;
AtualizaCanhao: PUSH    R1
                PUSH    R2
                PUSH    R3
                PUSH    R4
		
                ;guarda posicao atual da coluna nave (alterada pelas interrupcoes)
                MOV     R1,                  M[ ColunaCanhao ]

                ;guarda endereco da string
                MOV     R2,                  CANHAO

                ;mover cursor pra Posicao onde a nave deve estar
                MOV     R3,                  LINHA_CANHAO ;linha da nave
                SHL     R3,                  8d
                OR      R3,                  R1

CycleAttCanhao:	MOV     R4,                  M[ R2 ] ;recebe char
                MOV     M[ CURSOR ],         R3
                CMP     R4,                  FIM_TEXTO
                JMP.Z   FimAttCanhao

                MOV     M[ IO_WRITE ],       R4

                INC     R2
                INC     R3
                JMP     CycleAttCanhao


FimAttCanhao:	POP     R4
                POP     R3
                POP     R2
                POP     R1
                RET



;------------------------------------------------------------------------------;
; Função MoveCanhao                                                            
; Recebe R1 como entrada                                                       
; R1=-1 -> mover esquerda                                                      
; R1=1 -> mover direita                                                        
;------------------------------------------------------------------------------;
MoveCanhao:		PUSH		R2
                PUSH		R3
                PUSH		R4
				PUSh		R5

		;se for pra esquerda:	
				CMP			R1,			ESQUERDA
				JMP.Z		Esq

;se for para a direita:
Dir:			MOV			R2,			LIMITE_DIREITO_CANHAO
				JMP			ChecaCanhao	

Esq:			MOV			R2,			LIMITE_ESQUERDO_CANHAO
;				JMP			ChecaCanhao	;redundante


;checar limites                
ChecaCanhao:	MOV			R5,			M[ColunaCanhao]
                CMP			R5,			R2
                JMP.Z		EndCanhao

                ;move cursor
;               MOV			R5,			M[ ColunaCanhao ]  ; posicao da nave
                MOV			R2,			LINHA_CANHAO ;linha da nave
                SHL			R2,			8d
                OR			R2,			R5

				;contador
				MOV			R4,			0d
                ;espaco vazio pra apagar a nave na posicao velha
				MOV			R3,			VAZIO

ApagaCanhao:	MOV			M[CURSOR],	R2
				MOV			M[IO_WRITE],R3
				INC			R2							;move cursor
				INC			R4							;contador++
				CMP			R4,			TAMANHO_CANHAO
				JMP.NZ		ApagaCanhao


                ;atualiza a variavel da pos da nave
				;lembrando: esquerda=-1, direita=+1, portanto acrescenta ou subtrai uma coluna
                ADD 	    M[ColunaCanhao],			R1


EndCanhao:		POP			R5
				POP			R4
				POP			R3
				POP			R2
				POP			R1
                
                ;escreve o canhao pronto
                CALL		AtualizaCanhao
                RTI									;usamos RTI pois é dado um JMP lá em cima



;------------------------------------------------------------------------------;
; Função SobeTiro                                                              
; atualiza a posicao da bala pra poder subir                                   
; funciona junto com o Timer                                                   
;------------------------------------------------------------------------------;
SobeTiro:	PUSH	R1
                PUSH    R2
                PUSH    R3
                PUSH    R4
                PUSH    R5
		
; CHECA
ChecaTiro:		MOV		R1,		M00				;R1= endereço da primeira linha do mapa jogável
				MOV		R2,		M[LinhaBala]	;R2=linha inicial da bala
				;não precisamos decrementar R2 pois a bala sobe antes de ser printada
				MOV		R4,		M[ColunaBala]	;R4= coluna onde a bala deve estar
				MOV		R3,		TAMANHO_LINHA	;R3= tamanho de uma linha qualquer
	
				MUL		R2,		R3		;R2|R3= (LinhaBala)*TAMANHO_LINHA -> Pular x posições até a linha desejada
				;(em MUL ambos os registradores armazenam o resultado, com o da direita usando os menos significativos)
				ADD		R4,		R3		;R4= coluna desejada+linha desejada -> Quanto quero deslocar no total
	
				ADD		R4,		R1		;R4= deslocamento desejado + primeira pos do Mapa

				MOV		R5,		M[R4] 	;R5= CHAR ALVO


				
				;Se o CHAR ALVO é espaço vazio (não é inimigo/teto): escreve o tiro
				CMP		R5,					VAZIO
				JMP.Z	EscreveTiro
				;Se o CHAR ALVO é um inimigo, apaga ele
				CMP		R5,					CHAR_OVNI2
				CALL.Z	ApagaOvni
				CMP		R5,					CHAR_OVNI
				CALL.Z	ApagaOvni

				JMP		TerminaTiro
	
	
				;move cursor pra ultima bala escrita
TerminaTiro:	MOV		R1,					M[ColunaBala]  ; coluna do char da nave+1
                INC		R1	
                MOV		R2,					M[LinhaBala]
                INC		R2
				SHL		R2,					8d
                OR      R2,					R1		; R2 = LinhaCanhao | ColunaBala
                MOV     M[CURSOR],			R2
                ;apaga ultima bala
				MOV     R3,					VAZIO
                MOV     M[IO_WRITE],		R3

		;reseta vars e termina o tiro finalmente
				MOV		R1,					INATIVO
				MOV		M[TiroDado],		R1
				MOV		R1,					LINHA_CANHAO
				DEC		R1
				MOV		M[LinhaBala],		R1
				;atualiza forma da nave 
				MOV		R1,					BALA
				MOV		R2,					CANHAO
				INC		R2
				MOV		M[R2],				R1
				CALL	AtualizaCanhao
				JMP		FimTiro

EscreveTiro:	MOV     R1,                  M[ ColunaBala ]  ; coluna do char da nave+1
                INC     R1
                MOV     R2,                  M[ LinhaBala ]  ; inicialmente 20 = altura da nave-1
                SHL     R2,                  8d
                OR      R2,                  R1		; R2 = LinhaCanhao | ColunaBala
                MOV     M[ CURSOR ],         R2

                ;bala
                MOV     R3,                  BALA

                ;spawna a bala
                MOV     M[ IO_WRITE ],       R3
		
				;att proxima posicao
				MOV		R1,					M[LinhaBala]
				DEC		R1
				MOV		M[LinhaBala],		R1	
		
				;apaga bala velha
				MOV		R3,					VAZIO
				MOV		R1,					UMA_LINHA
				ADD		R2,					R1	;sobe 1 linha no cursor
				MOV		M[CURSOR],			R2
				MOV		M[IO_WRITE],		R3		 
				JMP		FimTiro

FimTiro:		POP		R5
                POP     R4
                POP     R3
                POP		R2
                POP		R1
                RET





;------------------------------------------------------------------------------;
; Função ApagaOvni                                                             
; Quando uma bala acerta um inimigo, ele é apagado da memória                  
;------------------------------------------------------------------------------;

ApagaOvni:	CALL	Pontuar		;após acertar um inimigo, atualizamos a pontuação
			PUSH	R1
			PUSH	R2
			PUSH	R3
			PUSH	R4
			PUSH	R5
	
			;acessando a posição que contém um inimigo acertado pelo tiro
			;mesmos princípios da ChecaTiro
			MOV		R1,			M00				;R1= endereço da primeira linha
			MOV		R2,			M[LinhaBala]	
			MOV		R4,			M[ColunaBala]	;R4= coluna da bala
			MOV		R3,			TAMANHO_LINHA	;R3= tamanho de toda linha		
			MUL		R2,			R3				;R2|R3= (LinhaBala-1)*TAMANHO_LINHA -> Pular R2 Linhas
			ADD		R4,			R3				;R4= ColunaBala+Linha-> Quanto quero deslocar no total
			ADD		R4,			R1				;R4= deslocamento desejado + primeira pos do Mapa



			MOV		R1,			VAZIO			;espaço vazio
			MOV		R2,			0d				;contador
			MOV		R3,			TAMANHO_OVNI
			INC		R3
			INC		R3							;tamanho do ovni +2

CycleApagaOvni:	DEC		R4
				MOV		R5,			M[R4] 		;R5= CHAR ALVO
				CMP		R5,			R1		;Se o CHAR ALVO é espaço vazio, termina 
				JMP.NZ	CycleApagaOvni

;resumo do que vem a seguir: vamos do espaço vazio antes do ovni até o espaço vazio depois do ovni apagando
;escolhi ir dos espaços vazios antes e depois para garantir que ele seja apagado caso se mova antes da conclusão
;pois caso um ovni se mova antes de ser apagado sem isso em mente, ele vai ficar com um char "vivo"

				DEC		R4					;DEC para começar no espaço vazio no primeiro laço
ApagandoOvni:	INC		R4					
				MOV		M[R4],		R1
				INC		R2
				CMP		R2,			R3	
				JMP.NZ	ApagandoOvni

				CALL	Printar				;escrevemos as strings atualizadas
				POP	R5
				POP	R4
				POP	R3
				POP	R2
				POP	R1
				CALL	ChecaVitoria		;depois do OVNI for deletado, checamos a pontuação para ver se ele foi o último
				RET



;------------------------------------------------------------------------------;
; Seção Desliza                                                                
; Faz os OVNIs se moverem para direita ou para a esquerda                      
; Atua diretamente na memória também                                           
;------------------------------------------------------------------------------;
VaiPraDir:	MOV		R1,				0d
			CALL	DesceOvni
			CALL	DesceOvni
			CALL	DesceOvni
			MOV		R1,				DIREITA
			MOV		M[DirecaoOvni],	R1
			RET

VaiPraEsq:	MOV		R1,				0d
			CALL	DesceOvni
			CALL	DesceOvni
			CALL	DesceOvni
			MOV		R1,				ESQUERDA
			MOV		M[DirecaoOvni],	R1
			RET




DeslizaOvni:	PUSH 	R1
		PUSH 	R2
		PUSH 	R3
		PUSH 	R4
		PUSH	R5
		PUSH	R6
		PUSH	R7

		MOV		R7,				M[LinhaOvni]				;cópia da posição dos ovnis (linha)
		MOV		R6,				0d							;contador

		;ovnis deslizam a cada vez que o clock (incrementado no timer) é igual ao retardo
		;então agora resetamos o clock
		MOV		R1,				INATIVO
		MOV		M[ClockOvni],	R1

		;Checa paredes
		MOV		R1,				M[CabecaOvni]
		CMP		R1,				LIMITE_ESQ_OVNI
		CALL.Z	VaiPraDir

		MOV		R1,				M[PeOvni]
		CMP		R1,				LIMITE_DIR_OVNI
		CALL.Z	VaiPraEsq

		
		;acessa a linha da memória a ser deslizada
IniciaDesliza:	MOV		R5,			M[DirecaoOvni]
				MOV		R1,			M00		;R1= endereço da primeira linha
				MOV		R2,			R7		;
				MOV		R3,			TAMANHO_LINHA	;R3= tamanho de toda linha	
				MUL		R2,			R3		;R2|R3= (Linha)*TAMANHO_LINHA -> Pular R2 Linhas
				ADD		R3,			R1		;R3= deslocamento desejado + primeira pos do Mapa


				;inicia R1 e R4 para deslizar os caracteres da memória
				MOV		R1,			VAZIO
				MOV		R4,			PAREDE

		
				CMP		R5,			DIREITA
				JMP.Z	CycleDesliza

				;Se estivermos indo pra esquerda, coloca R3 na direita da tela (inicio)
				ADD		R3,			LARGURA_TELA 	;vai pra ultima coluna
				DEC		R3							;ultima coluna de vdd
		
				;R3 -> ponteiro
				;R2 -> temp1
				;R1 -> temp2
				;R4 -> final

CycleDesliza:	ADD		R3,			R5
				;precisamos comparar apenas 1 vez, pois a parede é a posição 79, ímpar
				CMP		R4,			M[R3]
				JMP.Z	Deslinha
				MOV		R2,			M[R3]
				MOV		M[R3],		R1
				ADD		R3,			R5
				MOV		R1,			M[R3]
				MOV		M[R3],		R2
				JMP		CycleDesliza


				;proximas linhas
Deslinha:		INC		R7
				INC		R6
				CMP		R6,			N_LINHAS_OVNIS		;numero de descidas
				JMP.NZ	IniciaDesliza

FimDesliza:	ADD	M[PeOvni],	R5
		ADD		M[CabecaOvni],	R5
		CALL	Printar
		CALL	ChecaDerrota
		POP		R7
		POP		R6
		POP 	R5
		POP		R4
		POP 	R3
		POP 	R2
		POP 	R1
		RET






;------------------------------------------------------------------------------------------------

;------------------------------------------------------------------------------;
; Seção DesceOvni:
; Em poucas palavras faz as 3 filas de OVNIs descerem 1 linha
; Faz isso copiando a linha de cima para a linha de baixo, 
;   até chegar na primeira e copiar o teto vazio
;------------------------------------------------------------------------------;


DesceOvni:	PUSH 	R1
		PUSH 	R2
		PUSH 	R3
		PUSH 	R4
		PUSH	R5
		PUSH	R6
		PUSH	R7

		MOV	R6,		0d
		MOV	R7,	M[LinhaOvni]	;

		;acessa a linha da memória 
IniciaDesce:	MOV	R1,	M00		;R1= endereço da primeira linha
				
		MOV	R2,	R7
		ADD	R2,	2d		; LinhaOvnis é a linha do ovni mais acima. Logo precisamos descer 2 vezes para alcançar a linha vazia abaixo de todos os OVNIs
		

		MOV	R4,	R2		;
		INC	R4			;linha imediatamente abaixo dos ovnis

		MOV	R3,	TAMANHO_LINHA	;R3= tamanho de toda linha
		MUL	R2,	R3		;R2|R3= (LinhaBala-1)*TAMANHO_LINHA -> Pular R2 Linhas
		ADD	R3,	R1		;R3= deslocamento desejado + primeira pos do Mapa

		MOV	R5,	TAMANHO_LINHA
		MUL	R4,	R5
		ADD	R5,	R1

		;R5 -> ponteirobaixo
		;R3 -> ponteiroalto
		;R1 -> temp1
		;R4 -> final

		MOV	R4,		PAREDE

CycleDesce:	INC	R3			;R3= posição 1 da linha
		INC	R5
		CMP	R4,			M[R3]
		JMP.Z	FimDesce
		MOV	R1,			M[R3]
		MOV	M[R5],			R1
		JMP	CycleDesce

		;proximas linhas
FimDesce:	DEC	R7			;abaixa linha
		INC	R6			;contador++
		MOV	R1,			N_LINHAS_OVNIS	
		INC R1
		CMP	R6,			R1
		JMP.NZ	IniciaDesce


FimDesce2:	INC	M[LinhaOvni]
		
;		CALL	ChecaDerrota

		POP	R7
		POP	R6
		POP 	R5
		POP	R4
		POP 	R3
		POP 	R2
		POP 	R1
		RET



;------------------------------------------------------------------------------;
; Seção Pontuar:
; Atualiza e escreve o valor dos pontos na memória
; Faz isso tirando o resto da divisão por 10 de um número e escrevendo-o a direita
; Depois divide o quociente por 10 novamente e tira o resto novamente...
; Assim extrai todos os algarismos, de trás para frente
;------------------------------------------------------------------------------;

Pontuar: PUSH	R1
		PUSH	R2
		PUSH	R3
		PUSH	R4
		PUSH	R5

		;att pontuação
		MOV		R1,			PONTOS_POR_OVNI
		ADD		M[Pontos],	R1

		;move ponteiro pra posicao
		MOV		R1,			M01		 ;R1= endereço da linha onde está o display da pontuação
		MOV		R2,			POS_PTOS ;posição dos pontos
		ADD		R1,			R2

		MOV		R2,			ZERO
		MOV		R3,			VAZIO
		MOV		R4,			R1

LimpaPontos:	MOV			M[R4],		R2
				DEC			R4
				CMP			M[R4],		R3
				JMP.NZ		LimpaPontos


				MOV			R2,			M[Pontos]			;dividendo
				MOV			R3,			10d					;dividimos por 10 para dividir os algarismos na base 10
				MOV			R4,			VAZIO

		;escrevendo os dígitos:	
CyclePontua:	DIV	R2,		R3		;R3 = resto da divisão
		ADD		M[R1],		R3
		MOV		R3,			10d
	
		DEC		R1
		CMP		M[R1],		R4
		JMP.NZ	CyclePontua

		POP		R5
		POP		R4
		POP		R3
		POP		R2
		POP		R1
		RET



;------------------------------------------------------------------------------;
; Função AttVidas:
; Escreve o valor contido na var Vidas na tela
;------------------------------------------------------------------------------;

AttVidas:	PUSH	R1
			PUSH	R2

			;move ponteiro pra posicao
			MOV		R1,		M01				;R1= endereço da primeira linha
			MOV		R2,		COLUNA_VIDAS
			ADD		R1,		R2

			;Limpa o valor escrito
			;Precisamos colocar 0 primeiro pois imprimimos um CHAR, e não um INT
			;Daí incrementamos o char
			MOV		R2,		ZERO
			MOV		M[R1],	R2

			;atualiza
			MOV		R2,		M[Vidas]
			ADD		M[R1],	R2

			POP		R2
			POP		R1
			RET





;------------------------------------------------------------------------------;
; Função EscreveStr:
; Escreve uma string na tela em uma posição arbitrária.
; Usada na Vitoria e Derrota
;------------------------------------------------------------------------------;

EscreveStr:	PUSH	R2
			PUSH	R3
			MOV		R2,		POS_MSG	;linha
			MOV		R3,		POS_MSG	;coluna
			SHL		R2,		8d
			OR		R2,		R3
			MOV		R3,		M[R1]

CycleEscreve:	MOV		M[CURSOR],		R2
				MOV		M[IO_WRITE],	R3
				INC		R1
				INC		R2
				MOV		R3,				M[R1]
				CMP		R3,				FIM_TEXTO
				JMP.NZ	CycleEscreve

FimEscreve:	POP	R2
			POP	R3
			RET



;------------------------------------------------------------------------------;
; Seção Vitória:
;------------------------------------------------------------------------------;
ChecaVitoria:	PUSH	R1
		MOV	R1,		PONTUACAO_MAXIMA
		CMP	R1,		M[Pontos]
		CALL.Z	Vitoria
		POP	R1
		RET

Vitoria:	PUSH	R1

		MOV	R1,			INATIVO
		MOV	M[JogoIniciado],	R1

		;limpa tela
		CALL	LimparMapa

		;imprime tela
		CALL	Printar

		;imprime msg
		MOV	R1,		MsgVitoria
		CALL	EscreveStr

		;desativa funções do timer
		CALL	DesativaTimer
	
		;restaura vidas
		CALL	RestauraVidas

		;atualiza nave
		;

		POP	R1
		RET

;------------------------------------------------------------------------------;
; Seção Derrota:
;------------------------------------------------------------------------------;
ChecaDerrota:	PUSH	R1
				MOV		R1,					LIMITE_LINHA_OVNIS
				CMP		R1,					M[LinhaOvni]
				CALL.Z	Derrota						;condição de derrota: ovnis atingirem certa altura limite
				POP	R1
				RET

Derrota:		PUSH	R1
				MOV		R1,					0d

				MOV		R1,					INATIVO
				MOV		M[JogoIniciado],	R1
	
				;diminui vidas
				DEC		M[Vidas] 
				CALL	AttVidas

				;verifica se bateu 0 vidas
				MOV		R1,					0d
				CMP		R1,					M[Vidas]
				JMP.Z	Derrota0Vidas

				;limpa tela
				CALL	LimparMapa

				;imprime tela
				CALL	Printar

				;imprime mensagem de derrota
				MOV		R1,					MsgDerrota
				CALL	EscreveStr

				CALL	DesativaTimer

				POP		R1
				RET

; caso o jogador perca todas as vidas, ele volta à tela inicial e o jogo reseta inteiro
Derrota0Vidas:	CALL	DesativaTimer
				CALL	RestauraVidas
				CALL	Printar
				POP		R1
				RET



;------------------------------------------------------------------------------;
; Funções auxiliares do FIM DO JOGO (TIMER)
;------------------------------------------------------------------------------;

;atualizam a var TimerAtivo, que permite chamada de funções na seção Timer
AtivaTimer:		PUSH	R1
				MOV		R1,				ATIVO
				MOV		M[TimerAtivo],	R1
				POP		R1
				RET

DesativaTimer:	PUSH	R1
				MOV		R1,				INATIVO	
				MOV		M[TimerAtivo],	R1
				POP		R1
				RET


;------------------------------------------------------------------------------;
; Função TentaDeNovo:
; Chama várias funções de limpeza que resetam o jogo
; chamada após iniciar o jogo depois de uma vitória ou derrota
;------------------------------------------------------------------------------;
;reseta o jogo inteiro
TentaDeNovo:	PUSH	R1

		CALL	AttVidas	

		CALL RestauraVars

		CALL	LimparMapa
		
		CALL	ResetaOvnis

		CALL	RestauraPontos

		CALL	Printar

		POP		R1
		RET


;------------------------------------------------------------------------------;
; Funções auxiliares de RESETAR O JOGO:
;------------------------------------------------------------------------------;

; todos os valores aqui são os mesmos nas áres de declaração das variáveis
; não julguei necessário criar constantes para isso
RestauraVars:	MOV	R1,					INATIVO
		MOV	M[TiroDado],		R1
		MOV	M[ColunaBala],		R1
		MOV	R1,					MEIO_TELA
		MOV	M[ColunaCanhao],	R1
		MOV	R1,					20d
		MOV	M[LinhaBala],		R1
		MOV	R1,					ATIVO
		MOV	M[TimerAtivo],		R1
		MOV	R1,					4d
		MOV	M[LinhaOvni],		R1
		MOV	R1,					3d
		MOV	M[CabecaOvni],		R1
		MOV	M[RetardoOvni],		R1
		MOV	R1,					35d
		MOV	M[PeOvni],			R1
		MOV	R1,					0d
		MOV	M[Pontos],			R1
		MOV	M[ClockOvni],		R1
		MOV	R1,					1d
		MOV	M[DirecaoOvni],		R1
		RET

;apenas atualiza a variável Vidas com o valor inicial
;é necessário ser uma função separada, pois, após uma derrota, as vidas diminuem e não são restauradas
RestauraVidas:	MOV		R1,				VIDAS_INICIAIS
				MOV		M[Vidas],		R1
				RET

;está separada pois também chama Pontuar e escreve na tela a atualização dos pontos
RestauraPontos:	MOV		R1,				0d
				MOV		M[Pontos],		R1
				MOV		R1,				-74d		;precisamos fazer isso pois a função pontuar aumenta a pontuação também
				MOV		M[Pontos],		R1
				CALL 	Pontuar
				RET

;...

;Tiramos todos os OVNIs da memória
LimparMapa:	PUSH    R1
			PUSH    R2
			PUSH	R3
			PUSH    R4
			PUSH    R5
			
IniciaLimpar:	MOV     R1,				PAREDE
				MOV     R2,				N_LINHAS_OVNIS
				MOV		R3,				VAZIO
				MOV		R4,				M03  ;só precisa limpar daqui, pois não há ovnis acima

CycleLimpar:	INC		R4
                CMP		M[R4],			R1 
				JMP.Z	LimparProx 
				CMP		M[R4],			R3
				JMP.Z	CycleLimpar
				MOV		M[R4],			R3
				JMP		CycleLimpar

LimparProx:	INC		R2
			CMP		R2,					22d
			JMP.Z	FimLimpar
			INC		R4
			INC		R4
			JMP		CycleLimpar

FimLimpar:	POP     R5
			POP     R4
			POP     R3
			POP     R2
			POP     R1
			RET
 

;...

;Resetamos os OVNIs em suas posições originais na memória
;Não reseta CabecaOvni, PeOvni ou LinhaOvni
ResetaOvnis:PUSH	R1
			PUSH	R2
			PUSH	R3
			PUSH	R4
			PUSH	R5

			MOV		R2,			M04
			MOV		R1,			0d ;contador
			
InicioResetaOvnis:	MOV	R3,		Ovnis

CycleOvnis:	INC		R3
			INC		R2
			MOV		R4,			FIM_TEXTO	
			CMP		M[R2],		R4
			JMP.Z	ProximaLinhaOvnis
			MOV		R4,			M[R3]
			MOV		M[R2],		R4
			JMP		CycleOvnis

ProximaLinhaOvnis:	INC	R1		;
					INC	R2
					CMP	R1,		N_LINHAS_OVNIS
					JMP.NZ		InicioResetaOvnis

FimResetaOvnis:		POP	R5
					POP	R4
					POP	R3
					POP	R2
					POP	R1
					RET




;------------------------------------------------------------------------------;
; Função Main                                                                  ;
;------------------------------------------------------------------------------;
Main:           ENI

				;configura cursor
                MOV     R1,                 INITIAL_SP
                MOV     SP,                 R1		 		; We need to initialize the stack
                MOV     R1,                 CURSOR_INIT		; We need to initialize the cursor 
                MOV     M[ CURSOR ],        R1				; with value CURSOR_INIT

				;chama funções
				CALL	ConfigureTimer
                CALL    Printar

Cycle:          BR      Cycle	
Halt:           BR      Halt
















;
