-- 640 520
local A=ars; A.cx,A.cy=320,290
local function G(u,v) return v+u/1.732, v-u/1.732 end
-- the white of the elephant: a pale light on the back, the head and the ear
local function bianco(o) local s,g=o.s,o.dir*math.pi/180; local h={math.cos(g),math.sin(g)}; local l={-h[2],h[1]}; if l[1]+l[2]<0 then l={h[2],-h[1]} end
  for i,q in ipairs{{-2,2,35,27,15.5,16.5,0.66,0.34},{-3,3,38,27,15.5,16.5,0.40,0.42},{29.5,0.5,43,11.5,10.5,12,0.62,0.38},{23,9.5,39.5,8.5,2.6,11,0.6,0.34}} do local a,b,c=0,0,(q[6]*s)^2
    for _,w in ipairs{{h[1]*q[4]*s,h[2]*q[4]*s},{l[1]*q[5]*s,l[2]*q[5]*s}} do local X,Y=(w[1]-w[2])*0.866,(w[1]+w[2])*0.5; a=a+X*X; b=b+X*Y; c=c+Y*Y end
    local m,n=(a+c)/2,math.sqrt(((a-c)/2)^2+b*b); local X,Y=A.P(o.x+s*(q[1]*h[1]+q[2]*l[1]),o.y+s*(q[1]*h[2]+q[2]*l[2]),(o.z or 0)+s*q[3])
    A.item((o.d or (o.x+o.y+(o.z or 0)+12*s))+0.01*i,string.format('\\path[fill=chiaro,opacity=%.2f,rotate around={%.1f:(%.1f,%.1f)}] (%.1f,%.1f) ellipse (%.1f and %.1f);',q[8],math.atan2(2*b,a-c)/2*180/math.pi,X,Y,X,Y,q[7]*math.sqrt(m+n),q[7]*math.sqrt(m-n))) end end
local function elefante(o) o.m='c'; o.t=1.7; local at=A.elefante(o); bianco(o); return at end
A.sole(508,104,40); A.nuvola(120,84,1); A.nuvola(330,58,0.7)
A.isola(198,198,{fondo=96,seme=7})
local x,y=G(206,-84); A.monte(x,y,0,66,128,{neve=true,seme=3,d=-260}); x,y=G(132,-124); A.monte(x,y,0,46,76,{seme=5,d=-270})
x,y=G(-196,-62); A.capanna(x,y,0,2.3,{luce=true,porta=70}); x,y=G(-232,6); A.vaso(x,y,0,1.3,{m='c'})
A.prato(184,184,30,{no={{0,0,70},{80,40,60}}})
-- the elephant on a rope
x,y=G(-4,-26); local el=elefante{x=x,y=y,s=2.35,dir=-38}
-- the king offers and pulls
x,y=G(166,52); local k=A.persona{x=x,y=y,s=2.3,dir=140,veste='p',t=1.3,capo='corona',dx={14,7,36},sx={13,-6,33},fascia='e'}
A.nastro({el(24,10,26),el(33,9,18),k(13,-5,33)},1.9,'e',{t=1,d=150}); A.nastro({el(22,11,46),el(24,13,36),el(24,10,26)},2,'e',{t=1,d=149})
-- Gautama refuses
x,y=G(-134,46); A.persona{x=x,y=y,s=2.3,dir=-45,veste='e',t=0.4,capo='crocchia',barba='p',dx={15,5,46},sx={12,-5,30},fascia='p'}
-- the price: cows and gold
x,y=G(16,112); A.bue{x=x,y=y,s=1.4,dir=-35,m='p',t=1.5}; x,y=G(-62,100); A.bue{x=x,y=y,s=1.35,dir=-35,m='e',t=0.2}
for i,p in ipairs{{96,110,1.5},{128,104,1.3}} do x,y=G(p[1],p[2]); A.vaso(x,y,0,p[3],{m='e',t=0.8,pieno='stella'}) end
A.flush(); A.fine()
