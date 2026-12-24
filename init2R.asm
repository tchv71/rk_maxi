	.phase	ORGB
	.8080
@SYSREG	MACRO	VAL
	IN	-1
	MVI	A,VAL
	OUT	-1
	ENDM

PROG_PAGE	EQU	0FE00h
;ALT_ROM		EQU	1
	jmp	ON_DC
	JMP	LOOP_2	; DE - map, A - start port
IFDEF VDP
	DB	'9918'
ELSE
	DB	'VG75'
ENDIF
ON_DC:
IFDEF	VDP
	LXI	B,8000h
	DCX	B
	XTHL
	XTHL
	MOV	A,B
	ORA	C
	JNZ	$-5
ENDIF

	@SYSREG	20H	; Включить режим начального программирования

	MVI	A,4	; Включить ПЗУ E000H-E0FFH
	OUT	0E0h

	MVI	A,13+10h; Номер линии выбора теневого озу
	OUT	0FEH	; Страницу FE00H—FEFFH перевести в режим озу

	@SYSREG	80H	; Записать в системный регистр-начальные

	MVI C,ENDPRO-BEGPRO	; Скопировать в предпоследнюю
	LXI H,PROG_PAGE		; страницу, работающую как озу,
	LXI D,BEGPRO		; программу для полного программирования
	LDAX D			; всех внутренних устройств пэвм
	MOV M,A
	INX H
	INX D
	DCR C
	JNZ $-5 ;

	LXI SP,PROG_PAGE+0100H	; Установить указатель стека в открытой

IFDEF VDP
	@SYSREG	0C0h

	;LXI	H,PROG_PAGE+1	; странице, записать в hl адрес операнда
	;XRA	A
	;MOV	M,A
	;MOV	B,A
	;MVI	A,15
	;CALL	PROG_PAGE
	MVI	A,14
	OUT	VDP
	OUT	VDP+1
ENDIF

	@SYSREG	0A0H

	LXI H,PROG_PAGE+1
				; команды out для обеспечения инкремента
				; начинаем с out 00
	LXI	D,MAP
	CALL	LOOP

	MVI	A,4
	OUT	-2
	OUT	-1

	@SYSREG	80H

	; Загрузка конфигурации Апогея или CP/M
	; Ctrl - Апогей
	; Shift - CP/M
	LXI	SP,0D800H
	MVI	A,90h
	STA	0C403h
	MVI	A,8Ah
	STA	0C203H
	LDA	0C202H
	ANI	060H
IFDEF	ALT_ROM
	JZ	ROM2
ENDIF
	MOV	C,A
	ANI	040H
	LXI	D,APOGEE
	JZ	LOAD
	MOV	A,C
	ANI	20H
	LXI	D,CPM
	JNZ	INTR_INIT

LOAD:
	MVI	A,3
	PUSH	D
	CALL	0F003H
	POP	D
	JNZ	INTR_INIT ; Инициализировать прерывание
	CALL	EXEC_A
	; Управление будет тут если вызов не удался
	JMP	INTR_INIT ; 

IFDEF	ALT_ROM
ROM2:	@SYSREG	0A0H

	MVI	A,13+10h
	OUT	0FEh

	JMP	PROG_PAGE + ROM2P - BEGPRO
ENDIF

EXEC_A:
	PUSH	H
	MVI	A,0
	XCHG
	LXI	D,EMPTY
	RET

BEGPRO:
	OUT 0
	INR M
	DCR B
	RZ
	JMP PROG_PAGE

IFDEF	ALT_ROM
ROM2P:	LXI	H,PROG_PAGE+1
	MVI	M,0E0h
	MVI	A,24h
	MVI	B,30
	CALL	PROG_PAGE
	OUT	0FEh
	OUT	0FFh

	@SYSPROG 080H
	JMP	0F800h
ENDIF

ENDPRO:

LOOP:
	LDAX	D
	ORA	A
	RZ
	MOV	B,A
	INX	D
	LDAX	D
	INX	D
	CALL	PROG_PAGE
	JMP	LOOP

LOOP_2:
	MOV	C,A
	MVI	B,0
LOOP_20:
	LDAX	D
	ORA	A
	RZ
	MOV	L,A
	INX	D
	LDAX	D
	INX	D
LOOP_21:
	.z80
	OUT	(C), A
	.8080
	INX	B
	DCR	L
	JNZ	LOOP_21
	JMP	LOOP_20

; Коды дешифратора:
; 0	- 0C200h - ВВ55 - 1
; 1	- 0C400h - ВВ55 - 2
; 2	- 0C000h - ВГ75
; 3	-	 - Memory R/O
; 4	- 0E000h - ROM
; 5	-	 - Free
; 6	- 0CC00h - ВИ53 - 1
; 7	- 0C600h - ВТ57
; 8	- 0C800h - ВИ53 - 2
; 9	- 0C100h - SD_CNTR - SD-card controller
;10	- 0D800h - SYMBOL GENERATOR RAM
;11	- 0CE00h - ТМ9 (Palmira Control Byte)
;12	- 0C300h - PI_SD
;13	-	 - Memory (RAM)
;14	- 0C500h - VDP TMS9918A
;14	- 0CA00h
;15	- 0F700h - RK60K Ports
MAP:
	DB	40h,0dh,40h,1dh,40h,0dh
	DB	1,2  ; 0C000h - ВГ75
	DB	1,9  ; 0C100h - SD_CNTR - SD-card controller
IFDEF KBD_EMU
	DB	1,9;0	; 0C200h - ВВ55 - 1
ELSE
	DB	1,0	; 0C200h - ВВ55 - 1
ENDIF
	DB	1,12	; 0C300h - PI_SD
	DB	1,1	; 0C400h - ВВ55 - 2
	DB	1,14	; 0C500h - VDP TMS9918A
	DB	2,7	; 0C600h - ВТ57
	DB	2,8	; 0C800h - ВИ53 - 2
	DB	2,14	; 0CA00h - VDP TMS9918A
	DB	2,6	; 0CC00h - ВИ53 - 1
	DB	2,11	; 0CE00h - ТМ9  (Palmira Control Byte)
	DB	8,1dh
	DB	8,44h	; 8,10 ; D800-DFFF - SYMBOL GENERATOR RAM
	DB	30,4,0

APOGEE:
	DB	"APOGEE.RKL"
EMPTY:	DB	0
CPM:	DB	"CPM/CPM.RKL",0

INTR_INIT:
IF 1
	LXI	H,E0F8
	LXI	D,38h
	MVI	C,07
E0CD:	MOV	A,M
	STAX	D
	INX	H
	INX	D
	DCR	C
	JNZ	E0CD
ENDIF
	.Z80
	im	1
	.8080
	DI
	JMP	ORGB+1800h
IF 1
E0F8:
	PUSH	PSW
	LDA	VG_75+1
	POP	PSW
IFDEF INT_ENABLE
	EI
ENDIF
	RET
ENDIF
