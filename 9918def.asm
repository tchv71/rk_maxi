; TMS9918 definitions

T_0_MODE_GRAPHICS_I	EQU	0
T_1_MODE_GRAPHICS_II	EQU	1
T_2_MODE_TEXT		EQU	2
T_3_MODE_MULTICOLOR	EQU	3


T_TRANSPARENT		EQU	0
T_BLACK			EQU	1
T_MED_GREEN		EQU	2
T_LT_GREEN		EQU	3
T_DK_BLUE		EQU	4
T_LT_BLUE		EQU	5
T_DK_RED		EQU	6
T_CYAN			EQU	7
T_MED_RED		EQU	8
T_LT_RED		EQU	9
T_DK_YELLOW		EQU	10
T_LT_YELLOW		EQU	11
T_DK_GREEN		EQU	12
T_MAGENTA		EQU	13
T_GREY			EQU	14
T_WHITE			EQU	15


T_REG_0				EQU	0
T_REG_1				EQU	1
T_REG_2				EQU	2
T_REG_3				EQU	3
T_REG_4				EQU	4
T_REG_5				EQU	5
T_REG_6				EQU	6
T_REG_7				EQU	7
T_NUM_REGISTERS			EQU	8
T_REG_2_NAME_TABLE		EQU	T_REG_2
T_REG_3_COLOR_TABLE		EQU	T_REG_3
T_REG_4_PATTERN_TABLE		EQU	T_REG_4
T_REG_5_SPRITE_ATTR_TABLE	EQU	T_REG_5
T_REG_6_SPRITE_PATT_TABLE	EQU	T_REG_6
T_REG_7_FG_BG_COLOR		EQU	T_REG_7

; The accessors take all 64 registers. A locked device decodes only the eight above,
; so everything below needs the F18A personality unlocked first.
P9918_REG_10_NAME_TABLE2	EQU	10	; tile layer 2 name table base
P9918_REG_11_COLOR_TABLE2	EQU	11	; tile layer 2 colour table base
P9918_REG_15_STATUS_SELECT	EQU	15	; which status register S1 reads back, and the counter controls
P9918_REG_19_HORZ_INT_LINE	EQU	19	; scanline the horizontal interrupt fires on
P9918_REG_24_PALETTE_SELECT	EQU	24	; sub-palette for sprites and each tile layer
P9918_REG_25_T2_HSCROLL		EQU	25	; tile layer 2 horizontal scroll
P9918_REG_26_T2_VSCROLL		EQU	26	; tile layer 2 vertical scroll
P9918_REG_27_T1_HSCROLL		EQU	27	; tile layer 1 horizontal scroll
P9918_REG_28_T1_VSCROLL		EQU	28	; tile layer 1 vertical scroll
P9918_REG_29_PAGE_SIZE 		EQU	29	; scroll page sizes, and the ECM pattern plane stride
P9918_REG_30_MAX_SCAN_SPRITES	EQU	30	; sprites drawn per scanline before the limit bites
P9918_REG_31_BML_CONTROL	EQU	31	; bitmap layer enable, priority, transparency, fat pixels
P9918_REG_32_BML_BASE		EQU	32	; bitmap layer base address, in 64-byte units
P9918_REG_33_BML_X		EQU	33	; bitmap layer left edge
P9918_REG_34_BML_TOP_ROW	EQU	34	; bitmap layer top row/
P9918_REG_35_BML_WIDTH		EQU	35	; bitmap layer width in pixels
P9918_REG_36_BML_HEIGHT		EQU	36	; bitmap layer height in rows
P9918_REG_37_PALETTE_CONTROL	EQU	47	; palette data port mode, auto-increment and index
P9918_REG_48_VRAM_INC		EQU	48	; signed VRAM address increment per access
P9918_REG_49_ENHANCED1		EQU	49	; tile layer 2, 30-row mode, ECM levels, real Y
P9918_REG_50_ENHANCED2		EQU	50	; GPU triggers, per-position attributes, layer priority
P9918_REG_51_MAX_SPRITES	EQU	51	; sprites processed per frame before the scan stops
P9918_REG_54_GPU_PC_MSB		EQU	54	; GPU program counter, high byte
P9918_REG_55_GPU_PC_LSB		EQU	55	; GPU program counter, low byte - writing it also starts the GPU
P9918_REG_56_GPU_CONTROL	EQU	56	; GPU load and trigger
P9918_REG_57_UNLOCK		EQU	57	; 0x1c twice unlocks the F18A personality; any other value locks
P9918_REG_58_CONFIG_INDEX	EQU	58	; PICO9918 only: which configuration byte R59 addresses
P9918_REG_59_CONFIG_VALUE	EQU	59	; PICO9918 only: the configuration byte R58 selected
P9918_REG_60_SCROLL_Y		EQU	60	; tchv: 
P9918_REG_63_FLASH_CONTROL	EQU	63	; PICO9918 only: flash operation control

P9918_SR_0_STATUS		EQU	0	; the TMS9918A status: interrupt, 5th sprite, collision, sprite number 
P9918_SR_1_IDENT		EQU	1	; chip identity, blanking, and the scanline interrupt flag 
P9918_SR_2_GPU			EQU	2	; GPU running and its status byte 
P9918_SR_3_RASTER_LINE		EQU	3	; the line currently being drawn 
P9918_SR_4_NANOS_LSB		EQU	4	; nanosecond counter, low byte. Always 0 here: no 10ns source 
P9918_SR_5_NANOS_MSB		EQU	5	; nanosecond counter, high bits. Always 0 here 
P9918_SR_6_MICROS_LSB		EQU	6	; microsecond counter, low byte 
P9918_SR_7_MICROS_MSB		EQU	7	; microsecond counter, high bits 
P9918_SR_8_MILLIS_LSB		EQU	8	; millisecond counter, low byte 
P9918_SR_9_MILLIS_MSB		EQU	9	; millisecond counter, high bits 
P9918_SR_10_SECONDS_LSB		EQU	10	; second counter, low byte 
P9918_SR_11_SECONDS_MSB		EQU	11	; second counter, high byte 
P9918_SR_12_CONFIG_VALUE	EQU	12	; PICO9918 only: the configuration byte R58 selected 
P9918_SR_13_TEMPERATURE		EQU	13	; PICO9918 only: core temperature, as degrees C times four 
P9918_SR_14_VERSION		EQU	14	; the F18A feature level, as major and minor nibbles 
P9918_SR_15_REG_VALUE		EQU	15	; the register value latched when the VRAM address was set 


T_R0_MODE_GR_I		EQU	00	; Graphics I - no bit of its own in R0
T_R0_MODE_GR_II		EQU	02	; Graphics II - the only mode R0 selects
T_R0_MODE_MULTICOLOR	EQU	00	; Multicolor - selected in R1
T_R0_MODE_TEXT		EQU	00	; 40-column text - selected in R1
T_R0_MODE_TEXT80	EQU	04	; 80-column text, with R1's text mode. The F18A's M4
T_R0_MODE_TEXT8_16_80	EQU	80h	; tchv - Added for 8 pix wide 80x30 text color mode (each symbol with it's own color)
T_R0_EXT_VDP_ENABLE	EQU	01	; take video from the external VDP input
T_R0_EXT_VDP_DISABLE	EQU	00	; ignore the external VDP input
T_R0_DOUBLE_ROWS	EQU	08	; PICO9918 only: twice the rows, drawn interlaced. Sprites stay low-res
T_R0_INT_SCANLINE	EQU	10h	; assert /INT when the raster reaches the line in R19. The F18A's IE1 */


T_R1_RAM_16K		EQU	80h	; 16KB of VRAM
T_R1_RAM_4K		EQU	00	; 4KB of VRAM
T_R1_DISP_BLANK		EQU	00	; blank the display; the border still draws
T_R1_DISP_ACTIVE	EQU	40h	; render the active display
T_R1_INT_ENABLE		EQU	20h	; assert /INT at end of frame
T_R1_INT_DISABLE	EQU	00	; leave /INT alone
T_R1_MODE_GRAPHICS_I	EQU	00	; Graphics I - no bit of its own in R1
T_R1_MODE_GRAPHICS_II	EQU	00	; Graphics II - selected in R0
T_R1_MODE_MULTICOLOR	EQU	08	; Multicolor
T_R1_MODE_TEXT		EQU	10h	; 40-column text
T_R1_SPR_8		EQU	00	; 8x8 sprite patterns
T_R1_SPR_16		EQU	02	; 16x16 sprite patterns
T_R1_SPR_MAG1		EQU	00	; sprites drawn at their pattern size
T_R1_SPR_MAG2		EQU	01	; sprites drawn at twice their pattern size
T_R1_INTERLEAVE_COLOR	EQU	04	; tchv - Increment address by one (TEXT8_80 mode)

; register 24 bits: the sub-palette each layer takes 
P9918_R24_SPRITE_PS	EQU	30h	; sprite palette select 
P9918_R24_TILE_PS	EQU	0fh	; tile palette select, layer 2 high and layer 1 low 







P9918_R24_TILE2_PS	EQU	0ch	; tile layer 2 palette select 
P9918_R24_TILE1_PS	EQU	3	; tile layer 1 palette select 

; register 29 fields: scroll page sizes, and the stride between ECM pattern planes 
P9918_R29_SPRITE_STRIDE	EQU	0c0h	; sprite pattern plane stride, 0x800 >> n 
P9918_R29_20_PAGE2_HORZ	EQU	20h	; tile layer 2 scrolls across two pages 
P9918_R29_10_PAGE2_VERT	EQU	10h	; tile layer 2 scrolls down two pages 
P9918_R29_TILE_STRIDE	EQU	0ch	; tile pattern plane stride, 0x800 >> n 
P9918_R29_2_PAGE1_HORZ	EQU	2	; tile layer 1 scrolls across two pages 
P9918_R29_1_PAGE1_VERT	EQU	1	; tile layer 1 scrolls down two pages 

; register 31 bits: the bitmap layer 
PICO9918_R31_80_BML_ENABLE	EQU	80h	; draw the bitmap layer 
PICO9918_R31_40_BML_PRIORITY	EQU	40h	; bitmap layer above the tile layers 
PICO9918_R31_20_BML_TRANSP	EQU	20h	; pixel value 0 is transparent 
PICO9918_R31_10_BML_FAT		EQU	10h	; two bits a pixel, drawn double width 
PICO9918_R31_F_BML_PS		EQU	0fh	; bitmap layer palette select 

; register 47 bits: the palette data port 
P9918_R47_DATA_PORT		EQU	80h	; route data port writes to palette RAM 
P9918_R47_AUTO_INC		EQU	40h	; step the palette index after each entry 
P9918_R47_INDEX			EQU	3fh	; first palette index to write 

; register 49 bits: tile layer 2, row count, and the enhanced colour modes 
P9918_R49_80_TILE2_ENABLE	EQU	80h	; draw tile layer 2 
P9918_R49_40_ROW30		EQU	40h	; 30 rows of tiles rather than 24 
P9918_R49_30_ECM_TILE		EQU	30h	; tile ECM level field 
P9918_R49_10_ECM_TILE_1		EQU	10h	; tiles take one bitplane, two colours 
P9918_R49_20_ECM_TILE_2		EQU	20h	; tiles take two bitplanes, four colours 
P9918_R49_30_ECM_TILE_3		EQU	30h	; tiles take three bitplanes, eight colours 
P9918_R49_8_Y_REAL		EQU	8	; sprite Y is the real row, not row minus one 
P9918_R49_3_ECM_SPRITE		EQU	3	; sprite ECM level field 
P9918_R49_1_ECM_SPRITE_1	EQU	1	; sprites take one bitplane, two colours 
P9918_R49_2_ECM_SPRITE_2	EQU	2	; sprites take two bitplanes, four colours 
P9918_R49_3_ECM_SPRITE_3	EQU	3	; sprites take three bitplanes, eight colours 

; register 50 bits: GPU triggers and the remaining layer controls 
P9918_R50_RESET			EQU	80h	; reset the VDP 
P9918_R50_GPU_HSYNC		EQU	40h	; trigger the GPU every scanline 
P9918_R50_GPU_VSYNC		EQU	20h	; trigger the GPU every frame 
P9918_R50_TILE1_OFF		EQU	10h	; stop drawing tile layer 1 
P9918_R50_REPORT_MAX		EQU	08	; S0's sprite number reports the highest seen 
P9918_R50_VSCANLINES		EQU	04	; F18A only: dim every second raster line 
P9918_R50_POS_ATTR		EQU	02	; tile attributes come per position, not per tile 
P9918_R50_T2_PRIORITY		EQU	01	; tile layer 2 above tile layer 1 

; register 56 bit: the GPU trigger 
P9918_R56_GPU_RUN		EQU	1	; 1 starts the GPU, 0 loads the PC without starting 

; the value register 57 takes, twice in a row, to unlock 
P9918_R57_UNLOCK		EQU	1ch	; low two bits ignored; any other value locks again 

; register 15 bits: the counter controls, and which status register S1 reads 
P9918_R15_40_COUNTER_RESET 	EQU	40h	; zero the elapsed-time counter, if it is running 
P9918_R15_20_COUNTER_SNAP	EQU	20h	; latch the counters for reading 
P9918_R15_10_COUNTER_EN		EQU	10h	; let the counters run 
P9918_R15_F_STATUS_NUM		EQU	0fh	; which status register S1 reads back 



T_DEF_VRAM_NAME_ADDRESS		EQU	3800h
T_DEF_VRAM_COLOR_ADDRESS	EQU	0000
T_DEF_VRAM_PATT_ADDRESS		EQU	2000h
T_DEF_VRAM_SPR_ATTR_ADDRESS	EQU	3B00h
T_DEF_VRAM_SPR_PATT_ADDRESS	EQU	1800h

;T_T80_VRAM_COLOR_ADDRESS	EQU	0A00h
T_T80_VRAM_NAME_ADDRESS		EQU	0000h
IFDEF MSX
T_T80_VRAM_SPR_ATTR_ADDRESS	EQU	3B00h
T_T80_VRAM_SPR_PATT_ADDRESS	EQU	1800h
IFDEF W40
T_T80_VRAM_PATT_ADDRESS		EQU	800h
ELSE
T_T80_VRAM_PATT_ADDRESS		EQU	1000h
ENDIF
T_T80_VRAM_COLOR_ADDRESS	EQU	1800h
ELSE
T_T80_VRAM_SPR_ATTR_ADDRESS	EQU	0C00h
T_T80_VRAM_SPR_PATT_ADDRESS	EQU	1000h
T_T80_VRAM_PATT_ADDRESS		EQU	2000h
T_T80_VRAM_COLOR_ADDRESS	EQU	3000h
ENDIF
T_T80_VRAM_ATTR_ADDRESS		EQU	T_T80_VRAM_COLOR_ADDRESS

