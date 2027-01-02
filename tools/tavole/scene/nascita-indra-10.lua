-- 640 548
local A=ars; local f=string.format; local cos,sin,pi=math.cos,math.sin,math.pi; A.cx,A.cy=320,358
A.stelle(46,640,230); A.luna(84,80,25,{fase=0.3})
A.isola(214,214,{fondo=78,seme=5,tinta='c2'}); A.onde(0,0,200,46,{keep=function(a,b) return A.dentro(a,b) end})
-- a ship of the city: its house, its tower, the mooring rope
local function nave(x,y,s,dir,cosa) for k=1,2 do local X,Y=A.P(x,y,0); A.item(-7.9e5,f('\\path[draw=c4,line width=0.8,opacity=%.2f] (%.1f,%.1f) ellipse (%.1f and %.1f);',0.8-0.25*k,X,Y+4,(46+9*k)*s,(24+6*k)*s)) end
  A.barca(x,y,0,s,dir); local z=9*s; if cosa=='casa' then A.capanna(x,y,z,s*0.78,{luce=true,porta=40}) elseif cosa=='torre' then A.tornio(x,y,z,{{13*s,0},{11*s,34*s},{14*s,37*s},{14*s,43*s},{6*s,54*s},{0,64*s}},'p',{t=0.9,orli={2,3,4}}); local X,Y=A.P(x+9*s,y+7*s,z+24*s); A.item(x+y+z+40*s,f('\\path[fill=accento] (%.1f,%.1f) ellipse (2.6 and 4);',X,Y))
  else A.nastro({{x,y,z},{x,y,z+62*s}},1.3*s,'e',{t=0.2,curva=false}); A.item(x+y+z+40*s,A.pezzo({{x-19*s,y+19*s,z+20*s},{x+19*s,y-19*s,z+20*s},{x+15*s,y-15*s,z+58*s},{x-15*s,y+15*s,z+58*s}},'c3','linea',0.9)) end end
nave(-176,-30,1.15,'+x','vela'); nave(-70,-140,1.35,'+y','casa'); nave(54,-154,1.25,'+x','torre'); nave(144,-70,1.3,'+y','torre'); nave(-150,96,1.05,'+y','casa')
for _,r in ipairs{{{-122,-30,16},{-70,-92,14}},{{-30,-140,16},{0,-150,18}},{{112,-150,16},{140,-136,18}},{{144,-8,18},{140,62,34}},{{-176,-20,10},{-150,46,12}}} do local a,b=r[1],r[2]; A.nastro({a,{(a[1]+b[1])/2,(a[2]+b[2])/2,math.min(a[3],b[3])-9},b},0.8,'p',{t=2,d=-60}) end
-- the ship of the gandharva
local bx,by,bs=14,62,2.75; for k=1,3 do local X,Y=A.P(bx,by,0); A.item(-7.9e5,f('\\path[draw=c4,line width=0.9,opacity=%.2f,rotate around={30:(%.1f,%.1f)}] (%.1f,%.1f) ellipse (%.1f and %.1f);',0.9-0.2*k,X,Y,X,Y+6,142+12*k,42+9*k)) end
A.barca(bx,by,0,bs,'+x',{d=60})
-- the gandharva with three heads
local x,y,z,s=-28,58,25,2.35; local function testa(g,su) local a=g*pi/180; local hx,hy=x+cos(a)*11.4*s,y+sin(a)*11.4*s; local d=(cos(a)+sin(a))>0 and 102 or 90
  A.nastro({{x*0.7+hx*0.3,y*0.7+hy*0.3,z+43*s},{hx*0.7+x*0.3,hy*0.7+y*0.3,z+46*s},{hx,hy,z+49*s}},2.1*s,'p',{t=1.2,d=d}); A.palla(hx,hy,z+52.6*s,5.5*s,'p',{t=1.3,d=d+0.1})
  local bx,by=hx-cos(a)*1.6*s,hy-sin(a)*1.6*s; A.uovo(bx-1.2*s,by-1.2*s,z+55*s,5.2*s,5.2*s,3.9*s,'e',{t=-1.4,d=d+0.2}); A.palla(bx-1.5*s,by-1.5*s,z+59.8*s,2.8*s,'e',{t=-0.6,d=d+0.3}) end
testa(-84); testa(96)
A.persona{x=x,y=y,z=z,s=s,dir=0,veste='e',t=0.4,capo='crocchia',fascia='c',dx={17,3,41},sx={14,-8,33},d=100}
-- his wife, who asks
A.persona{x=58,y=50,z=25,s=2.15,dir=168,veste='c',t=1.2,capo='lunghi',chioma='e',fascia='e',dx={8,6,50},sx={12,-5,34},d=110}
-- the parrot that rises
do local p={96,-24,226}; local q=2.1; for k=-1,1 do A.foglia({p[1]-7*q,p[2]+7*q,p[3]+6*q},{p[1]-30*q,p[2]+30*q,p[3]-(10-2*k)*q},2.6*q,k==0 and 'c5' or 'c4',{d=899,line='ciano'}) end
  local at=A.uccello{x=p[1],y=p[2],z=p[3],s=q,dir=-45,m='c',t=2.2,ali=true,zampe=false,d=900}; A.foglia(at(10.5,0,19),at(13.5,0,12.5),2.2*q,'e5',{d=901,piega=-4}) end
-- Indra, a leech on the side of the ship
do local X,Y=A.P(104,103,15); for k=1,3 do A.item(300,f('\\path[draw=ciano,line width=0.9,opacity=%.2f] (%.1f,%.1f) circle (%.1f);',1-0.25*k,X,Y,14+9*k)) end
  A.nastro({{X+15,Y-15},{X+9,Y-4},{X-2,Y+1},{X-12,Y+9},{X-15,Y+20}},function(u) return 2+3.6*sin(pi*(0.1+0.8*u)) end,'c',{t=2,d=301}); A.item(302,f('\\path[fill=c3,draw=c1,line width=0.7] (%.1f,%.1f) circle (3.4);\\path[draw=c2,line width=1,line cap=round] (%.1f,%.1f) -- (%.1f,%.1f) (%.1f,%.1f) -- (%.1f,%.1f) (%.1f,%.1f) -- (%.1f,%.1f) (%.1f,%.1f) -- (%.1f,%.1f);',X+15,Y-15,X+6,Y-7,X+12,Y,X,Y-4,X+3,Y+4,X-7,Y+1,X-2,Y+8,X-16,Y+9,X-9,Y+12)) end
A.flush(); A.fine()
