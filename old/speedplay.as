;2005/08/30

	SPEED=1000
	TIME=0
	ONEXIT *ENDING
	WIDTH 608,288
	CLS 4
	TITLE "Speedplay.exe Ver1.1"

	POS 0,48
	BUTTON "çƒê∂",*PLAY
	POS 64,48
	BUTTON "í‚é~",*STOP_
	POS 128,48
	BUTTON "|<--",*PLAY_FROM_TOP
	POS 192,48
	BUTTON "äJÇ≠",*OPEN
	POS 0,72
	BUTTON "1->",*FF1
	POS 64,72
	BUTTON "10->",*FF10
	POS 128,72
	BUTTON "60->",*FF60
	POS 192,72
	BUTTON "300->",*FF300
	POS 0,96
	BUTTON "<-1",*FR1
	POS 64,96
	BUTTON "<-10",*FR10
	POS 128,96
	BUTTON "<-60",*FR60
	POS 192,96
	BUTTON "<-300",*FR300
	POS 0,120
	BUTTON "10%Å™",*U100
	POS 64,120
	BUTTON "1%Å™",*U10
	POS 128,120
	BUTTON "0.1%Å™",*U1
	POS 0,144
	BUTTON "10%Å´",*D100
	POS 64,144
	BUTTON "1%Å´",*D10
	POS 128,144
	BUTTON "0.1%Å´",*D1
	POS 0,168
	BUTTON "ÃŸΩ∏ÿ∞›",*FULLSCREEN
	POS 64,168
	BUTTON "352x288",*DISP288
	POS 128,168
	BUTTON "352x240",*DISP240
	POS 192,168
	BUTTON "VerèÓïÒ",*VERINFO
	POS 192,120
	OBJSIZE 64,48
	BUTTON "100%",*S100

	BGSCR 2,dispx,dispy,2,0,0
	TITLE "Play display"
	CLS 4
	MREF FULL,67
	GSEL 0
	MREF WIN,67
*LOOP_
	GSEL 0
	REDRAW 0
	COLOR 0,0,0
	BOXF 0,0,255,48

	SPEED.1=SPEED/10
	SPEED.2=SPEED\10
	POS 5,5
	COLOR 0,255,255
	FONT "",36
	MES ""+SPEED.1+"."+SPEED.2+"%"


	MCI "status speedplay position"
	TIME.0=stat/1000
	TIME.1=stat\1000
	TIME.2=TIME.0/60
	TIME.3=TIME.2*60
	TIME.3=TIME.0-TIME.3
	IF TIME.1=-1 : TIME.1=0
	POS 128,0
	SYSFONT 0
	MES ""+TIME.2+":"+TIME.3+"."+TIME.1+""
	GSEL 2
	POS 0,0
	COLOR 0,0,0
	BOXF 0,0,255,20
	SYSFONT 0
	COLOR 0,255,255
	MES ""+TIME.2+":"+TIME.3+"."+TIME.1+""
	LINE 0,21,TIME.1/2,21
	LINE 0,23,TIME.3*8,23
	COLOR 0,0,0
	LINE TIME.1/2,21,799,21
	LINE TIME.3*8,23,799,23
	MCI "status speedplay input"
	A=refstr
	B=stat
	POS 100,0
	MES refstr+stat
	GSEL 0
	;J:\MPEGAV\AVSEQ14.DAT
	LINE 112,0,112,48
	REDRAW 1
	WAIT 1
	GOTO *LOOP_
*PLAY
	MCI "play speedplay"
	GOTO *LOOP_
*STOP_
	MCI "stop speedplay"
	GOTO *LOOP_
*PLAY_FROM_TOP
	MCI "play speedplay from 0"
	GOTO *LOOP_
*OPEN
	MCI "close speedplay"
	GSEL 2,-1
	DIALOG "DAT;MPG;MP3;WAV;AVI",16,"Video/Audio"
	IF stat=0 : GOTO *LOOP_
	MCI "open \""+refstr+"\" type MpegVideo alias speedplay"
	MCI "window speedplay handle "+WIN.13
	MCI "put speedplay destination at 256 0 352 288"
	MCI "set speedplay time format ms"
	MCI "set speedplay speed "+speed
	GSEL 0
	GOTO *LOOP_
*FF1
	MCI "status speedplay position"
	temp=stat+1000
	MCI "play speedplay from "+temp
	GOTO *LOOP_
*FF10
	MCI "status speedplay position"
	temp=stat+10000
	MCI "play speedplay from "+temp
	GOTO *LOOP_
*FF60
	MCI "status speedplay position"
	temp=stat+60000
	MCI "play speedplay from "+temp
	GOTO *LOOP_
*FF300
	MCI "status speedplay position"
	temp=stat+300000
	MCI "play speedplay from "+temp
	GOTO *LOOP_
*FR1
	MCI "status speedplay position"
	temp=stat-1000
	MCI "play speedplay from "+temp
	GOTO *LOOP_
*FR10
	MCI "status speedplay position"
	temp=stat-10000
	MCI "play speedplay from "+temp
	GOTO *LOOP_
*FR60
	MCI "status speedplay position"
	temp=stat-60000
	MCI "play speedplay from "+temp
	GOTO *LOOP_
*FR300
	MCI "status speedplay position"
	temp=stat-300000
	MCI "play speedplay from "+temp
	GOTO *LOOP_
*U100
	SPEED=SPEED+100
	GOTO *PROSESS
*U10
	SPEED=SPEED+10
	GOTO *PROSESS
*U1
	SPEED=SPEED+1
	GOTO *PROSESS
*D100
	SPEED=SPEED-100
	GOTO *PROSESS
*D10
	SPEED=SPEED-10
	GOTO *PROSESS
*D1
	SPEED=SPEED-1
	GOTO *PROSESS
*S100
	SPEED=1000
	GOTO *PROSESS
*FULLSCREEN
	MCI "window speedplay handle "+FULL.13
	GSEL 2,2
	GSEL 2,1
	FULLWND=dispx*68
	FULLWND=FULLWND/100
	FULLWNDPOS=dispy-FULLWND
	FULLWNDPOS=FULLWNDPOS/2
	MCI "put speedplay destination at 0 "+FULLWNDPOS+" "+dispx+" "+FULLWND+""
	GSEL 0
	MOUSE dispx,dispy
	GOTO *LOOP_
*DISP288
	MCI "window speedplay handle "+WIN.13
	GSEL 2,-1
	MCI "put speedplay destination at 256 0 352 288"
	GSEL 0
	GOTO *LOOP_
*DISP240
	MCI "window speedplay handle "+WIN.13
	GSEL 2,-1
	MCI "put speedplay destination at 256 24 352 240"
	GSEL 0
	GOTO *LOOP_
*PROSESS
	MCI "set speedplay speed "+speed
	GOTO *LOOP_
*VERINFO
	DIALOG "Speedplay.exe Ver1.1\nCopyringht 2001-2004 fuwuyuan",0,"Speedplay.exe Ver1.0"
	GOTO *LOOP_
*ENDING
	MCI "close speedplay"
	END








