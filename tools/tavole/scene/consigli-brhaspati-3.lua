-- 640 528
local A=ars; local pi,cos,sin,sqrt=math.pi,math.cos,math.sin,math.sqrt; A.cx,A.cy=320,338
A.stelle(26,640,120); A.sole(176,186,40)
A.isola(204,196,{fondo=90,seme=16}); A.prato(194,186,34,{no={{-40,40,130},{140,0,70}}})
for _,t in ipairs{{-64,-164,2.2},{24,-178,2.7},{104,-164,1.9}} do A.albero(t[1],t[2],0,t[3]) end
-- the net on the grass
local q={{-132,10},{14,-46},{76,76},{-70,140}}; local function m(u,v) local a,b,c,d=q[1],q[2],q[3],q[4]; return {(1-u)*(1-v)*a[1]+u*(1-v)*b[1]+u*v*c[1]+(1-u)*v*d[1],(1-u)*(1-v)*a[2]+u*(1-v)*b[2]+u*v*c[2]+(1-u)*v*d[2],0.5+3*sin(9*u+7*v)} end
do local s='' for i=0,11 do local p,r={},{} for k=0,12 do p[#p+1]=m(i/11,k/12); r[#r+1]=m(k/12,i/11) end s=s..A.tikzpath(p)..' '..A.tikzpath(r)..' ' end A.item(-7.9e5,'\\path[fill=p2,opacity=0.6] '..A.tikzpath({m(0,0),m(1,0),m(1,1),m(0,1)},true)..'; \\path[draw=grigio,line width=0.9,opacity=0.9] '..s..'; \\path[draw=chiaro,line width=1.8,line join=round] '..A.tikzpath({m(0,0),m(1,0),m(1,1),m(0,1)},true)..';') end
for _,c in ipairs(q) do A.nastro({{c[1],c[2],0},{c[1],c[2],14}},2,'e',{t=1,curva=false}) end
for i=0,30 do local p=m(0.3+0.5*((i*37%100)/100),0.3+0.5*((i*61%100)/100)); local X,Y=A.P(p[1],p[2],2); A.item(-7.8e5,string.format('\\path[fill=stella] (%.1f,%.1f) ellipse (2.6 and 1.6);',X,Y)) end
-- the birds that believe it
A.uccello{x=-76,y=46,s=2.5,dir=-20,m='e',cresta=true}; A.uccello{x=-14,y=6,s=2.3,dir=110,m='c',t=0.5}; A.uccello{x=-6,y=86,s=2.5,dir=-50,m='c',t=0.5}
A.uccello{x=-150,y=86,z=92,s=2.3,dir=-30,ali=true,zampe=false,m='c',t=0.6}; A.uccello{x=-60,y=-60,z=170,s=2.3,dir=90,ali=true,zampe=false,m='e'}
-- the fowler behind the bush, the reed at his lips, the cord in his hand
local at=A.persona{x=142,y=-22,s=2.7,dir=160,veste='p',t=1.5,capo='turbante',chioma='e',posa='ginocchio',dx={13,4,50},sx={13,-6,34},fascia='c',d=190}
A.nastro({at(6,0.6,38.5),at(19,2,38)},2.2,'e',{t=1.8,d=188.5,curva=false}); A.nastro({at(6,0.6,38.5),at(19,2,38)},2.2,'e',{t=1.8,d=190.5,curva=false})
A.nastro({at(8,6,16),{104,30,18},{88,64,5},{76,76,3}},1.5,'e',{t=1.5,d=189})
do local X,Y=A.P(table.unpack(at(21,2,38))); for i=1,4 do local r=6+i*17; local p={} for k=0,12 do local a=(148+64*k/12)*pi/180; p[#p+1]={X+r*cos(a),Y+r*sin(a)} end A.item(900,'\\path[draw=ciano,line cap=round,line width='..string.format('%.1f',3.4-0.45*i)..',opacity='..string.format('%.2f',1.05-0.17*i)..'] '..A.tikzpath(p)..';') end end
A.chioma({{168,-34,8,15},{166,-8,12,19},{158,16,9,15},{178,8,6,13},{186,-26,4,12}},'c',{t=-0.3,line='c4',d=400})
A.flush(); A.fine()
