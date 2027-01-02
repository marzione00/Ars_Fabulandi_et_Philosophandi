-- 640 590
local A=ars; local pi,cos,sin=math.pi,math.cos,math.sin; A.cx,A.cy=320,404
local function G(X,Y,z) local u,v=(X-A.cx)/0.866,(Y-A.cy+(z or 0))*2; return (u+v)/2,(v-u)/2 end
A.disco(262,262,206,{op=0.34}); A.disco(262,262,140,{op=0.45}); A.stelle(26,640,240)
A.isola(206,204,{fondo=110,seme=10})
A.prato(190,190,54,{seme=9,no={{0,40,70},{90,40,60}}})
-- the forest has taken the hermitage back
local x,y=G(520,338); A.albero(x,y,0,3.3,{storto=-5}); x,y=G(404,290); A.cedro(x,y,0,2.3); x,y=G(66,392); A.cedro(x,y,0,1.5)
-- what is left of the hut
x,y=G(150,346); local s=2.5; A.tornio(x,y,0,{{17*s,0},{17*s,13*s},{16*s,13.4*s}},'p',{t=0.4,orli={1,2},d=x+y}); A.item(x+y+1,(function() local t={} for w=0,354,10 do local u=w*pi/180; local X,Y=A.P(x+16*s*cos(u),y+16*s*sin(u),13.4*s); t[#t+1]={X,Y} end return A.pezzo(t,'p1','linea',0.8) end)())
for k=0,7 do local u=(k*45+12)*pi/180; local f=({1,1,0.45,1,0.3,0.55,1,0.7})[k+1]; A.nastro({{x+19*s*cos(u),y+19*s*sin(u),10*s},{x+19*s*cos(u)*(1-f),y+19*s*sin(u)*(1-f),(10+30*f)*s}},2.6,'e',{t=-0.6,curva=false,d=x+y+(cos(u)+sin(u))*12+4}) end
for k=0,6 do local u=(-30+k*25)*pi/180; local h=(k*7)%5; for j=0,3 do local a={x+17.4*s*cos(u+0.05*j),y+17.4*s*sin(u+0.05*j),(3+j*3.4+h*0.4)*s}; A.foglia(a,{a[1]+5*(j%2==0 and 1 or -1),a[2]-5*(j%2==0 and 1 or -1),a[3]+5},3,'c'..(3+(j+k)%2),{d=x+y+60}) end end
-- the ash rises, and is a woman
local fx,fy=G(266,470); local cx0=266
for k,r in ipairs{78,64} do A.item(-5.9e5+k,A.pezzo((function() local t={} for i=0,35 do local u=i*pi/18; local q=r*(1+0.06*sin(5*u+k)+0.03*sin(9*u)); local X,Y=A.P(fx+q*cos(u),fy+q*sin(u),0.3); t[#t+1]={X,Y} end return t end)(),({'p4','p5'})[k])) end
for k=0,8 do local h=k*31; local r=84-k*4+6*sin(k*2); local X,Y=cx0+5*sin(k*1.3),470-h; local op=0.85-0.06*k
  A.item(140,string.format('\\path[draw=grigio,line width=%.1f,line cap=round,opacity=%.2f] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f);',3.2-k*0.2,op*0.6,X-r,Y-4,X-r*0.9,Y-r*0.42,X+r*0.9,Y-r*0.52,X+r,Y-14))
  if k<2 or k>6 then A.item(460,string.format('\\path[draw=grigio,line width=%.1f,line cap=round,opacity=%.2f] (%.1f,%.1f) .. controls (%.1f,%.1f) and (%.1f,%.1f) .. (%.1f,%.1f);',3.2-k*0.2,op,X+r,Y-14,X+r*0.9,Y+r*0.30,X-r*0.9,Y+r*0.40,X-r,Y-31)) end end
local t={} for i=1,60 do local h=(i*41.9)%270; t[#t+1]=string.format('(%.1f,%.1f) circle (%.1f)',cx0-88+(i*67.3)%176,474-h,0.9+(i%3)*0.6) end A.item(141,'\\path[fill=grigio] '..table.concat(t,' ')..';')
s=3.9; local at=A.persona{x=fx,y=fy,s=s,dir=-20,veste='e',t=0.8,capo='lunghi',tp=2,fascia='c',d=300,sx={14,-3,32}}
local c=at(15.5,1,31); A.tornio(c[1],c[2],c[3],{{3,0},{9,4},{14,10},{15,14}},'c',{t=0.8,orli={1,4},d=301}); local X,Y=A.P(c[1],c[2],c[3]+14); A.item(302,string.format('\\path[fill=c5,draw=chiaro,line width=0.8] (%.1f,%.1f) ellipse (18.4 and 10.6);',X,Y))
A.nastro({at(0,6.4,38),at(7,9,30),at(14.5,4.5,31.5)},function(u) return s*(2.5-0.9*u) end,'p',{t=2,d=303})
-- Rāma bends to touch her feet; his bow lies on the grass
local function w(t) return function(u) local v=u*(#t-1); local i=math.min(#t-2,math.floor(v)); return t[i+1]+(t[i+2]-t[i+1])*(v-i) end end
local function palla(X,Y,r,m,t,d) local a,b=G(X,Y); A.palla(a,b,0,r,m,{t=t,d=d}) end
A.nastro({{382,454},{356,478},{320,486}},w{7,6,5},'p',{t=1.2,d=329})
A.nastro({{432,488},{470,496},{504,500}},w{17,15,8},'c',{t=-0.2,d=330})
A.nastro({{458,480},{440,458},{412,446},{380,450}},w{23,25,23,18},'c',{t=0.4,d=331})
A.nastro({{420,500},{454,508},{490,510}},w{15,15,8},'c',{t=0.3,d=332})
A.nastro({{454,486},{436,498},{418,500}},w{20,18,15},'c',{t=0.5,d=333})
A.item(333.5,'\\path[fill=e5,draw=linea,line width=0.7] (430,420) .. controls (446,432) and (452,454) .. (446,476) -- (438,474) .. controls (443,454) and (438,436) .. (424,424) -- cycle;')
A.nastro({{384,450},{364,458}},w{9,8},'p',{t=1.6,d=334}); palla(350,464,17.6,'p',1.8,335); palla(355,458,17.2,'e',-1.6,336)
A.item(337,'\\path[fill=e5,draw=linea,line width=0.8] (336,444) .. controls (334,458) and (340,472) .. (350,482) -- (357,478) .. controls (348,468) and (342,456) .. (344,442) -- cycle;'); palla(338,462,3.6,'c',2,338)
A.nastro({{388,462},{368,488},{324,494}},w{8,6.6,5},'p',{t=1.9,d=339})
A.nastro({{446,444},{470,456},{500,454},{528,438},{540,418}},w{2,3.6,4,3.6,2},'e',{t=0.8,d=130}); A.item(129.5,'\\path[draw=chiaro,line width=0.9] (446,444) -- (540,418);')
A.flush(); A.fine()
