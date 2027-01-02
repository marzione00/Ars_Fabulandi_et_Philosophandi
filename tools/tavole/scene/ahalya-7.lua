-- 640 560
local A=ars; A.cx,A.cy=320,330
A.sala(176,{colonne=5,alto=96})
A.trono(-70,-70,0,2.0,'+x'); A.persona{x=-66,y=-66,z=24,s=2.3,dir=20,veste='c',t=0.9,capo='corona',posa='seduto',fascia='e',dx={12,6,30},sx={12,-7,34},d=-40}
-- the monkey has spoiled what belonged to the queen
A.scimmia{x=40,y=70,s=2.3,dir='-y',dx={10,8,26},sx={8,-7,40}}; A.ghirlanda({{70,100,0},{90,92,0},{104,110,0},{124,98,0}},3.8,'e'); A.vaso(128,40,0,1.4); A.uovo(96,64,5,10,7,7,'e',{dir=30,t=0.8})
A.persona{x=92,y=-60,s=2.5,dir='-x',veste='e',t=1,capo='tiara',chioma='e',fascia='c',dx={14,7,42},sx={10,-6,30}}
A.flush(); A.fine()
