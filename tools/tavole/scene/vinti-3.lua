-- 640 566
local A=ars; local f=string.format; local cos,sin,pi=math.cos,math.sin,math.pi; A.cx,A.cy=320,366
local function inclina(g,X,Y,fn) local old=A.item; A.item=function(d,s) old(d,f('\\begin{scope}[rotate around={%.1f:(%.1f,%.1f)}]',g,X,Y)..s..'\\end{scope}') end; fn(); A.item=old end
A.stelle(44,640,260); A.luna(262,206,152)
A.nuvola(96,268,0.9); A.nuvola(452,232,0.6)
A.isola(212,208,{fondo=92,seme=71}); A.prato(196,190,30,{seme=9,no={{-40,20,60},{70,40,90}}})
-- the light of the moon on the ground
do local L,R={}, {} for i=0,16 do local u=i/16; local x=-176+330*u; local y=-96+70*u+64*u*u; local w=46-12*u; L[#L+1]={x-w*0.4,y+w,0.4}; R[#R+1]={x+w*0.4,y-w,0.4} end local p={} for _,q in ipairs(L) do p[#p+1]=q end for i=#R,1,-1 do p[#p+1]=R[i] end A.item(-8e5,'\\path[fill=c4,opacity=0.22] '..A.tikzpath(p,true)..';') end
-- Prahlāda, tall, dark, in yellow
A.persona{x=-82,y=-16,s=3.25,dir=14,largo=0.86,veste='e',t=2.3,tp=0.2,capo='lunghi',chioma='p',tc=-1.6,fascia='c',dx={14,7,34},sx={6,-9,22},d=-20}
-- Bali, with his hands bound behind him
local bx,by,s=104,52,2.7; local X,Y=A.P(bx,by,0); inclina(7,X,Y,function()
  local at=A.persona{x=bx,y=by,s=s,dir=196,veste='e',t=-0.5,capo='capelli',chioma='e',posa='ginocchio',d=170}
  local function laccio(h,r,d) local t={} for i=0,18 do local a=(-52+194*i/18)*pi/180; t[#t+1]={bx+r*s*cos(a),by+r*s*sin(a),h*s+2.5*sin(i*0.6)} end local p=A.tikzpath(t); A.item(d,'\\path[draw=c1,line width=5.6,line cap=round] '..p..';\\path[draw=c5,line width=3.8,line cap=round] '..p..';\\path[draw=c3,line width=3.8,dash pattern=on 1.2pt off 4pt] '..p..';') end
  for _,l in ipairs{-1,1} do A.nastro({at(-1,l*7.6,27),at(-6,l*10.5,20),at(-11.5,l*1.5,15.5)},function(u) return s*(2.5-0.8*u) end,'p',{t=1.3,d=170.5}) end; laccio(17,8,170.3); laccio(21.5,8,171); laccio(26,8.8,171.1); local k=at(-12.5,0,15); A.palla(k[1],k[2],k[3],6,'c',{t=1.6,d=172}) end)
-- the nooses run away over the ground
for i,c in ipairs{{{130,62,40},{150,84,16},{150,112,2},{118,130,2},{96,112,2},{116,98,2},{150,128,2},{128,164,2}},{{132,58,40},{160,62,10},{180,40,2},{170,8,2},{142,2,2},{148,24,2},{186,20,2}}} do local p=A.tikzpath(A.liscia(c,7)); A.item(172+i,'\\path[draw=c1,line width=5.4,line cap=round,line join=round] '..p..';\\path[draw=c5,line width=3.6,line cap=round,line join=round] '..p..';\\path[draw=c3,line width=3.6,dash pattern=on 1.2pt off 4pt,line join=round] '..p..';') end
A.flush(); A.fine()
