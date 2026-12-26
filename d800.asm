	.8080
VDP		EQU	98H
;VDP_TEXT_SCROLL	EQU	1
;MSX		EQU	1

BASE	EQU	0D700H		; service memory cells
SCR_ADR	EQU	BASE		; current screen address
font	EQU	80h


@SYSREG	MACRO	VAL
	IN	-1
	MVI	A,VAL
	OUT	-1
	ENDM

VDP_LINE	EQU	14
VDP		EQU	98h

	.phase 0d800h

	jmp	_d800Init
	jmp	_d800SetMode ; A - mode number
	jmp	T_SetAddrWrite
	jmp	T_SetAddrRead
	jmp	T_Fill

_d800Init:
;	@SYSREG	0C0h
;	mvi	a, VDP_LINE
;	out	VDP
;	out	VDP+1

	@SYSREG	0A0h
	mvi	a, 40h + 4 ; 2*8k

d8adr	set	0d8h

	rept	8
	out	d8adr
d8adr	set	d8adr + 1
	endm
	@SYSREG	80h
	ret
	


_d800SetMode:
	@SYSREG	0A0h
	mvi	a,40h + 4 ;0dh

d8adr	set	font

	rept	16 ; 4096 / 256
	out	d8adr
d8adr	set	d8adr + 1
	endm
	@sysreg 80h

	call	T_InitialiseText80

	@SYSREG	0A0h
	mvi	a, 0dh
d8adr	set	font

	rept	16 ; 4096 / 256
	out	d8adr
d8adr	set	d8adr + 1
	endm
	@sysreg 80h
	ret

	.z80
include TMS_DEF.ASM
include msxInit.asm

	rept	800H
	if	$ ne 0d800h + 800h ; Align to 2k address
		defb	255
	endif
	endm

tmsFont equ font * 256
;  IFDEF MSX
;	include fontMsx.ASM
;  ELSE
;	include F8X16.ASM
;	;include F8X16EN.ASM
;  ENDIF
tmsFontEnd	equ	tmsFont+4096


	.8080
	end

	