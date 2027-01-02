-- 640 530
local A=ars; A.cx,A.cy=320,312
local function G(u,v) return v+u/1.732, v-u/1.732 end
-- the white of the elephant: a pale light on the back, the head and the ear
local function bianco(o) local s,g=o.s,o.dir*math.pi/180; local h={math.cos(g),math.sin(g)}; local l={-h[2],h[1]}; if l[1]+l[2]<0 then l={h[2],-h[1]} end
  for i,q in ipairs{{-2,2,35,27,15.5,16.5,0.66,0.34},{-3,3,38,27,15.5,16.5,0.40,0.42},{29.5,0.5,43,11.5,10.5,12,0.62,0.38},{23,9.5,39.5,8.5,2.6,11,0.6,0.34}} do local a,b,c=0,0,(q[6]*s)^2
    for _,w in ipairs{{h[1]*q[4]*s,h[2]*q[4]*s},{l[1]*q[5]*s,l[2]*q[5]*s}} do local X,Y=(w[1]-w[2])*0.866,(w[1]+w[2])*0.5; a=a+X*X; b=b+X*Y; c=c+Y*Y end
    local m,n=(a+c)/2,math.sqrt(((a-c)/2)^2+b*b); local X,Y=A.P(o.x+s*(q[1]*h[1]+q[2]*l[1]),o.y+s*(q[1]*h[2]+q[2]*l[2]),(o.z or 0)+s*q[3])
    A.item((o.d or (o.x+o.y+(o.z or 0)+12*s))+0.01*i,string.format('\\path[fill=chiaro,opacity=%.2f,rotate around={%.1f:(%.1f,%.1f)}] (%.1f,%.1f) ellipse (%.1f and %.1f);',q[8],math.atan2(2*b,a-c)/2*180/math.pi,X,Y,X,Y,q[7]*math.sqrt(m+n),q[7]*math.sqrt(m-n))) end end
local function elefante(o) o.m='c'; o.t=1.7; local at=A.elefante(o); bianco(o); return at end
A.disco(330,226,212,{op=0.28}); A.stelle(50,640,300)
A.isola(194,194,{fondo=100,seme=9})
A.prato(182,182,40,{no={{20,20,100}}})
local x,y=G(214,-70); A.cedro(x,y,0,2.3); x,y=G(166,-108); A.cedro(x,y,0,1.8)
x,y=G(104,10); elefante{x=x,y=y,s=2.6,dir=128}
-- Gautama and the trunk on his feet
x,y=G(-50,4); A.persona{x=x,y=y,s=2.5,dir=-40,veste='e',t=0.4,capo='crocchia',barba='p',dx={14,5,38},sx={14,-5,40},fascia='p',d=30}
-- Indra bows
x,y=G(-186,46); local X,Y=A.P(x,y,86); for i=1,4 do A.raw(string.format('\\path[draw=accento,line width=0.9,opacity=%.2f] (%.1f,%.1f) circle (%d);',0.95-0.18*i,X,Y,24+i*11)) end
A.persona{x=x,y=y,s=2.3,dir=-45,veste='p',t=1.3,capo='corona',posa='ginocchio',dx={10,1,36},sx={10,-1,36},fascia='e'}
A.flush(); A.fine()
