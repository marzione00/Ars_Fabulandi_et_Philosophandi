-- 640 676
local A=ars; A.cx,A.cy=320,505; local pi,cos,sin=math.pi,math.cos,math.sin; local f=string.format
local function G(X,Y,z) local a,b=(X-A.cx)/0.8660254,(Y-A.cy+(z or 0))*2; return (a+b)/2,(b-a)/2 end
-- Mada: the head fills the sky, the eyes are the sun and the moon
A.raw('\\path[fill=e1,draw=accento,line width=1.4,line join=round] (92,520) .. controls (20,440) and (4,310) .. (34,214) .. controls (30,150) and (10,110) .. (30,40) .. controls (64,92) and (92,96) .. (130,70) .. controls (190,20) and (260,14) .. (320,34) .. controls (380,14) and (450,20) .. (510,70) .. controls (548,96) and (576,92) .. (610,40) .. controls (630,110) and (610,150) .. (606,214) .. controls (636,310) and (620,440) .. (548,520) -- cycle;')
A.raw('\\path[fill=e2] (62,206) .. controls (90,120) and (180,70) .. (306,84) .. controls (316,120) and (300,150) .. (262,160) .. controls (180,160) and (110,190) .. (62,300) .. controls (54,260) and (52,230) .. (62,206) -- cycle (578,206) .. controls (550,120) and (460,70) .. (334,84) .. controls (324,120) and (340,150) .. (378,160) .. controls (460,160) and (530,190) .. (578,300) .. controls (586,260) and (588,230) .. (578,206) -- cycle;')
-- throat: openings one inside the other
A.raw('\\path[fill=p1,draw=e3,line width=5,line join=round] (100,500) .. controls (64,330) and (120,214) .. (232,196) .. controls (280,190) and (300,204) .. (320,206) .. controls (340,204) and (360,190) .. (408,196) .. controls (520,214) and (576,330) .. (540,500) -- cycle;')
for k=1,4 do A.raw(f('\\path[draw=%s,line width=1.2,opacity=%.2f] (%d,480) .. controls (%d,%d) and (%d,%d) .. (320,%d) .. controls (%d,%d) and (%d,%d) .. (%d,480);',k>2 and 'e2' or 'e3',0.9-0.15*k,100+34*k,100+30*k,330+14*k,180+24*k,226+22*k,224+24*k,460-24*k,226+22*k,540-30*k,330+14*k,540-34*k)) end
-- eyes, brows, nostrils
A.raw('\\path[fill=p1] (179,126) ellipse (62 and 42) (461,126) ellipse (62 and 42);')
A.sole(179,126,27); A.luna(461,126,31)
A.raw('\\path[fill=e3,draw=accento,line width=1] (108,116) .. controls (136,56) and (214,56) .. (254,112) .. controls (210,80) and (150,80) .. (108,116) -- cycle (532,116) .. controls (504,56) and (426,56) .. (386,112) .. controls (430,80) and (490,80) .. (532,116) -- cycle;\\path[fill=p1] (296,164) ellipse (9 and 6) (344,164) ellipse (9 and 6);')
-- a tooth: base at X,Y, width w, length h (negative: upwards), q the lean of its point
local function dente(X,Y,w,h,q,d) local m=w/2; local s=f('\\path[fill=p5,draw=linea,line width=0.9,line join=round] (%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f) -- cycle;\\path[fill=p4] (%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f) -- cycle;',X-m,Y,X+m,Y,X+(q or 0)+1.5,Y+h,X+(q or 0)-1.5,Y+h,X-m,Y,X-m*0.1,Y,X+(q or 0),Y+h); if d then A.item(d,s) else A.raw(s) end end
for _,d in ipairs{{118,278,22,40,4},{142,246,22,44,4},{206,206,20,46,2},{232,200,20,40,1},{258,197,20,46,0},{284,199,20,38,0},{308,203,18,44,0},{332,203,18,44,0},{356,199,20,38,0},{382,197,20,46,0},{408,200,20,40,-1},{434,206,20,46,-2},{498,246,22,44,-4},{522,278,22,40,-4}} do dente(d[1],d[2],d[3],d[4],d[5]) end
local function zanna(X,Y,k,h,d) local s=f('\\path[fill=p5,draw=accento,line width=1.1,line join=round] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) -- cycle;\\path[fill=p4] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) -- cycle;',X+k*19,Y,X+k*23,Y+h*0.42,X+k*8,Y+h*0.76,X-k*14,Y+h,X-k*12,Y+h*0.70,X-k*18,Y+h*0.30,X-k*18,Y-(h>0 and 14 or -6), X+k*4,Y,X+k*8,Y+h*0.4,X,Y+h*0.74,X-k*14,Y+h,X+k*8,Y+h*0.76,X+k*23,Y+h*0.42,X+k*19,Y); if d then A.item(d,s) else A.raw(s) end end
zanna(174,228,-1,146); zanna(466,228,1,146)
-- the island, and the lower jaw resting on it
A.isola(202,202,{fondo=64,seme=3,ruvido=0.03})
A.prato(180,180,34,{no={{-90,-90,90},{40,40,120}}})
local gum={} for i=0,14 do local a=(135+i*(180/14))*pi/180; gum[#gum+1]={168*cos(a),168*sin(a),4} end A.nastro(gum,11,'e',{t=0,d=-500})
for i=0,12 do local a=(140+i*(170/12))*pi/180; local X,Y=A.P(168*cos(a),168*sin(a),12); if i==2 or i==10 then zanna(X,Y+4,i==2 and -1 or 1,-112,-470) else dente(X,Y+4,22,-(34+6*(i%3)),(6-i)*0.8,-480+i*0.1) end end
-- the tongue, swift as lightning, goes round the mouth
A.item(-600,'\\path[fill=e3,draw=accento,line width=1.3,line join=round] (262,394) .. controls (270,352) and (246,332) .. (262,296) .. controls (282,256) and (352,262) .. (376,290) .. controls (392,308) and (404,296) .. (432,256) .. controls (428,318) and (392,352) .. (360,330) .. controls (330,308) and (316,322) .. (330,350) .. controls (344,376) and (366,384) .. (366,394) -- cycle;\\path[fill=e4] (290,394) .. controls (296,352) and (270,334) .. (284,306) .. controls (300,278) and (346,280) .. (368,302) .. controls (388,318) and (406,302) .. (428,266) .. controls (420,312) and (390,336) .. (364,318) .. controls (328,292) and (300,312) .. (312,346) .. controls (322,374) and (332,384) .. (332,394) -- cycle;')
-- the fire goes up into the mouth
local fx,fy=G(262,566)
for k=-2,2 do A.item(20,f('\\path[draw=%s,line width=%.1f,line cap=round,opacity=0.85] (%d,520) .. controls (%d,470) and (%d,470) .. (%d,430) .. controls (%d,404) and (%d,396) .. (%d,%d);',k%2==0 and 'accento' or 'e5',2.4-0.3*math.abs(k),262+k*2,262+k*22+14,262+k*10-26,258+k*13,262+k*16+16,258+k*22,270+k*24,372+math.abs(k)*8)) end
A.box(fx-25,fy-25,0,50,50,9,'e',{t=-1}); A.fuoco(fx,fy,9,2.6)
-- Cyavana pours butter into it
local px,py=G(146,566); local at=A.persona{x=px,y=py,s=2.7,dir=-45,veste='c',t=0.4,capo='crocchia',posa='ginocchio',fascia='e',dx={17,4,46},sx={13,-5,42}}
local h,m2=at(14,4,33),at(33,1,31); A.nastro({h,m2},1.3,'p',{t=2.2,d=600,curva=false}); A.uovo(m2[1],m2[2],m2[3],6.5,6.5,4.5,'c',{t=1.8,d=601})
do local X,Y=A.P(m2[1],m2[2],m2[3]); A.item(599,f('\\path[draw=c5,line width=2.6,line cap=round] (%.1f,%.1f) -- (%.1f,%.1f);',X+4,Y+3,X+4,Y+24)) end
-- Indra, his arm stopped in the air
local ix,iy=G(452,580); local it=A.persona{x=ix,y=iy,s=2.9,dir=140,veste='e',t=0.7,capo='corona',fascia='c',dx={17,7,63},sx={6,-9,22},d=400}
A.nastro({it(13,7,48),it(17,7,66),it(21,7,84)},function(u) return 5*(0.55+2.4*math.abs(math.abs(u-0.5)-0.3)) end,'c',{t=2.4,line='chiaro',d=410,curva=false}); A.nastro({it(15.5,7,60),it(17.5,7,67)},5.4,'p',{t=1.3,d=411,curva=false})
A.flush(); A.fine()
