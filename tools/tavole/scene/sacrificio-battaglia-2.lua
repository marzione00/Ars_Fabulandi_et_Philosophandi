-- 640 554
local A=ars; local pi,cos,sin,sqrt=math.pi,math.cos,math.sin,math.sqrt; A.cx,A.cy=320,380
A.stelle(36,640,260); A.luna(548,84,30)
A.isola(204,190,{fondo=90,seme=21}); A.prato(194,180,30,{no={{-20,20,120},{140,-70,50}}})
-- the altar, the fire, the smoke that goes up to the gods
A.box(-58,-22,0,92,92,9,'p',{}); A.box(-44,-8,9,64,64,9,'e',{}); A.fuoco(-12,24,18,3.2)
do local X0,Y0=A.P(-12,24,66); local function fumo(sf,amp,w,alt,tinta,op) local l,r={},{} for i=0,30 do local u=i/30; local X=X0+sf*u+amp*sin(5.2*u+0.4)*u^0.7; local Y=Y0-alt*u; local m=w*(0.25+1.2*u)*(1-u^5); l[#l+1]={X-m,Y}; r[#r+1]={X+m,Y} end for i=#r,1,-1 do l[#l+1]=r[i] end A.item(95,A.pezzo(l,tinta,'linea',0.7,op)) end
  fumo(-34,20,9,206,'p4',0.6); fumo(30,-22,8,220,'p4',0.6); fumo(0,26,12,262,'p5',0.75) end
-- the king pours the butter
local at=A.persona{x=-36,y=122,s=2.45,dir=-50,veste='e',t=0.5,capo='corona',dx={15,4,41},sx={14,-4,38},fascia='c',d=260}
do local a,b=at(8,5,39),at(36,0,44); A.nastro({a,b},1.7,'p',{t=2.2,curva=false,d=262}); A.uovo(b[1],b[2],b[3]+1,10,7,5,'p',{dir=-50,t=2.2,d=263}); local X,Y=A.P(b[1],b[2],b[3]); A.item(264,string.format('\\path[fill=e5,draw=accento,line width=0.7] (%.1f,%.1f) ellipse (8 and 4); \\path[draw=e5,line width=3,line cap=round] (%.1f,%.1f) .. controls +(4,8) .. +(3,26);',X+1,Y-5,X+9,Y-2)) end
-- the priests
for _,g in ipairs{{-92,-34,30,'p'},{40,-62,120,'c'},{86,34,190,'p'}} do local bt=A.persona{x=g[1],y=g[2],s=1.75,dir=g[3],veste=g[4],t=g[4]=='p' and 1.3 or 0.2,capo='crocchia',posa='seduto',dx={11,3,36},sx={11,-3,36},barba='p'} end
-- what the books prescribe
A.vaso(60,112,0,1.7,{m='c',pieno='e5'}); A.vaso(88,92,0,1.4,{m='e',pieno='chiaro'}); A.vaso(40,138,0,1.3,{m='e',pieno='c5'}); A.bue{x=-60,y=-130,s=1.6,dir=-45,m='p',t=1.4}
-- the quiet general, without a fire
local ct=A.persona{x=146,y=-66,s=2.0,dir=-10,veste='c',t=0,capo='capelli',dx={9,7,30},fascia='e'}
A.nastro({ct(11,8,0),ct(9,7,30),ct(7.5,6.5,66)},1.7,'e',{t=0.6,curva=false,d=400}); A.foglia(ct(7.5,6.5,64),ct(7,6.3,80),7,'c5',{line='chiaro',d=401})
A.flush(); A.fine()
