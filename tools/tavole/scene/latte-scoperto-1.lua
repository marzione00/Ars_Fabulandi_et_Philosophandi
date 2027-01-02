-- 640 566
local A=ars; local cos,sin,pi=math.cos,math.sin,math.pi; A.cx,A.cy=320,366
local function terra(X,Y,z) local a,b=(X-A.cx)/0.8660254,2*(Y+(z or 0)-A.cy); return (a+b)/2,(b-a)/2 end
A.stelle({{60,60,0},{150,40,1},{226,70,0},{250,130,1},{402,40,0},{424,96,1},{380,180,0},{590,48,1},{560,30,0},{30,120,0},{600,250,0},{210,160,0}})
-- two lights, equal, on the two sides of the sky
local function raggi(X,Y,R) local r='' for i=0,23 do local a=i*pi/12; local l=(i%2==0) and 1.62 or 1.34; r=r..string.format('(%.1f,%.1f) -- (%.1f,%.1f) ',X+R*1.16*cos(a),Y+R*1.16*sin(a),X+R*l*cos(a),Y+R*l*sin(a)) end A.raw('\\path[draw=accento,line width=1.3,line cap=round,opacity=0.85] '..r..';') end
local SX,SY,R=118,176,56; raggi(SX,SY,R); A.raw(string.format('\\path[fill=e5,draw=accento,line width=1.2] (%.1f,%.1f) circle (%.1f); \\path[fill=chiaro,opacity=0.35] (%.1f,%.1f) circle (%.1f);',SX,SY,R,SX+8,SY-10,R*0.62))
local LX,LY=514,164; raggi(LX,LY,R); A.raw(string.format('\\path[fill=e5,opacity=0.45] (%.1f,%.1f) circle (%.1f); \\path[draw=accento,line width=1.2] (%.1f,%.1f) circle (%.1f); \\path[fill=chiaro,opacity=0.22] (%.1f,%.1f) circle (%.1f);',LX,LY,R,LX,LY,R,LX,LY,R*0.74))
-- the gate of the pole star, from which the river comes down
A.raw('\\path[fill=c3,draw=c5,line width=0.9,opacity=0.9] (309,92) .. controls (310,140) and (300,180) .. (288,232) -- (352,232) .. controls (340,180) and (330,140) .. (331,92) -- cycle;')
for i=-2,2 do A.raw(string.format('\\path[draw=c5,line width=0.9,opacity=0.9] (%.1f,96) .. controls (%.1f,140) and (%.1f,180) .. (%.1f,230);',320+i*4,320+i*4.5,320+i*7.5,320+i*12)) end
A.raw('\\path[fill=p4,draw=accento,line width=0.9] (296,52) rectangle (306,98) (334,52) rectangle (344,98); \\path[fill=e3,draw=accento,line width=0.9] (290,44) rectangle (350,53); \\path[fill=stella] (320,8) .. controls (321.5,24) .. (336,26) .. controls (321.5,28) .. (320,44) .. controls (318.5,28) .. (304,26) .. controls (318.5,24) .. cycle;')
A.isola(206,200,{fondo=92,seme=6})
-- the Gaṅgā on the ground, and its bank of golden sand
local function bez(a,b,c,d,n) local p={} for i=0,n do local u=i/n; local v=1-u; p[#p+1]={v^3*a[1]+3*v*v*u*b[1]+3*v*u*u*c[1]+u^3*d[1],v^3*a[2]+3*v*v*u*b[2]+3*v*u*u*c[2]+u^3*d[2]} end return p end
A.item(-8.6e5,'\\path[fill=p4,draw=linea,line width=0.6] (290,228) .. controls (262,300) and (170,330) .. (134,388) .. controls (120,430) and (170,452) .. (226,470) .. controls (300,496) and (360,506) .. (430,478) -- (360,330) -- cycle;')
local L,R=bez({284,230},{286,320},{386,360},{416,484},20),bez({356,230},{360,290},{480,316},{544,404},20); local O={} for i=0,12 do local a=(23.5-51*i/12)*pi/180; local c,q=cos(a),sin(a); local r=1.01/((math.abs(c)/206)^2.6+(math.abs(q)/200)^2.6)^(1/2.6); O[#O+1]={A.P(r*c,r*q,0)} end
local p={} for _,q in ipairs(L) do p[#p+1]=q end for _,q in ipairs(O) do p[#p+1]=q end for i=#R,1,-1 do p[#p+1]=R[i] end
A.item(-8.5e5,'\\path[fill=c2,draw=ciano,line width=1.1] '..A.tikzpath(p,true)..';')
local f={} for _,q in ipairs(O) do f[#f+1]=q end for i=#O,1,-1 do f[#f+1]={O[i][1]+(i-7)*-0.3,O[i][2]+56} end A.item(-8.4e5,'\\path[fill=c3,draw=ciano,line width=1] '..A.tikzpath(f,true)..';'); for i=2,#O-1 do A.item(-8.39e5,string.format('\\path[draw=c5,line width=1,opacity=0.8] (%.1f,%.1f) -- (%.1f,%.1f);',O[i][1],O[i][2]+5+(i%3)*4,O[i][1],O[i][2]+36+(i*17)%16)) end
for i=1,22 do local k=1+((i*5)%19); local u=0.14+0.72*(((i*7)%5)/4); local X,Y=L[k][1]+(R[k][1]-L[k][1])*u,L[k][2]+(R[k][2]-L[k][2])*u; A.item(-8.3e5,string.format('\\path[draw=c5,line width=0.9,line cap=round] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f);',X-8,Y-3,X-3,Y-5,X+3,Y+4,X+8,Y+2)) end
A.item(-8.2e5,'\\path[draw=chiaro,line width=1.4,opacity=0.8] (320,232) ellipse (34 and 9); \\path[draw=c5,line width=1,opacity=0.8] (320,233) ellipse (46 and 14);')
A.monte(-150,86,0,50,74,{seme=5,n=8,d=-420}); A.monte(-170,30,0,38,52,{seme=3,n=8,d=-430})
-- Nārada greets the sun, Indra has seen the other light
local x,y=terra(206,424); A.persona{x=x,y=y,s=2.45,dir=196,veste='e',t=-0.1,capo='crocchia',chioma='p',tc=1,dx={11,3,44},sx={12,-2,45},fascia='p'}
x,y=terra(312,448); A.persona{x=x,y=y,s=2.45,dir=-62,veste='c',t=0.5,capo='corona',dx={15,4,50},sx={4,-7,23},fascia='e'}
-- Śrī on her lotus
x,y=terra(LX,LY+46,0); local zx,zy=x+40,y+40; A.loto(zx,zy,40,1.7,{}); A.persona{x=zx,y=zy,z=45,s=1.5,dir=116,veste='c',t=1.3,capo='tiara',dx={12,7,40},sx={12,-7,40},fascia='e',d=900}

A.prato(190,186,30,{no={{-40,120,90},{40,60,120},{60,-20,90},{140,-30,90}},seme=4}); A.cespo(150,-100,0,1.5); A.cedro(118,-132,0,1.5)
A.flush(); A.fine()
