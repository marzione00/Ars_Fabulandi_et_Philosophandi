-- 640 572
local A=ars; local cos,sin,pi=math.cos,math.sin,math.pi; A.cx,A.cy=320,366
A.nuvola(560,96,0.9); A.nuvola(470,190,0.55); A.nuvola(54,232,0.6)
A.isola(200,198,{fondo=110,seme=7})
A.monte(-60,-158,0,62,112,{seme=5,n=8,d=-300}); A.monte(10,-172,0,48,70,{seme=8,n=8,d=-290})
A.cedro(-186,30,0,1.5,{}); A.cedro(150,-96,0,1.6)
A.prato(190,190,34,{no={{-40,40,92},{86,6,40},{30,90,40}},seme=3})
-- the ray of sunlight: from the sun to a pale ellipse on the ground
local SX,SY,R=128,84,40; local gx,gy=A.P(-34,34,0); gy=gy+6; local rx,ry=104,56
local function fascio(k) return string.format('(%.1f,%.1f) -- (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) -- (%.1f,%.1f) -- cycle',SX-R*0.72*k,SY+R*0.66,gx-rx*k,gy-4,gx-rx*k,gy+ry*1.30*k,gx+rx*k,gy+ry*1.30*k,gx+rx*k,gy-4,SX+R*0.84*k,SY-R*0.4) end
A.item(-500,'\\path[fill=e4,opacity=0.34] '..fascio(1)..';'); A.item(-499,'\\path[fill=chiaro,opacity=0.20] '..fascio(0.72)..';')
A.item(-498,string.format('\\path[fill=chiaro,opacity=0.32] (%.1f,%.1f) ellipse (%.1f and %.1f);',gx,gy+2,rx*0.94,ry*0.74))
local raggi='' for i=-3,3 do raggi=raggi..string.format('(%.1f,%.1f) -- (%.1f,%.1f) ',SX+R*0.25*i,SY+R*0.9-4*i,gx+i*29,gy+ry*0.5*math.sqrt(1-(i/3.7)^2)) end
A.item(-497,'\\path[draw=accento,line width=0.7,opacity=0.7] '..raggi..';')
A.item(-496,string.format('\\path[draw=accento,line width=1.1] (%.1f,%.1f) -- (%.1f,%.1f) (%.1f,%.1f) -- (%.1f,%.1f);',SX-R*0.72,SY+R*0.66,gx-rx,gy-4,SX+R*0.84,SY-R*0.4,gx+rx,gy-4))
A.item(-490,string.format('\\path[fill=e5,draw=accento,line width=1.2] (%.1f,%.1f) circle (%.1f); \\path[fill=chiaro,opacity=0.5] (%.1f,%.1f) circle (%.1f);',SX,SY,R,SX+6,SY+6,R*0.66))
local r='' for i=0,23 do local a=i*pi/12; if not (i>=1 and i<=8) then r=r..string.format('(%.1f,%.1f) -- (%.1f,%.1f) ',SX+R*1.2*cos(a),SY+R*1.2*sin(a),SX+R*(i%2==0 and 1.72 or 1.42)*cos(a),SY+R*(i%2==0 and 1.72 or 1.42)*sin(a)) end end
A.item(-491,'\\path[draw=accento,line width=1.3,line cap=round,opacity=0.85] '..r..';')
-- Namuci, curled up inside the light
A.persona{x=-34,y=34,s=2.35,dir=40,veste='e',t=-0.5,capo='capelli',chioma='p',tc=-1,posa='seduto',dx={12,5,30},sx={12,-4,31}}
-- Indra outside, with an open hand, a jar and two cups at his feet
A.persona{x=112,y=-20,s=2.3,dir=170,veste='c',t=0.3,capo='corona',dx={15,4,35},sx={4,-7,22},fascia='e'}
A.vaso(78,104,0,1.75,{m='c',pieno='c4'}); for _,p in ipairs{{38,122},{112,84}} do A.tornio(p[1],p[2],0,{{3.4,0},{1.6,3},{2,6},{6.4,10},{7.2,15}},'e',{t=1.2,orli={5}}) end
A.flush(); A.fine()
