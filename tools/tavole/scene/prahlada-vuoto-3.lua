-- 640 512
local A=ars; local pi,cos,sin=math.pi,math.cos,math.sin; A.cx,A.cy=320,318
A.sole(92,88,30); A.nuvola(206,52,0.7); A.nuvola(600,60,0.6)
A.isola(196,190,{fondo=90,seme=6}); A.prato(186,180,38,{no={{0,60,100},{90,20,60},{80,-120,50}}})
A.cespo(-166,-30,0,1.6); A.albero(-136,-110,0,1.5); A.sasso(150,60,0,11); A.sasso(162,48,0,7)
-- the crow, large, beside the bowl; it caws
local s=6.9; local h={0.7071,-0.7071}; local bx,by=-28,88
local function at(f,l,u) return {bx+s*(f*h[1]+l*0.7071),by+s*(f*h[2]+l*0.7071),s*u} end
local function uo(d,f,l,u,a,b,c,t,su) local p=at(f,l,u); A.uovo(p[1],p[2],p[3],a*s,b*s,c*s,'c',{dir=-45,su=su,t=t,d=d}) end
for k=-1,1 do A.foglia(at(-5,k,9.5),at(-20,k*3,0.6+2.6*k),3*s,k==0 and 'c3' or 'c2',{d=500+k,nervo='linea'}) end
for _,l in ipairs{-1.8,1.8} do A.nastro({at(0.6,l,8),at(-0.6,l,4),at(1,l,0.3)},1.0*s,'p',{t=2,d=499}); for k=-1,1 do A.nastro({at(1,l,0.4),at(4.2,l+k*1.8,0.2)},0.5*s,'p',{t=2,d=498,curva=false}) end end
uo(510,0,0,11.8,9,5.2,5.9,-0.9,34); A.nastro({at(4,0,16),at(6.6,0,20),at(8.4,0,23.6)},function(u) return s*(4.2-0.8*u) end,'c',{t=-0.9,d=511}); uo(512,9.2,0,24.6,3.9,3.3,3.5,-0.9,20)
A.foglia(at(11.4,0,24.2),at(18.4,0,21.8),1.7*s,'p4',{d=513}); A.foglia(at(12.2,0,24.7),at(16.2,0,24.2),0.9*s,'e5',{d=514}); A.foglia(at(11.6,0,25.6),at(20.4,0,28.8),2.1*s,'p5',{d=515})
do local X,Y=A.P(table.unpack(at(10.4,1,26))); A.item(516,string.format('\\path[fill=chiaro,draw=c1,line width=0.8] (%.1f,%.1f) circle (4.4); \\path[fill=c1] (%.1f,%.1f) circle (2);',X,Y,X+1,Y)) end
A.foglia(at(5.4,4.6,16.6),at(-12.4,5,5.6),6.4*s,'c3',{d=520,nervo='linea'}); A.foglia(at(4.6,4.8,15.4),at(-8.6,5.2,6.4),3.9*s,'c4',{d=521,nervo='linea'})
-- the noise
do local X,Y=A.P(table.unpack(at(13.5,0,26))); for i=1,5 do local r=44+i*22; local a0,a1=-52*pi/180,14*pi/180; local p={} for k=0,14 do local a=a0+(a1-a0)*k/14; p[#p+1]={X+r*cos(a),Y+r*sin(a)} end A.item(600,'\\path[draw=accento,line cap=round,line width='..string.format('%.1f',3.6-0.5*i)..',opacity='..string.format('%.2f',1.05-0.14*i)..'] '..A.tikzpath(p)..';') end end
-- the bowl of rice
local vx,vy=108,26
A.tornio(vx,vy,0,{{15,0},{18,4},{34,16},{40,26},{38,26}},'e',{t=0.4,orli={1,4},d=700})
do local X,Y=A.P(vx,vy,26); local g={} for i=0,24 do local a=i*pi/12; g[#g+1]={X+45*cos(a),Y+(sin(a)>0 and 23 or 34)*sin(a)} end A.item(701,A.pezzo(g,'chiaro','linea',0.9)); for i=0,26 do local a=i*2.4; local r=(i/26)^0.5; A.item(702,string.format('\\path[draw=grigio,line width=1.6,line cap=round,opacity=0.75] (%.1f,%.1f) -- ++(%.1f,%.1f);',X+38*r*cos(a),Y-5+20*r*sin(a),3.4*cos(i*1.7),2.4*sin(i*1.7))) end end
-- those who hear it
A.persona{x=44,y=-124,s=1.4,dir=100,veste='e',capo='turbante',chioma='c',dx={14,4,42},sx={3,-8,22},fascia='c'}
A.persona{x=104,y=-142,s=1.35,dir=110,veste='c',t=0.3,capo='velo',chioma='e',dx={9,4,36},sx={9,-5,24}}
A.persona{x=164,y=-90,s=0.95,dir=120,veste='p',t=1,capo='capelli',dx={12,4,48},sx={12,-4,48}}
A.uccello{x=90,y=-176,z=184,s=1.7,dir=130,ali=true,zampe=false,m='c',t=-0.4,d=900}; A.uccello{x=-10,y=-140,z=184,s=1.2,dir=120,ali=true,zampe=false,m='c',t=-0.4,d=900}
A.flush(); A.fine()
