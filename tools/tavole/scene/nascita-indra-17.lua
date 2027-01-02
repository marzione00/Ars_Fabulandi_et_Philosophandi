-- 640 570
local A=ars; local f=string.format; local cos,sin,pi=math.cos,math.sin,math.pi; A.cx,A.cy=320,344
local function inclina(g,X,Y,fn) local old=A.item; A.item=function(d,s) old(d,f('\\begin{scope}[rotate around={%.1f:(%.1f,%.1f)}]',g,X,Y)..s..'\\end{scope}') end; fn(); A.item=old end
A.stelle(52,640,230); A.luna(508,86,40)
A.isola(214,214,{fondo=90,seme=63})
A.tenda(-150,-60,0,1.15,{m='p',t=0.9}); A.tenda(-60,-158,0,1.25,{m='p',t=0.9}); A.tenda(30,-176,0,0.9,{m='p',t=0.9})
-- the sleepers
for i,q in ipairs{{-160,30,60},{-118,128,-60},{-60,148,20},{-136,82,110},{104,-130,10},{150,-96,40},{66,-104,-40},{112,-58,-10},{158,-34,60},{-20,96,-10}} do A.giacente{x=q[1],y=q[2],s=1.35,dir=q[3],veste=({'e','p','c'})[i%3+1],t=({0,1.6,0.2})[i%3+1],chioma=i%2==0 and 'e' or 'p'} end
-- the two Dasyu in the foreground
A.giacente{x=150,y=44,s=2.1,dir=-20,veste='e',t=0.7,chioma='p',corona=true,d=300}; A.giacente{x=40,y=138,s=2.1,dir=-70,veste='c',t=0.6,chioma='e',corona=true,d=310}
-- the fire of the sacrifice with all their weapons in it
for k=1,4 do local X,Y=A.P(10,-6,40); A.raw(''); A.item(-6e5,f('\\path[fill=accento,opacity=0.06] (%.1f,%.1f) circle (%d);',X,Y,40+30*k)) end
A.box(-26,-42,0,72,72,10,'e',{dz=-60}); A.box(-18,-34,10,56,56,7,'e',{dz=-50})
local arm={{26,-24,46,-50,84,'l'},{34,8,72,14,70,'s'},{-8,12,-26,40,74,'l'},{12,-26,8,-62,92,'l'},{20,16,40,48,66,'s'}}
for i,w in ipairs(arm) do local p={w[1],w[2],17}; local q={w[3],w[4],w[5]}; local d=(w[1]+w[2]>10) and 60+i or 4+i; if w[6]=='s' then A.spada({w[1]*0.3+w[3]*0.7,w[2]*0.3+w[4]*0.7,17+0.7*(w[5]-17)},{w[1],w[2],14},3.2,d); A.nastro({{w[1]*0.3+w[3]*0.7,w[2]*0.3+w[4]*0.7,17+0.7*(w[5]-17)},{w[3]*0.84+w[1]*0.16,w[4]*0.84+w[2]*0.16,w[5]*0.86}},2,'e',{t=0.4,curva=false,d=d+0.2}) else A.nastro({p,q},1.5,'e',{t=-0.6,curva=false,d=d}); local u={q[1]+(q[1]-p[1])*0.2,q[2]+(q[2]-p[2])*0.2,q[3]+(q[3]-p[3])*0.2}; A.foglia(q,u,6,'c5',{d=d+0.1}) end end
A.arco({44,-18,52},1.5,'-y',63); A.uovo(-6,34,24,17,5,17,'p',{dir=100,t=1,d=66}); 
do local X,Y=A.P(10,-6,18); local function t(k,dx) local q=66*k; return f('(%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. cycle',X,Y,X-q*0.72,Y-q*0.05,X-q*0.42,Y-q*0.62,X+dx*q,Y-q*1.55,X+q*0.10,Y-q*0.95,X+q*0.80,Y-q*0.25) end
  A.item(58,'\\path[fill=e3,draw=accento,line width=1.1,opacity=0.92] '..t(1,0.10)..';\\path[fill=e5] '..t(0.68,0.06)..';\\path[fill=chiaro] '..t(0.36,0.02)..';'); for i=1,9 do A.item(59,f('\\path[fill=accento] (%.1f,%.1f) circle (%.1f);',X-34+((i*29)%72),Y-92-((i*37)%76),1+(i%3)*0.5)) end end
-- Dabhīti with his staff
do local X,Y=A.P(-78,66,0); inclina(-6,X,Y,function() local at=A.persona{x=-78,y=66,s=2.5,dir=-34,veste='p',t=1,capo='crocchia',chioma='c',barba='c',fascia='e',dx={13,4,34},sx={11,-5,36},d=90}; A.nastro({at(14.5,4,-1),at(13.5,4,36),at(13,3,47)},3,'e',{t=0.8,curva=false,d=91}); A.palla(at(13.6,4,34)[1],at(13.6,4,34)[2],at(13.6,4,34)[3],4.6,'p',{t=1.3,d=92}) end) end
-- sleep, a mist without ropes
for k=0,3 do local y0=318+k*48; local t={} for i=0,24 do t[#t+1]={54+k*12+i*(532-24*k)/24,y0+7*sin(i*0.7+k*1.3)+(i/24-0.5)*(k%2==0 and 16 or -14)} end A.item(k<3 and 86 or 400+k,'\\path[draw=ciano,line width='..f('%.1f',5-k*0.4)..',line cap=round,opacity=0.13] '..A.tikzpath(t)..';\\path[draw=ciano,line width=0.9,line cap=round,opacity=0.5] '..A.tikzpath(t)..';') end
A.flush(); A.fine()
