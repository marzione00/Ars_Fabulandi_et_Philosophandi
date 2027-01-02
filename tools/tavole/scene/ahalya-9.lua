-- 640 560
local A=ars; A.cx,A.cy=320,326; local f=string.format
A.stanza(178,{porta={'y',40,56,82},finestra={'x',60,48,44,36},alto=108,muro='e'})
A.lampada(-150,-150,0,1.9); A.lampada(140,-150,0,1.7); A.letto(-112,-40,0,1.5,'-y')
-- the women of the demons, busy with a garland
A.persona{x=-34,y=70,s=1.9,dir='-y',veste='p',t=1.5,capo='lunghi',chioma='e',posa='seduto',dx={13,5,31},sx={12,-6,31}}
A.persona{x=100,y=-76,s=1.9,dir='+y',veste='p',t=1.5,capo='velo',chioma='c',posa='seduto',dx={13,5,31},sx={12,-6,31}}
A.persona{x=-60,y=-34,s=1.9,dir=20,veste='c',t=0.8,capo='lunghi',chioma='e',posa='seduto',dx={13,5,31},sx={12,-6,31}}
A.ghirlanda({{-30,44,16},{-10,26,4},{6,-6,3},{40,-34,4},{92,-52,16}},3.8,'e'); A.cesta(-120,120,0,1.2,{pieno='e'})
-- the newcomer: a woman's dress, and on the floor the shadow of a king
local x,y=52,44; A.persona{x=x,y=y,s=2.3,dir='-x',veste='e',t=1,capo='velo',chioma='e',tc=0.4,dx={12,7,36},sx={12,-6,30}}
-- the shadow falls towards the reader: l along, w across
local function G(w,l) local X,Y=A.P(x+10+l*0.7071+w*0.7071,y+10+l*0.7071-w*0.7071,0.4); return f('(%.1f,%.1f)',X,Y) end
local o={{13,0},{9,30},{11,58},{14,78},{9,88},{5,92},{9,98},{10,106},{8,114},{12,118},{13,136},{6,128},{0,142}}; local t={} for i=1,#o do t[#t+1]=G(o[i][1]*1.25,o[i][2]*1.05) end for i=#o-1,1,-1 do t[#t+1]=G(-o[i][1]*1.25,o[i][2]*1.05) end
A.item(-5e5,'\\path[fill=c1,draw=c3,line width=0.7] '..table.concat(t,' -- ')..' -- cycle;')
A.flush(); A.fine()
