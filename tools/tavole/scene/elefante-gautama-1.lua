-- 640 545
local A=ars; A.cx,A.cy=320,358
local function G(u,v) return v+u/1.732, v-u/1.732 end
-- the white of the elephant: a pale light on the back, the head and the ear
local function bianco(o) local s,g=o.s,o.dir*math.pi/180; local h={math.cos(g),math.sin(g)}; local l={-h[2],h[1]}; if l[1]+l[2]<0 then l={h[2],-h[1]} end
  for i,q in ipairs{{-2,2,35,27,15.5,16.5,0.66,0.34},{-3,3,38,27,15.5,16.5,0.40,0.42},{29.5,0.5,43,11.5,10.5,12,0.62,0.38},{23,9.5,39.5,8.5,2.6,11,0.6,0.34}} do local a,b,c=0,0,(q[6]*s)^2
    for _,w in ipairs{{h[1]*q[4]*s,h[2]*q[4]*s},{l[1]*q[5]*s,l[2]*q[5]*s}} do local X,Y=(w[1]-w[2])*0.866,(w[1]+w[2])*0.5; a=a+X*X; b=b+X*Y; c=c+Y*Y end
    local m,n=(a+c)/2,math.sqrt(((a-c)/2)^2+b*b); local X,Y=A.P(o.x+s*(q[1]*h[1]+q[2]*l[1]),o.y+s*(q[1]*h[2]+q[2]*l[2]),(o.z or 0)+s*q[3])
    A.item((o.d or (o.x+o.y+(o.z or 0)+12*s))+0.01*i,string.format('\\path[fill=chiaro,opacity=%.2f,rotate around={%.1f:(%.1f,%.1f)}] (%.1f,%.1f) ellipse (%.1f and %.1f);',q[8],math.atan2(2*b,a-c)/2*180/math.pi,X,Y,X,Y,q[7]*math.sqrt(m+n),q[7]*math.sqrt(m-n))) end end
local function elefante(o) o.m='c'; o.t=1.7; local at=A.elefante(o); bianco(o); return at end
A.stelle(44,640,250); A.luna(322,112,64)
A.isola(192,192,{fondo=104,seme=5})
-- the clearing lit by the moon
do local p={} for i=0,17 do local a=i*math.pi/9; local r=92+8*math.sin(i*2.1); p[#p+1]={14+r*math.cos(a),14+r*math.sin(a)} end for i=1,2 do p[#p+1]=p[i] end local q=A.liscia(p,6); for i,k in ipairs(q) do q[i]={k[1],k[2],0} end for _=1,6 do table.remove(q) end A.item(-9e5,'\\path[fill=p4] '..A.tikzpath(q,true)..';') end
for i,t in ipairs{{-206,-30,3.0,-0.3},{-122,-112,2.4,-0.9},{126,-110,2.5,-0.9},{206,-34,2.9,-0.3}} do local x,y=G(t[1],t[2]); A.albero(x,y,0,t[3],{t=t[4],storto=i%2==0 and -3 or 4}) end
local x,y=G(-212,62); A.cespo(x,y,0,2.4,'c4'); x,y=G(206,58); A.cespo(x,y,0,2.6,'c4'); x,y=G(-90,126); A.cespo(x,y,0,2.4,'c4'); x,y=G(120,112); A.cespo(x,y,0,2.2,'linea'); x,y=G(146,100); A.sasso(x,y,0,10)
A.prato(184,184,34,{no={{14,14,104}}})
-- the little one, alone
x,y=G(56,32); elefante{x=x,y=y,s=1.4,dir=150}
-- the ascetic bends and opens his hands
x,y=G(-70,36); A.persona{x=x,y=y,s=2.4,dir=-32,veste='e',t=0.3,capo='crocchia',barba='p',posa='ginocchio',dx={14,6,32},sx={14,-6,32},fascia='p'}
A.flush(); A.fine()
