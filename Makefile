M80PATH=D:/M80
PORT=COM2:

.SUFFIXES: .ASM .REL .BIN .COM

init1.REL: init1.asm
	$(M80PATH)/M80 '=$< /I/L'

.asm.REL:
	$(M80PATH)/M80 '=$< /I/L'

clean:
	del *.REL
	del *.PRN
	del *.BIN
	del *.NoiCtx

all: init1.rkl init2.BIN init3.rkl RomCopy.BIN apogee.rkl port.rkl memtest.rkl SDDMA.rkl boot.rkl sdbios.rkl write.rkl sprite.rkl rk60k.rkl bootRom.rkl MON580.rkl sdbiosd.rkl bootd.rkl bootds.rkl sdbiosds.rkl init2.rkl init2a.rkl GetKey.rkl KeyTst.rkl tay.rkl msx1.rkl crc32.com 9918test.rkl d800.bin mon580VG.bin m5809918.bin

init1.rkl: init1.BIN

init3.rkl: init3.BIN
	../makerk/Release/makerk.exe 100 $< $@

init2.rkl: init2.BIN
	../makerk/Release/makerk.exe 100 $< $@

init2a.rkl: init2a.BIN
	../makerk/Release/makerk.exe 100 $< $@

GetKey.rkl: GetKey.BIN
	../makerk/Release/makerk.exe 100 $< $@

KeyTst.rkl: KeyTst.BIN
	../makerk/Release/makerk.exe 100 $< $@

boot.BIN: boot.REL
bootd.BIN: bootd.REL
bootds.BIN: bootds.REL

boot.REL: boot.asm
bootd.REL: bootd.asm
bootds.REL: bootds.asm

SDDMA.BIN: SDDMA.REL

sdbios.REL: sdbios.asm DmaIo.asm

sdbiosd.REL: sdbiosd.asm DmaIo.asm

sdbios.BIN: sdbios.REL

sdbiosd.BIN: sdbiosd.REL

sdbiosds.BIN: sdbiosds.REL

write.REL: write.asm

write.BIN: write.rel

tay.REL: tay.asm 

tay.BIN: tay.rel

tay.rkl: tay.BIN
	../makerk/Release/makerk.exe 100 $< $@


port.rkl: port.BIN
	../makerk/Release/makerk.exe 100 $< $@

.BIN.rkl:
	../makerk/Release/makerk.exe 100 $< $@


.REL.BIN:
	$(M80PATH)/L80 /P:100,$<,$@/N/Y/E

.REL.COM:
	$(M80PATH)/L80 /P:100,$<,$@/N/Y/E

apogee2.BIN: apogey.rom apogee.BIN
	copy /B apogee.BIN+apogey.rom apogee2.BIN

apogee.rkl: apogee2.BIN
	../makerk/Release/makerk.exe 100 $< $@

msx12.BIN: msx.rom msx1.BIN
	copy /B msx1.BIN+msx.rom msx12.BIN

msx1.rkl: msx12.BIN
	../makerk/Release/makerk.exe 100 $< $@

rk60k2.BIN: rk60k.rom rk60k.BIN
	copy /B rk60k.BIN+rk60k.rom+8X16eng.FNT rk60k2.BIN

rk60k.rkl: rk60k2.BIN
	../makerk/Release/makerk.exe 100 $< $@

send: apogee.rkl
	MODE $(PORT) baud=115200 parity=N data=8 stop=1
	cmd /C copy /B $< $(PORT)

memtest.rkl: memtest.BIN
	../makerk/Release/makerk.exe 100 $< $@
	../m80noi/x64/Release/m80noi.exe memtest.prn

SDDMA.rkl: SDDMA.BIN
	../makerk/Release/makerk.exe 80 $< $@
	../m80noi/x64/Release/m80noi.exe SDDMA.prn

boot.rkl: boot.BIN
	../makerk/Release/makerk.exe 100 $< $@
	../m80noi/x64/Release/m80noi.exe boot.prn

bootd.rkl: bootd.BIN
	../makerk/Release/makerk.exe 100 $< $@
	../m80noi/x64/Release/m80noi.exe bootd.prn

bootds.rkl: bootds.BIN
	../makerk/Release/makerk.exe 100 $< $@
	../m80noi/x64/Release/m80noi.exe bootds.prn

sdbios.rkl: sdbios.bin
	../makerk/Release/makerk.exe D355 $< $@
	../m80noi/x64/Release/m80noi.exe sdbios.prn

sdbiosd.rkl: sdbiosd.bin
	../makerk/Release/makerk.exe D180 $< $@
	../m80noi/x64/Release/m80noi.exe sdbiosd.prn

sdbiosds.rkl: sdbiosds.bin
	../makerk/Release/makerk.exe D180 $< $@
	../m80noi/x64/Release/m80noi.exe sdbiosds.prn

write.rkl: write.bin
	../makerk/Release/makerk.exe 100 $< $@

9918test.REL: 9918test.asm 9918.asm 9918font.asm

9918test.BIN: 9918test.rel


9918test.rkl: 9918test.bin
	../makerk/Release/makerk.exe 100 $< $@
	../m80noi/x64/Release/m80noi.exe 9918test.prn

sprite.REL: sprite.asm tms.asm utility.asm z180.asm

sprite.BIN: sprite.rel


sprite.rkl: sprite.bin
	../makerk/Release/makerk.exe 100 $< $@


9918txt.REL: 9918txt.asm 9918.asm 9918font.asm

9918txt.BIN: 9918txt.rel

9918txt.rkl: 9918txt.bin
	../makerk/Release/makerk.exe 100 $< $@

#bootRom.BIN: bootRom.REL

#bootRom.REL: bootRom.asm

#bootRom.rkl: bootRom.BIN
#	../makerk/Release/makerk.exe 8600 $< $@

MON580V.REL: MON580.ASM mon580VG.cfg  F8X16.asm fMsx.asm MonRKRom.asm bootRom.asm sdbiosR.asm SendRcv.asm init2R.asm TMS_DEF.asm
	copy /y mon580VG.cfg mon580.cfg
	$(M80PATH)/M80 '$@,MON580V.PRN=$< /I/L'

MON5809.REL: MON580.ASM MON580_9918.cfg F8X16.asm fMsx.asm MonRKRom.asm bootRom.asm sdbiosR.asm SendRcv.asm init2R.asm TMS_DEF.asm
	copy /y MON580_9918.cfg mon580.cfg
	$(M80PATH)/M80 '$@,MON5809.PRN=$< /I/L'

MON580Vr.REL: MON580.ASM mon580VGr.cfg F8X16.asm fMsx.asm MonRKRom.asm bootRom.asm sdbiosR.asm SendRcv.asm init2R.asm TMS_DEF.asm
	copy /y mon580VGr.cfg mon580.cfg
	$(M80PATH)/M80 '$@,MON580Vr.PRN=$< /I/L'

MON5809r.REL: MON580.ASM MON580_9918r.cfg F8X16.asm fMsx.asm MonRKRom.asm bootRom.asm sdbiosR.asm SendRcv.asm init2R.asm TMS_DEF.asm
	copy /y MON580_9918r.cfg mon580.cfg
	$(M80PATH)/M80 '$@,MON5809r.PRN=$< /I/L'

MON580VG.BIN: MON580V.REL
	$(M80PATH)/L80 /P:100,$<,$@/N/Y/E
	../m80noi/x64/Release/m80noi.exe mon580V.prn

M5809918.BIN: MON5809.REL
	$(M80PATH)/L80 /P:100,$<,$@/N/Y/E
	../m80noi/x64/Release/m80noi.exe mon5809.prn

MON580Vr.BIN: MON580Vr.REL
	$(M80PATH)/L80 /P:100,$<,$@/N/Y/E
	../m80noi/x64/Release/m80noi.exe mon580Vr.prn

M58099r.BIN: MON5809r.REL
	$(M80PATH)/L80 /P:100,$<,$@/N/Y/E
	../m80noi/x64/Release/m80noi.exe mon5809r.prn

MON580VG.rkl: MON580VG.BIN
	../makerk/Release/makerk.exe 8000 $< $@
	#ftp.bat

M5809918.rkl: M5809918.BIN
	../makerk/Release/makerk.exe 8000 $< $@
	#ftp.bat

d800.rel: d800.ASM
	$(M80PATH)/M80 '=$< /I/L'


d800.bin: d800.rel
	$(M80PATH)/L80 /P:100,$<,$@/N/Y/E


#VG: mon580VG.cfg
#	copy /y $< mon580.cfg
#	copy /y $< VG
# touch equivalent
#	copy /b mon580.cfg +,,
#	copy /b mon580VG.cfg +,,
#	copy /b MON580_9918.cfg +,,

#VGR: mon580VGr.cfg
#	copy /y $< mon580.cfg
#	copy /y $< VGR
# touch equivalent
#	copy /b mon580.cfg +,,
#	copy /b mon580VG.cfg +,,
#	copy /b mon580VGr.cfg +,,
#	copy /b MON580_9918.cfg +,,
#	copy /b MON580_9918r.cfg +,,

#9918: MON580_9918.cfg
#	copy /y $< mon580.cfg
#	copy /y $< 9918
# touch equivalent
#	copy /b mon580.cfg +,,
#	copy /b mon580VG.cfg +,,
#	copy /b mon580VGr.cfg +,,
#	copy /b MON580_9918.cfg +,,
#	copy /b MON580_9918r.cfg +,,

#9918r: MON580_9918r.cfg
#	copy /y $< mon580.cfg
#	copy /y $< 9918r
# touch equivalent
#	copy /b mon580.cfg +,,
#	copy /b mon580VG.cfg +,,
#	copy /b mon580VGr.cfg +,,
#	copy /b MON580_9918.cfg +,,
#	copy /b MON580_9918r.cfg +,,

mon: mon580VG.bin m5809918.bin d800.bin
	copy /b m5809918.bin + mon580VG.bin + ..\Mon580\8x16rus.fnt + ..\Mon580\zero2k.bin + d800.bin + ..\Mon580\8x16rus.fnt + ..\Mon580\zero2k.bin + d800.bin ..\Mon580\mon580_11.bin
#	call ..\Mon580\make.bat

