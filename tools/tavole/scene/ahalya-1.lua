-- 640 590
local A=ars; local pi,cos,sin=math.pi,math.cos,math.sin; A.cx,A.cy=320,364
local function G(X,Y,z) local u,v=(X-A.cx)/0.866,(Y-A.cy+(z or 0))*2; return (u+v)/2,(v-u)/2 end
A.stelle(26,640,170); A.sole(356,196,32)
A.isola(204,204,{fondo=110,seme=12})
-- the river far off, where the true husband bathes
local x,y=G(292,250); A.monte(x,y,0,34,56,{seme=3,n=8,d=-520}); x,y=G(410,250); A.monte(x,y,0,40,66,{seme=7,n=8,d=-520})
A.item(-9e5,A.pezzo(A.liscia({{296,256},{340,248},{392,254},{414,276},{396,298},{350,304},{300,300},{278,278},{296,256}},6),'c2','c4',1.1))
x,y=G(348,278); A.persona{x=x,y=y,s=0.95,dir=225,veste='p',t=1.2,capo='crocchia',tp=1.8,dx={9,1,38},sx={9,-1,38},d=-400}
for k=0,2 do A.item(-399+k,string.format('\\path[draw=c5,line width=1,line cap=round,opacity=%.2f] (%.1f,278) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,278);',0.95-0.25*k,336-k*6,338-k*5,286+k*3,358+k*5,286+k*3,360+k*6)) end
A.prato(190,190,44,{seme=6,no={{-60,40,90},{60,20,70},{100,-40,70}}})
-- the hut, with its mistress on the threshold
x,y=G(160,336); A.capanna(x,y,0,3.3,{porta=28,luce=true})
local s=2.8; x,y=G(262,434); A.persona{x=x,y=y,s=s,dir=-45,veste='e',t=0.5,capo='lunghi',tp=1.8,fascia='c',dx={8,3,45},sx={9,-5,28},d=300}
-- the false ascetic, and behind him what she sees
local function ombra(o) local f=A.item; A.item=function(d,q) f(d,(q:gsub('fill=%w+','fill=c1'):gsub('draw=([pec]%d)','draw=c1'):gsub('draw=linea,line width=[%d.]+','draw=c5,line width=1.3'))) end A.persona(o); A.item=f end
x,y=G(478,424); local S=4.3; ombra{x=x,y=y,s=S,dir=135,veste='c',capo='corona',d=250}
local X,Y=A.P(x,y,0); for i,q in ipairs{{-44,-28},{-50,-58},{-38,-88},{-34,-118},{-37,-146},{-30,-172},{44,-30},{50,-60},{40,-90},{34,-120},{38,-148},{28,-172},{0,-168},{-16,-184},{16,-184},{0,-206},{-12,-222},{13,-222}} do local a,b=X+q[1],Y+q[2]; local w=i>12 and 5.5 or 6.5
  A.item(251,string.format('\\path[fill=c2,draw=c5,line width=1] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. cycle;\\path[fill=chiaro] (%.1f,%.1f) circle (1.8);',a-w,b,a-w*0.4,b-w*0.75,a+w*0.4,b-w*0.75,a+w,b,a+w*0.4,b+w*0.75,a-w*0.4,b+w*0.75,a,b)) end
x,y=G(478,430); A.persona{x=x,y=y,s=2.75,dir=135,veste='p',t=1.2,capo='crocchia',barba='e',tp=1.8,dx={12,5,40},sx={12,-5,34},d=320}
A.flush(); A.fine()
