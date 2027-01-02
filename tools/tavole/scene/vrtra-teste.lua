-- 640 600
local A=ars; A.cx,A.cy=320,350
A.disco(320,236,214,{op=0.30}); A.stelle(46,640,330); A.luna(540,86,38)
A.isola(196,196,{fondo=120,seme=2})
A.albero(-112,-112,0,3.1,{storto=6})
A.prato(186,186,60,{no={{-40,-40,74},{96,10,46},{10,112,40}}})
-- Viśvarūpa: one seated body, three heads
local x,y,s=-44,-44,3.1
for _,a0 in ipairs{-22,112} do local a=a0*math.pi/180; local hx,hy=x+math.cos(a)*11*s,y+math.sin(a)*11*s
  A.nastro({{x,y,21*s},{hx*0.66+x*0.34,hy*0.66+y*0.34,24*s},{hx,hy,28*s}},2.5*s,'p',{t=1.2,d=x+y+22*s})
  A.palla(hx,hy,32.6*s,5.5*s,'p',{t=1.3,d=x+y+40*s}); local bx,by=hx-math.cos(a)*1.4*s,hy-math.sin(a)*1.4*s; A.uovo(bx-1.5*s,by-1.5*s,35.6*s,5*s,5*s,3.6*s,'e',{t=-1.4,d=x+y+40.2*s}); A.palla(bx-1.5*s,by-1.5*s,40.2*s,2.8*s,'e',{t=-0.6,d=x+y+40.5*s}) end
A.persona{x=x,y=y,s=s,dir=45,veste='e',t=-0.3,capo='crocchia',posa='seduto',dx={12,5,29},sx={12,-5,29},d=x+y+30*s}
A.tornio(x+12.5*s,y+12.5*s,10*s,{{1.6*s,0},{4.2*s,2*s},{5*s,4.4*s}},'c',{t=1.5,orli={1,3},d=x+y+46*s})
A.vaso(44,-92,0,1.5,{m='c',pieno='c4'}); A.vaso(-96,36,0,1.5,{m='e',pieno='e2'})
-- the woodcutter with his axe
local at=A.persona{x=10,y=112,s=1.75,dir='-y',veste='p',t=0.9,capo='turbante',chioma='c',dx={7,6,50},sx={9,-5,47},fascia='e'}
A.nastro({at(13,2,45),at(-7,2,63)},1.8,'e',{t=-0.2,d=400,curva=false}); A.foglia(at(-4,2,52),at(-9,2,76),10,'c5',{line='chiaro',w=1,d=401,piega=-3})
-- Indra points with the thunderbolt
local bt=A.persona{x=112,y=6,s=1.95,dir='-x',veste='c',t=0.3,capo='corona',dx={14,4,38},sx={5,-7,20},fascia='e'}
A.nastro({bt(12,4,31),bt(20,4,46)},function(u) return 3-3.6*math.abs(u-0.5) end,'e',{t=2,d=500,curva=false})
for _,u in ipairs{{-170,20,140,1.2,'+y','e'},{20,-196,176,1.3,'+x','e'},{-40,-60,236,1.05,'-y','c'}} do A.uccello{x=u[1],y=u[2],z=u[3],s=u[4]*1.25,dir=u[5],ali=true,zampe=false,m=u[6],d=900} end
A.flush(); A.fine()
