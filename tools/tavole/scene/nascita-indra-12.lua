-- 640 534
local A=ars; local f=string.format; local cos,sin,pi=math.cos,math.sin,math.pi; A.cx,A.cy=320,338
A.nuvola(520,70,1.0); A.nuvola(420,40,0.6)
-- the road of the Wind
for i=0,6 do local y=92+i*17; A.raw(f('\\path[draw=ciano,line width=%.1f,line cap=round,opacity=%.2f] (640,%d) .. controls (%d,%d) and (%d,%d) .. (%d,%d);',1.6-0.12*i,0.75-0.06*i,y-26,590,y+22,540,y-30,486-i*7,y+14)) end
for _,c in ipairs{{560,196,15},{598,160,10},{588,232,9}} do A.raw(f('\\path[draw=ciano,line width=1.3,line cap=round,opacity=0.7] (%.1f,%.1f) arc[start angle=-90,end angle=170,radius=%.1f];',c[1],c[2],c[3])) end
A.isola(212,212,{fondo=86,seme=27}); A.prato(196,196,40,{seme=3,no={{60,20,110},{-50,30,50},{-110,-60,60}}})
-- the house of the poet
A.capanna(-120,-58,0,2.9,{luce=true,porta=34}); A.vaso(-64,-96,0,1.3,{m='c',pieno='c5'}); A.libro(-96,70,0,1.3,'+x'); A.cedro(-168,58,0,1.9)
-- the other gods
for _,g in ipairs{{26,-176,'e',3},{58,-160,'c',3},{92,-172,'p',5}} do A.figurina(g[1],g[2],0,1.25,{veste=g[3],t=g[4],capo='corona'}) end
-- the chariot with the two horses of the Wind
A.carro(74,-14,0,2.35,'+y'); for _,q in ipairs{{52,100,30},{98,92,60}} do A.cavallo{x=q[1],y=q[2],s=1.75,dir='+y',m='c',t=1.9,criniera='c',corsa=true,d=q[1]+q[2]+q[3]} end
local function auriga(x,y,dx,sx,d) return A.persona{x=x,y=y,z=35,s=2.15,dir='+y',veste='c',t=0.9,capo='corona',fascia='e',dx=dx,sx=sx,d=d} end
local a=auriga(52,4,{9,3,30},{6,-18,44},80); local b=auriga(92,-30,{14,5,34},{14,-5,34},90)
for _,q in ipairs{{b(14,5,34),{104,112,64}},{b(14,-5,34),{58,120,64}}} do local X,Y=A.P(q[1][1],q[1][2],q[1][3]); local U,V=A.P(q[2][1],q[2][2],q[2][3]); A.item(260,f('\\path[draw=accento,line width=1.1] (%.1f,%.1f) .. controls (%.1f,%.1f) .. (%.1f,%.1f);',X,Y,(X+U)/2,(Y+V)/2+14,U,V)) end
-- the poet and the weapon with a thousand points
local u=A.persona{x=-82,y=46,s=2.25,dir=-14,veste='p',t=0.9,capo='crocchia',chioma='c',barba='c',fascia='e',dx={17,5,44},sx={17,-5,46},d=70}
do local X,Y=A.P(-20,22,116); for k=1,4 do A.item(300,f('\\path[draw=accento,line width=0.9,opacity=%.2f] (%.1f,%.1f) circle (%.1f);',0.8-0.17*k,X,Y,30+12*k)) end
  local s={}; for e=-1,1,2 do for r=0,1 do for k=-6,6 do if (k+r)%2==0 then local g=(e*90+k*13.5)*pi/180; local l=(r==0 and 30 or 22)-math.abs(k)*0.9; local c,q=cos(g),sin(g); local y0=e*20; s[#s+1]=f('\\path[fill=%s,draw=accento,line width=0.6,line join=round] (%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f) -- cycle;',r==0 and 'chiaro' or 'e5',-2*q,y0+2*c,l*0.4*c-2.5*q,y0+l*0.4*q+2.5*c,l*c,y0+l*q,2*q,y0-2*c) end end end end
  A.item(301,f('\\begin{scope}[shift={(%.1f,%.1f)},rotate=24]\\path[fill=e4,draw=accento,line width=1] (-4,-20) -- (4,-20) -- (4,20) -- (-4,20) -- cycle;%s\\path[fill=e5,draw=chiaro,line width=0.8] (0,-20) circle (6) (0,20) circle (6);\\path[draw=e2,line width=1.3] (-4,-7) -- (4,-7) (-4,0) -- (4,0) (-4,7) -- (4,7);\\end{scope}',X,Y,table.concat(s))) end
A.flush(); A.fine()
