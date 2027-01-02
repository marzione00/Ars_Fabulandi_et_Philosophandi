-- 640 640
local A=ars; local pi,cos,sin=math.pi,math.cos,math.sin; A.cx,A.cy=320,456
local function G(X,Y,z) local u,v=(X-A.cx)/0.866,(Y-A.cy+(z or 0))*2; return (u+v)/2,(v-u)/2 end
local function astro(X,Y,r) return string.format('\\path[fill=stella] (%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f) -- (%.1f,%.1f) -- cycle;',X,Y-r,X+r*0.18,Y-r*0.18,X+r,Y,X+r*0.18,Y+r*0.18,X,Y+r,X-r*0.18,Y+r*0.18,X-r,Y,X-r*0.18,Y-r*0.18) end
-- the newborn: as tall as the sky, and the mantle he wraps himself in is the sky
local s=5.5; local x,y=G(290,436); local d=x+y+100; local X,Y=A.P(x,y,0)
A.isola(200,200,{fondo=110,seme=4})
A.item(-7e5,string.format('\\begin{scope}[shift={(%.1f,%.1f)}]\\path[fill=c1,draw=ciano,line width=1.3,line join=round] (0,-262) .. controls (-46,-262) and (-70,-246) .. (-98,-252) .. controls (-160,-280) and (-214,-340) .. (-268,-408) .. controls (-284,-300) and (-262,-120) .. (-236,-16) .. controls (-160,38) and (-70,52) .. (6,50) .. controls (90,50) and (170,26) .. (216,-34) .. controls (262,-130) and (300,-280) .. (326,-408) .. controls (256,-330) and (170,-270) .. (98,-252) .. controls (70,-246) and (46,-262) .. (0,-262) -- cycle;\\path[draw=c3,line width=1] (-60,-240) .. controls (-130,-200) and (-170,-90) .. (-170,20) (-52,-210) .. controls (-90,-130) and (-104,-40) .. (-98,40) (60,-240) .. controls (140,-200) and (176,-90) .. (150,20) (52,-210) .. controls (94,-130) and (104,-40) .. (84,44) (-98,-252) .. controls (-170,-220) and (-224,-180) .. (-246,-140) (98,-252) .. controls (180,-230) and (232,-210) .. (272,-180);\\end{scope}',X,Y))
local st={} for i,q in ipairs{{-150,-210},{-206,-250},{-236,-320},{-120,-150},{-206,-120},{-150,-60},{-200,-20},{-120,-10},{150,-200},{206,-268},{262,-300},{122,-140},{190,-90},{132,-60},{180,-20},{232,-130},{-250,-200},{-84,-90},{110,0},{-60,30},{250,-230},{160,-140},{-176,-166},{-230,-60}} do local a,b=X+q[1],Y+q[2]; st[#st+1]=i%2==1 and astro(a,b,i%3==0 and 7 or 5) or string.format('\\path[fill=ciano] (%.1f,%.1f) circle (1.5);',a,b) end
A.item(-6.9e5,table.concat(st))
A.item(-6.8e5,string.format('\\path[fill=c5,draw=ciano,line width=0.9] (%.1f,%.1f) circle (17);\\path[fill=c1] (%.1f,%.1f) circle (15);',X-190,Y-196,X-183,Y-199))
A.item(-6.8e5,string.format('\\path[draw=accento,line width=0.8,opacity=0.5] (%.1f,%.1f) circle (26);\\path[fill=e5,draw=accento,line width=1] (%.1f,%.1f) circle (17);',X+216,Y-206,X+216,Y-206))
local at=A.persona{x=x,y=y,s=s,dir='+x',veste='c',t=0.3,capo='corona',d=d,tp=1.7,dx={10,3,31},sx={9,-4,27},fascia='e'}
-- the earth at his feet
for _,q in ipairs{{118,452,40,58,3},{166,486,30,40,6},{424,402,34,46,2}} do local a,b=G(q[1],q[2]); A.monte(a,b,0,q[3],q[4],{seme=q[5],n=8,neve=q[5]==3,d=d+(q[2]>420 and 50 or -50)}) end
for _,q in ipairs{{222,506,0.8},{248,520,0.6},{470,416,0.7}} do local a,b=G(q[1],q[2]); A.cedro(a,b,0,q[3]) end
A.prato(190,190,40,{seme=3,no={{-30,-30,90},{130,10,70}}})
-- the mother goes away, and he watches her
local a,b=G(500,486); for k=1,6 do local u=k/7; local p,q=390+u*96+(k%2)*5,500-u*6-(k%2)*6; A.item(-5e5,string.format('\\path[fill=p1,opacity=0.8] (%.1f,%.1f) ellipse (3.4 and 1.7);',p,q)) end
A.persona{x=a,y=b,s=1.5,dir='-y',veste='e',t=0.5,capo='velo',chioma='e',dx={5,6,24},d=900,extra=function(at) local p=at(-0.8,0,54); local s=1.5; return A.tornio(p[1],p[2],p[3],{{9.6*s,-20*s},{8.9*s,-10*s},{8*s,-2*s},{7.2*s,3.4*s},{4.6*s,7*s},{0,8.4*s}},'e',{solo=true,t=0.6}) end}
A.flush(); A.fine()
