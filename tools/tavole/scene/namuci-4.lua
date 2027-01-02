-- 640 562
local A=ars; local cos,sin,pi=math.cos,math.sin,math.pi; A.cx,A.cy=320,322
A.sole(150,96,30); A.nuvola(300,58,0.8); A.nuvola(580,150,0.6); A.nuvola(60,190,0.55)
A.isola(204,200,{fondo=92,seme=12})
A.monte(-20,-176,0,58,118,{neve=true,seme=4,n=9,d=-400}); A.monte(50,-170,0,48,80,{seme=7,n=8,d=-385}); A.monte(-92,-150,0,46,66,{seme=2,n=8,d=-395})
-- the river, from the mountains to the rim, where it falls (page coordinates)
local function asse(u) local a,b,c,d={466,236},{470,348},{316,316},{304,474}; local v=1-u; local function q(i) return v^3*a[i]+3*v*v*u*b[i]+3*v*u*u*c[i]+u^3*d[i] end return q(1),q(2) end
local function larga(u) return 17+66*u^0.9 end
local L,R={}, {} for i=0,30 do local u=i/30; local X,Y=asse(u); local w=larga(u); L[#L+1]={X-w+2.5*sin(i*1.3),Y}; R[#R+1]={X+w+2.5*sin(i*1.7),Y} end
local p={} for _,q in ipairs(L) do p[#p+1]=q end for i=#R,1,-1 do p[#p+1]=R[i] end
A.item(-8.5e5,'\\path[fill=c2,draw=ciano,line width=1.1] '..A.tikzpath(p,true)..';')
local X2,Y2,X1=L[#L][1],L[#L][2],R[#R][1]; local Y1=Y2
A.item(-8.4e5,string.format('\\path[fill=c3,draw=ciano,line width=1] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) -- (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) -- cycle;',X2,Y2,X2-3,Y2+14,X2-3,Y2+40,X2+3,Y2+70,X1-3,Y1+70,X1+3,Y1+40,X1+3,Y1+14,X1,Y1))
for i=1,7 do local X=X2+(X1-X2)*i/8; A.item(-8.39e5,string.format('\\path[draw=c5,line width=1,opacity=0.8] (%.1f,%.1f) -- (%.1f,%.1f);',X,Y2+4+(i%3)*5,X,Y2+46+(i*17)%23)) end
for i=1,22 do local u=0.05+0.92*i/23; local X,Y=asse(u); X=X+larga(u)*0.62*(((i*7)%5)/2-1); A.item(-8.3e5,string.format('\\path[draw=c4,line width=0.9,line cap=round] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f);',X-9,Y-2,X-3,Y-5,X+3,Y+3,X+9,Y)) end
local function terra(X,Y) local a,b=(X-A.cx)/0.8660254,2*(Y-A.cy); return (a+b)/2,(b-a)/2 end
local function schiuma(l,d) local s='' for _,q in ipairs(l) do s=s..string.format('(%.1f,%.1f) circle (%.1f) ',q[1],q[2],q[3]) end A.item(d,'\\path[draw=c4,line width=2] '..s..';'); A.item(d+0.01,'\\path[fill=chiaro] '..s..';') end
local function anelli(X,Y,r0,n,dr,d) for k=0,n-1 do A.item(d,string.format('\\path[draw=c5,line width=%.1f,opacity=%.2f] (%.1f,%.1f) ellipse (%.1f and %.1f);',1.3-0.2*k,0.95-0.2*k,X,Y,r0+dr*k,(r0+dr*k)*0.5)) end end
-- Indra up to his waist in the water
local ix,iy=terra(322,392); local s=3; local h={cos(0.62),sin(0.62)}; local lat={-h[2],h[1]}
local function at(f,l,u) return {ix+s*(f*h[1]+l*lat[1]),iy+s*(f*h[2]+l*lat[2]),s*u} end
local wx,wy=A.P(ix,iy,0); anelli(wx,wy,30,3,11,250)
local function braccio(l,d) A.nastro({at(0,l*6.4,17),at(5,l*8.5,9.5),at(10.5,l*1.3,17)},function(u) return s*(2.5-0.8*u) end,'p',{t=1.3,d=d}) end
braccio(-1,299)
local pr={{9.2,0},{8.6,2},{7.7,7},{8.1,11},{9.3,17},{9.0,21.5},{5.8,24.6},{2.6,26.4},{2.4,28.4}}; for _,q in ipairs(pr) do q[1]=q[1]*s; q[2]=q[2]*s end
A.tornio(ix,iy,0,pr,'c',{t=0.5,d=300}); A.palla(ix+h[1]*3,iy+h[2]*3,34.4*s,5.9*s,'p',{t=1.3,d=301})
local cr={{5.5,0},{6,2.2},{4,6},{2.2,9.5},{0.9,11.2},{1.5,12.8},{0,14.4}}; for _,q in ipairs(cr) do q[1]=q[1]*s; q[2]=q[2]*s end
A.tornio(ix,iy,37.2*s,cr,'e',{t=1.6,orli={1,2},d=302}); braccio(1,303)
-- what followed him over land and sea: a round shape in the foam, and its trail
local hx,hy=terra(441,302); local X,Y=A.P(hx,hy,0); anelli(X,Y+4,26,3,10,40)
A.palla(hx,hy,7,15,'e',{t=-1.2,d=60}); A.item(61,string.format('\\path[fill=p2,draw=linea,line width=0.7] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. cycle;',X-15,Y-9,X-13,Y-27,X+13,Y-27,X+15,Y-9,X+6,Y-15,X-6,Y-15))
local l={} for i=0,16 do local a=(-8+196*i/16)*pi/180; l[#l+1]={X+19*cos(a),Y+2+9*sin(a),4.2+1.8*sin(i*2.3)} end schiuma(l,62)
local tr={} for i=0,90 do local u=i/90; local px,py=592-136*u,338-40*u+10*sin(u*6); local a=-u*12*pi; tr[#tr+1]={px+9*cos(a),py-5+6*sin(a)} end
A.item(-7e5,'\\path[draw=accento,line width=1.5,line cap=round,opacity=0.9] '..A.tikzpath(tr)..';')
-- the fire of the sacrifice on the bank
A.fuoco(-64,112,0,2.1); A.vaso(-112,108,0,1.5,{m='c',pieno='c4'}); A.vaso(-8,140,0,1.2,{m='e',pieno='e2'})
A.albero(-150,20,0,2.3,{storto=5}); A.cespo(-172,70,0,1.5); A.cespo(160,40,0,1.5)
A.prato(190,186,40,{no={{-64,112,40},{60,-20,84},{70,60,80},{120,-70,50},{90,20,70},{90,110,70},{50,120,70}},seme=5})
A.flush(); A.fine()
