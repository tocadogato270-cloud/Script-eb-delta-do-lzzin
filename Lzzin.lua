local P=game:GetService("Players")
local R=game:GetService("RunService")
local U=game:GetService("UserInputService")
local T=game:GetService("TweenService")
local LP=P.LocalPlayer
local S={aim=false,auto=false,fovChk=true,wb=false,sm=0.30,tgt="Head",hInd=false,tInd=false,fv=true,fs=3.0,ft=1.5,ftr=0.0,fc=Color3.fromRGB(255,255,255),esp=false,eN=true,eH=true,eD=true,eB=true,eC=Color3.fromRGB(0,170,255),ij=false}
local ED,ID={},{}
local SETTERS={}
local C={bg=Color3.fromRGB(14,16,22),bg2=Color3.fromRGB(20,23,32),cd=Color3.fromRGB(26,30,42),cd2=Color3.fromRGB(32,37,52),ac=Color3.fromRGB(0,170,255),ac2=Color3.fromRGB(0,120,210),tx=Color3.fromRGB(235,240,250),dm=Color3.fromRGB(140,150,170),gr=Color3.fromRGB(40,200,120),rd=Color3.fromRGB(220,70,70)}
local function cr(p,r)local c=Instance.new("UICorner");c.CornerRadius=UDim.new(0,r or 8);c.Parent=p;return c end
local function st(p,c,t,tr)local s=Instance.new("UIStroke");s.Color=c or C.ac;s.Thickness=t or 1;s.Transparency=tr or 0;s.Parent=p;return s end
local function gp()local ok,h=pcall(function()return gethui()end);if ok and h then return h end;local ok2,c=pcall(function()return game:GetService("CoreGui")end);if ok2 and c then return c end;return LP:WaitForChild("PlayerGui")end
local SG=Instance.new("ScreenGui");SG.Name="LzzinEbDelta";SG.ResetOnSpawn=false;SG.IgnoreGuiInset=true;SG.DisplayOrder=999;SG.Parent=gp()
local W,H,HH=270,320,34
local Main=Instance.new("Frame");Main.Size=UDim2.new(0,W,0,H);Main.Position=UDim2.new(0.5,-W/2,0.5,-H/2);Main.BackgroundColor3=C.bg;Main.BorderSizePixel=0;Main.ClipsDescendants=true;Main.Parent=SG;cr(Main,12);st(Main,Color3.fromRGB(45,55,80),1,0.4)
local Hd=Instance.new("Frame");Hd.Size=UDim2.new(1,0,0,HH);Hd.BackgroundColor3=C.bg2;Hd.BorderSizePixel=0;Hd.Parent=Main;cr(Hd,12)
local Lg=Instance.new("Frame");Lg.Size=UDim2.new(0,18,0,18);Lg.Position=UDim2.new(0,10,0.5,-9);Lg.BackgroundColor3=C.ac;Lg.BorderSizePixel=0;Lg.Parent=Hd;cr(Lg,5)
local Lt=Instance.new("TextLabel");Lt.Size=UDim2.new(1,0,1,0);Lt.BackgroundTransparency=1;Lt.Text="L";Lt.TextColor3=Color3.new(0,0,0);Lt.Font=Enum.Font.GothamBlack;Lt.TextSize=10;Lt.Parent=Lg
local Ttl=Instance.new("TextLabel");Ttl.Size=UDim2.new(0,150,1,0);Ttl.Position=UDim2.new(0,34,0,0);Ttl.BackgroundTransparency=1;Ttl.Text="Lzzin/Eb do delta";Ttl.TextColor3=C.tx;Ttl.Font=Enum.Font.GothamBold;Ttl.TextSize=11;Ttl.TextXAlignment=Enum.TextXAlignment.Left;Ttl.Parent=Hd
local Mn=Instance.new("TextButton");Mn.Size=UDim2.new(0,22,0,22);Mn.Position=UDim2.new(1,-54,0.5,-11);Mn.BackgroundColor3=C.cd;Mn.BorderSizePixel=0;Mn.Text="−";Mn.TextColor3=C.tx;Mn.Font=Enum.Font.GothamBold;Mn.TextSize=14;Mn.Parent=Hd;cr(Mn,6)
local Cl=Instance.new("TextButton");Cl.Size=UDim2.new(0,22,0,22);Cl.Position=UDim2.new(1,-28,0.5,-11);Cl.BackgroundColor3=C.cd;Cl.BorderSizePixel=0;Cl.Text="×";Cl.TextColor3=C.rd;Cl.Font=Enum.Font.GothamBold;Cl.TextSize=14;Cl.Parent=Hd;cr(Cl,6)
local Pl=Instance.new("TextButton");Pl.Size=UDim2.new(0,42,0,26);Pl.Position=UDim2.new(0,12,0.5,-13);Pl.BackgroundColor3=C.bg2;Pl.BorderSizePixel=0;Pl.Text="Lz";Pl.TextColor3=C.ac;Pl.Font=Enum.Font.GothamBlack;Pl.TextSize=11;Pl.Visible=false;Pl.Parent=SG;cr(Pl,13);st(Pl,C.ac,1.2,0.3)
local function drg(o,h,isMain)
 local d,s,p0=false,nil,nil
 h.InputBegan:Connect(function(i)
  if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then
   if isMain then
    local x=i.Position;local ma,ms=Mn.AbsolutePosition,Mn.AbsoluteSize;local ca,cs=Cl.AbsolutePosition,Cl.AbsoluteSize
    if(x.X>=ma.X and x.X<=ma.X+ms.X and x.Y>=ma.Y and x.Y<=ma.Y+ms.Y)or(x.X>=ca.X and x.X<=ca.X+cs.X and x.Y>=ca.Y and x.Y<=ca.Y+cs.Y)then return end
   end
   d=true;s=i.Position;p0=o.Position
   i.Changed:Connect(function()if i.UserInputState==Enum.UserInputState.End then d=false end end)
  end
 end)
 U.InputChanged:Connect(function(i)if d and(i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseMovement)then local dd=i.Position-s;o.Position=UDim2.new(p0.X.Scale,p0.X.Offset+dd.X,p0.Y.Scale,p0.Y.Offset+dd.Y)end end)
end
drg(Main,Hd,true);drg(Pl,Pl,false)local Sd=Instance.new("Frame");Sd.Size=UDim2.new(0,64,1,-HH-10);Sd.Position=UDim2.new(0,8,0,HH+5);Sd.BackgroundColor3=C.bg2;Sd.BorderSizePixel=0;Sd.Parent=Main;cr(Sd,10)
local Ct=Instance.new("Frame");Ct.Size=UDim2.new(1,-82,1,-HH-10);Ct.Position=UDim2.new(0,74,0,HH+5);Ct.BackgroundColor3=C.cd;Ct.BorderSizePixel=0;Ct.ClipsDescendants=true;Ct.Parent=Main;cr(Ct,10)
local Pt=Instance.new("TextLabel");Pt.Size=UDim2.new(1,-16,0,20);Pt.Position=UDim2.new(0,8,0,5);Pt.BackgroundTransparency=1;Pt.Text="AIM";Pt.TextColor3=C.tx;Pt.Font=Enum.Font.GothamBold;Pt.TextSize=10;Pt.TextXAlignment=Enum.TextXAlignment.Left;Pt.Parent=Ct
local sb,pg,cp={},{},nil
local function sw(n)
 if cp==n then return end
 for k,v in pairs(pg)do if k~=n then v.Visible=false end end
 local sc=pg[n]
 if sc then sc.Visible=true;sc.Position=UDim2.new(0,12,0,26);T:Create(sc,TweenInfo.new(0.16,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Position=UDim2.new(0,6,0,26)}):Play()end
 for k,b in pairs(sb)do if k==n then b.BackgroundColor3=C.cd2;b.TextColor3=C.ac;st(b,C.ac,1,0.5)else b.BackgroundColor3=C.bg2;b.TextColor3=C.dm;st(b,Color3.fromRGB(40,46,62),1,0.7)end end
 Pt.Text=n;cp=n
end
local function mksd(n,l,o)
 local b=Instance.new("TextButton");b.Size=UDim2.new(1,-10,0,26);b.Position=UDim2.new(0,5,0,5+(o-1)*30);b.BackgroundColor3=C.bg2;b.BorderSizePixel=0;b.Text=l;b.TextColor3=C.dm;b.Font=Enum.Font.GothamBold;b.TextSize=8;b.Parent=Sd;cr(b,6);st(b,Color3.fromRGB(40,46,62),1,0.7);sb[n]=b
 local sc=Instance.new("ScrollingFrame");sc.Size=UDim2.new(1,-12,1,-30);sc.Position=UDim2.new(0,6,0,26);sc.BackgroundTransparency=1;sc.BorderSizePixel=0;sc.ScrollBarThickness=2;sc.ScrollBarImageColor3=C.ac;sc.CanvasSize=UDim2.new(0,0,0,0);sc.AutomaticCanvasSize=Enum.AutomaticSize.Y;sc.ScrollingEnabled=true;sc.ScrollingDirection=Enum.ScrollingDirection.Y;sc.Active=true;sc.ElasticBehavior=Enum.ElasticBehavior.Never;sc.Visible=false;sc.Parent=Ct
 local ll=Instance.new("UIListLayout");ll.Padding=UDim.new(0,4);ll.SortOrder=Enum.SortOrder.LayoutOrder;ll.Parent=sc
 local pd=Instance.new("UIPadding");pd.PaddingBottom=UDim.new(0,8);pd.Parent=sc
 pg[n]=sc;b.MouseButton1Click:Connect(function()sw(n)end);return sc
end
local AP=mksd("Aim","AIM",1)
local EP=mksd("ESP","ESP",2)
local MP=mksd("Mov","MOV",3)
local VP=mksd("Visual","VISUAL",4)
local function card(par,l,h,isBtn)
 local c=Instance.new(isBtn and "TextButton" or "Frame");c.Size=UDim2.new(1,-2,0,h or 28);c.BackgroundColor3=C.cd2;c.BorderSizePixel=0;c.Text="";c.AutoButtonColor=false;c.Parent=par;cr(c,8)
 local lb=Instance.new("TextLabel");lb.Size=UDim2.new(1,-60,1,0);lb.Position=UDim2.new(0,8,0,0);lb.BackgroundTransparency=1;lb.Text=l;lb.TextColor3=C.tx;lb.Font=Enum.Font.Gotham;lb.TextSize=8;lb.TextXAlignment=Enum.TextXAlignment.Left;lb.Parent=c
 return c
end
local function tog(par,l,init,cb)
 local c=card(par,l,28,true);local v=init
 local tr=Instance.new("Frame");tr.Size=UDim2.new(0,34,0,16);tr.Position=UDim2.new(1,-42,0.5,-8);tr.BackgroundColor3=v and C.gr or Color3.fromRGB(60,66,84);tr.BorderSizePixel=0;tr.Parent=c;cr(tr,8)
 local k=Instance.new("Frame");k.Size=UDim2.new(0,12,0,12);k.Position=v and UDim2.new(1,-14,0.5,-6)or UDim2.new(0,2,0.5,-6);k.BackgroundColor3=Color3.new(1,1,1);k.BorderSizePixel=0;k.Parent=tr;cr(k,6)
 local sl=Instance.new("TextLabel");sl.Size=UDim2.new(0,24,0,12);sl.Position=UDim2.new(1,-68,0.5,-6);sl.BackgroundTransparency=1;sl.Text=v and "ON"or"OFF";sl.TextColor3=v and C.gr or C.dm;sl.Font=Enum.Font.GothamBold;sl.TextSize=7;sl.Parent=c
 local function set(nv)
  v=nv;tr.BackgroundColor3=v and C.gr or Color3.fromRGB(60,66,84);sl.Text=v and "ON"or"OFF";sl.TextColor3=v and C.gr or C.dm
  T:Create(k,TweenInfo.new(0.15),{Position=v and UDim2.new(1,-14,0.5,-6)or UDim2.new(0,2,0.5,-6)}):Play()
  if cb then cb(v)end
 end
 table.insert(SETTERS,function(f)set(f)end)
 c.MouseButton1Click:Connect(function()set(not v)end);return c
end
local function sld(par,l,mn,mx,sp,init,dec,cb)
 local c=card(par,l,38,false)
 local vl=Instance.new("TextLabel");vl.Size=UDim2.new(0,36,0,12);vl.Position=UDim2.new(1,-42,0,3);vl.BackgroundTransparency=1;vl.Text=string.format("%."..(dec or 1).."f",init);vl.TextColor3=C.ac;vl.Font=Enum.Font.GothamBold;vl.TextSize=8;vl.TextXAlignment=Enum.TextXAlignment.Right;vl.Parent=c
 local tr=Instance.new("Frame");tr.Size=UDim2.new(1,-16,0,4);tr.Position=UDim2.new(0,8,0,24);tr.BackgroundColor3=Color3.fromRGB(50,56,74);tr.BorderSizePixel=0;tr.Parent=c;cr(tr,2)
 local f=Instance.new("Frame");f.Size=UDim2.new((init-mn)/(mx-mn),0,1,0);f.BackgroundColor3=C.ac;f.BorderSizePixel=0;f.Parent=tr;cr(f,2)
 local hd=Instance.new("Frame");hd.Size=UDim2.new(0,10,0,10);hd.Position=UDim2.new((init-mn)/(mx-mn),-5,0.5,-5);hd.BackgroundColor3=Color3.new(1,1,1);hd.BorderSizePixel=0;hd.Parent=tr;cr(hd,5)
 local cv,dr=init,false
 local function up(i)
  local a=tr.AbsolutePosition;local sz=tr.AbsoluteSize;local rx=math.clamp((i.Position.X-a.X)/sz.X,0,1);local raw=mn+rx*(mx-mn);local val=math.floor(raw/sp+0.5)*sp;val=math.clamp(val,mn,mx)
  if dec and dec>=2 then val=math.floor(val*100+0.5)/100 else val=math.floor(val*10+0.5)/10 end
  if val~=cv then cv=val;local pc=(val-mn)/(mx-mn);f.Size=UDim2.new(pc,0,1,0);hd.Position=UDim2.new(pc,-5,0.5,-5);vl.Text=string.format("%."..(dec or 1).."f",val);if cb then cb(val)end end
 end
 tr.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then dr=true;up(i)end end)
 U.InputChanged:Connect(function(i)if dr and(i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseMovement)then up(i)end end)
 U.InputEnded:Connect(function(i)if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then dr=false end end)
 return c
end
local function col(par,l,cols,idx0,cb)
 local c=card(par,l,28,false);local idx=idx0 or 1
 local b=Instance.new("TextButton");b.Size=UDim2.new(0,50,0,16);b.Position=UDim2.new(1,-58,0.5,-8);b.BackgroundColor3=cols[idx].color;b.BorderSizePixel=0;b.Text=cols[idx].name;b.TextColor3=Color3.new(0,0,0);b.Font=Enum.Font.GothamBold;b.TextSize=7;b.Parent=c;cr(b,8)
 b.MouseButton1Click:Connect(function()idx=idx%#cols+1;b.BackgroundColor3=cols[idx].color;b.Text=cols[idx].name;if cb then cb(cols[idx].color)end end);return c
end
tog(AP,"Aimbot ON/OFF",false,function(v)S.aim=v end)
tog(AP,"Auto Fire",false,function(v)S.auto=v end)
tog(AP,"Verificar FOV",true,function(v)S.fovChk=v end)
tog(AP,"Atravessar Paredes",false,function(v)S.wb=v end)
sld(AP,"Suavidade",0.05,0.95,0.05,0.30,2,function(v)S.sm=v end)
local ac=card(AP,"Parte Alvo",28,false)
local ab=Instance.new("TextButton");ab.Size=UDim2.new(0,50,0,16);ab.Position=UDim2.new(1,-58,0.5,-8);ab.BackgroundColor3=C.ac2;ab.BorderSizePixel=0;ab.Text="CABEÇA";ab.TextColor3=Color3.new(1,1,1);ab.Font=Enum.Font.GothamBold;ab.TextSize=7;ab.Parent=ac;cr(ab,8)
ab.MouseButton1Click:Connect(function()if S.tgt=="Head"then S.tgt="Torso";ab.Text="TRONCO"else S.tgt="Head";ab.Text="CABEÇA"end end)
tog(AP,"Indicador Cabeça",false,function(v)S.hInd=v end)
tog(AP,"Indicador Tronco",false,function(v)S.tInd=v end)
tog(AP,"Círculo FOV",true,function(v)S.fv=v end)
sld(AP,"Tam. FOV (1-10)",1.0,10.0,0.1,3.0,1,function(v)S.fs=v end)
sld(AP,"Espessura FOV",1,5,0.5,1.5,1,function(v)S.ft=v end)
tog(EP,"ESP ON/OFF",false,function(v)S.esp=v end)
tog(EP,"Mostrar Nome",true,function(v)S.eN=v end)
tog(EP,"Mostrar Vida",true,function(v)S.eH=v end)
tog(EP,"Mostrar Distância",true,function(v)S.eD=v end)
tog(EP,"Mostrar Caixa",true,function(v)S.eB=v end)
col(EP,"Cor do ESP",{{name="Azul",color=Color3.fromRGB(0,170,255)},{name="Verde",color=Color3.fromRGB(0,255,100)},{name="Vermelho",color=Color3.fromRGB(255,60,60)},{name="Amarelo",color=Color3.fromRGB(255,220,0)},{name="Roxo",color=Color3.fromRGB(180,80,255)}},1,function(c)S.eC=c end)
tog(MP,"Infinite Jump",false,function(v)S.ij=v end)
local pc=card(MP,"Pânico (Desliga)",28,false)
local pb=Instance.new("TextButton");pb.Size=UDim2.new(0,44,0,16);pb.Position=UDim2.new(1,-52,0.5,-8);pb.BackgroundColor3=C.rd;pb.BorderSizePixel=0;pb.Text="OFF";pb.TextColor3=Color3.new(1,1,1);pb.Font=Enum.Font.GothamBold;pb.TextSize=7;pb.Parent=pc;cr(pb,8)
pb.MouseButton1Click:Connect(function()
 for _,f in ipairs(SETTERS)do f(false)end
 S.aim=false;S.auto=false;S.wb=false;S.fv=false
 for p,d in pairs(ED)do if d.bb then d.bb:Destroy()end;if d.box then d.box:Destroy()end;ED[p]=nil end
 for p,d in pairs(ID)do if d.h then d.h:Destroy()end;if d.t then d.t:Destroy()end;ID[p]=nil end
 pb.Text="OK!";task.wait(0.6);pb.Text="OFF"
end)
tog(VP,"Círculo FOV",true,function(v)S.fv=v end)
sld(VP,"Tamanho (1-10)",1.0,10.0,0.1,3.0,1,function(v)S.fs=v end)
sld(VP,"Espessura",1,5,0.5,1.5,1,function(v)S.ft=v end)
sld(VP,"Transparência",0.0,0.9,0.1,0.0,1,function(v)S.ftr=v end)
col(VP,"Cor do FOV",{{name="Branco",color=Color3.fromRGB(255,255,255)},{name="Azul",color=Color3.fromRGB(0,170,255)},{name="Verde",color=Color3.fromRGB(0,255,100)},{name="Vermelho",color=Color3.fromRGB(255,60,60)},{name="Amarelo",color=Color3.fromRGB(255,220,0)}},1,function(c)S.fc=c end)local mn=false
local function smin(v)
 mn=v
 if v then Sd.Visible=false;Ct.Visible=false;Main.Size=UDim2.new(0,W,0,HH);Pl.Visible=true;Mn.Text="+"else Main.Size=UDim2.new(0,W,0,H);Sd.Visible=true;Ct.Visible=true;Pl.Visible=false;Mn.Text="−"end
end
Mn.MouseButton1Click:Connect(function()smin(not mn)end)
Pl.MouseButton1Click:Connect(function()if mn then smin(false)end end)
Cl.MouseButton1Click:Connect(function()
 for _,f in ipairs(SETTERS)do f(false)end
 S.aim=false;S.esp=false;S.wb=false
 for p,d in pairs(ED)do if d.bb then d.bb:Destroy()end;if d.box then d.box:Destroy()end end
 for p,d in pairs(ID)do if d.h then d.h:Destroy()end;if d.t then d.t:Destroy()end end
 SG:Destroy()
end)
local Fv=Instance.new("Frame");Fv.AnchorPoint=Vector2.new(0.5,0.5);Fv.Size=UDim2.new(0,100,0,100);Fv.Position=UDim2.new(0.5,0,0.5,0);Fv.BackgroundTransparency=1;Fv.BorderSizePixel=0;Fv.Parent=SG;cr(Fv,9999)
local Fs=Instance.new("UIStroke");Fs.Color=S.fc;Fs.Thickness=S.ft;Fs.Transparency=S.ftr;Fs.Parent=Fv
R.RenderStepped:Connect(function()
 if not Fv or not Fv.Parent then return end
 local sz=S.fs*100;Fv.Size=UDim2.new(0,sz,0,sz);Fv.Visible=S.fv;Fs.Color=S.fc;Fs.Thickness=S.ft;Fs.Transparency=S.ftr
end)
U.JumpRequest:Connect(function()
 if S.ij then local ch=LP.Character;if ch then local h=ch:FindFirstChildOfClass("Humanoid");if h then h:ChangeState(Enum.HumanoidStateType.Jumping)end end end
end)
local function isChar(part)
 if not part then return false end
 local m=part:FindFirstAncestorOfClass("Model");if m and m:FindFirstChildOfClass("Humanoid")then return true end
 local n=part.Name;return n=="Head"or n=="Torso"or n=="UpperTorso"or n=="HumanoidRootPart"
end
if hookfunction then
 local ok1,o1=pcall(function()return workspace.Raycast end)
 if ok1 and o1 then pcall(function()hookfunction(o1,function(self,org,dir,pr)
  local r=o1(self,org,dir,pr);if not S.wb or not r then return r end
  local co,cd,cnt=org,dir,0;local p=pr or RaycastParams.new();local ft=Enum.RaycastFilterType.Exclude or Enum.RaycastFilterType.Blacklist
  while r and not isChar(r.Instance)and cnt<15 do cnt=cnt+1;local ig={};for _,v in ipairs(p.FilterDescendantsInstances)do table.insert(ig,v)end;table.insert(ig,r.Instance);p.FilterDescendantsInstances=ig;p.FilterType=ft;co=r.Position;cd=cd-cd.Unit*r.Distance;if cd.Magnitude<=0.1 then break end;r=o1(self,co,cd,p)end
  return r
 end)end)end
 local ok2,o2=pcall(function()return workspace.FindPartOnRayWithIgnoreList end)
 if ok2 and o2 then pcall(function()hookfunction(o2,function(self,ray,ign,ter)
  local pt,pos,nm,mt=o2(self,ray,ign,ter);if not S.wb or not pt then return pt,pos,nm,mt end
  local ls={};for _,v in ipairs(ign)do table.insert(ls,v)end;local cnt=0;local cr2=ray
  while pt and not isChar(pt)and cnt<15 do cnt=cnt+1;table.insert(ls,pt);local d=(pos-cr2.Origin).Magnitude;local nd=cr2.Direction-cr2.Direction.Unit*d;if nd.Magnitude<=0.1 then break end;cr2=Ray.new(pos,nd);pt,pos,nm,mt=o2(self,cr2,ls,ter)end
  return pt,pos,nm,mt
 end)end)end
end
local function getPart(ch)
 if not ch then return nil end
 if S.tgt=="Head"then return ch:FindFirstChild("Head")or ch:FindFirstChild("UpperTorso")or ch:FindFirstChild("Torso")or ch:FindFirstChild("HumanoidRootPart")else return ch:FindFirstChild("UpperTorso")or ch:FindFirstChild("Torso")or ch:FindFirstChild("HumanoidRootPart")or ch:FindFirstChild("Head")end
end
R.RenderStepped:Connect(function(dt)
 if not S.aim then return end
 local cam=workspace.CurrentCamera;if not cam then return end
 local cen=Vector2.new(cam.ViewportSize.X/2,cam.ViewportSize.Y/2);local fr=S.fs*50;local bp,bd=nil,math.huge
 for _,pl in ipairs(P:GetPlayers())do
  if pl~=LP and pl.Character then
   local h=pl.Character:FindFirstChildOfClass("Humanoid");local pt=getPart(pl.Character)
   if h and h.Health>0 and pt then
    local sp,on=cam:WorldToViewportPoint(pt.Position)
    if on then local d=(Vector2.new(sp.X,sp.Y)-cen).Magnitude;if(not S.fovChk or d<=fr)and d<bd then bd=d;bp=pt end end
   end
  end
 end
 if bp then
  local tcf=CFrame.new(cam.CFrame.Position,bp.Position);local f=math.clamp((1-S.sm)*(dt*60),0,1);cam.CFrame=cam.CFrame:Lerp(tcf,f)
  if S.auto then local ch=LP.Character;local tl=ch and ch:FindFirstChildOfClass("Tool");if tl then pcall(function()tl:Activate()end)end end
 end
end)
local function mkInd(pl,pn,c)
 local ch=pl.Character;if not ch then return nil end
 local pt=ch:FindFirstChild(pn);if not pt then return nil end
 local bb=Instance.new("BillboardGui");bb.Size=UDim2.new(0,18,0,18);bb.AlwaysOnTop=true;bb.MaxDistance=1000;bb.Adornee=pt;bb.Parent=pt
 local d=Instance.new("Frame");d.Size=UDim2.new(1,0,1,0);d.BackgroundColor3=c;d.BackgroundTransparency=0.2;d.BorderSizePixel=0;d.Parent=bb;cr(d,9999);st(d,Color3.new(1,1,1),1.2,0)
 return bb
end
local ia=0
R.RenderStepped:Connect(function(dt)
 ia=ia+dt;if ia<0.3 then return end;ia=0
 for _,pl in ipairs(P:GetPlayers())do
  if pl~=LP then
   local d=ID[pl];if not d then d={};ID[pl]=d end
   if S.hInd then if not d.h or not d.h.Parent then d.h=mkInd(pl,"Head",Color3.fromRGB(255,60,60))end elseif d.h then d.h:Destroy();d.h=nil end
   if S.tInd then if not d.t or not d.t.Parent then d.t=mkInd(pl,"UpperTorso",Color3.fromRGB(0,170,255))or mkInd(pl,"Torso",Color3.fromRGB(0,170,255))end elseif d.t then d.t:Destroy();d.t=nil end
  end
 end
end)
local EF=Instance.new("Folder");EF.Name="LzzinESP";EF.Parent=workspace
local function mkE(pl)
 if pl==LP or ED[pl]then return end
 local d={}
 local bb=Instance.new("BillboardGui");bb.Size=UDim2.new(0,140,0,52);bb.StudsOffset=Vector3.new(0,3,0);bb.AlwaysOnTop=true;bb.MaxDistance=1000;bb.Parent=EF;d.bb=bb
 local nl=Instance.new("TextLabel");nl.Size=UDim2.new(1,0,0,15);nl.BackgroundTransparency=1;nl.Text=pl.Name;nl.TextColor3=S.eC;nl.Font=Enum.Font.GothamBold;nl.TextSize=10;nl.TextStrokeTransparency=0.5;nl.Parent=bb;d.nl=nl
 local hb=Instance.new("Frame");hb.Size=UDim2.new(0,70,0,5);hb.Position=UDim2.new(0.5,-35,0,18);hb.BackgroundColor3=Color3.fromRGB(40,40,40);hb.BorderSizePixel=0;hb.Parent=bb;cr(hb,2);d.hb=hb
 local hf=Instance.new("Frame");hf.Size=UDim2.new(1,0,1,0);hf.BackgroundColor3=C.gr;hf.BorderSizePixel=0;hf.Parent=hb;cr(hf,2);d.hf=hf
 local dl=Instance.new("TextLabel");dl.Size=UDim2.new(1,0,0,13);dl.Position=UDim2.new(0,0,0,25);dl.BackgroundTransparency=1;dl.Text="";dl.TextColor3=Color3.new(1,1,1);dl.Font=Enum.Font.Gotham;dl.TextSize=9;dl.TextStrokeTransparency=0.5;dl.Parent=bb;d.dl=dl
 local bx=Instance.new("Highlight");bx.FillTransparency=1;bx.OutlineColor=S.eC;bx.OutlineSize=2;bx.Parent=EF;d.box=bx
 ED[pl]=d
end
local function rmE(pl)
 local d=ED[pl];if d then if d.bb then d.bb:Destroy()end;if d.box then d.box:Destroy()end;ED[pl]=nil end
end
for _,v in ipairs(P:GetPlayers())do mkE(v)end
P.PlayerAdded:Connect(mkE)
P.PlayerRemoving:Connect(function(pl)
 rmE(pl);local d=ID[pl];if d then if d.h then d.h:Destroy()end;if d.t then d.t:Destroy()end;ID[pl]=nil end
end)
local ea=0
R.RenderStepped:Connect(function(dt)
 if not S.esp then if next(ED)then for p,_ in pairs(ED)do rmE(p)end end;return end
 ea=ea+dt;if ea<0.2 then return end;ea=0
 local mc=LP.Character;local mp=mc and mc:FindFirstChild("HumanoidRootPart")and mc.HumanoidRootPart.Position or Vector3.zero
 for pl,d in pairs(ED)do
  local ch=pl.Character;local hrp=ch and ch:FindFirstChild("HumanoidRootPart");local h=ch and ch:FindFirstChildOfClass("Humanoid")
  if ch and hrp and h and h.Health>0 then
   d.bb.Adornee=hrp;d.box.Adornee=ch;d.box.OutlineColor=S.eC;d.nl.Visible=S.eN;d.nl.TextColor3=S.eC;d.hb.Visible=S.eH;d.hf.Size=UDim2.new(math.clamp(h.Health/h.MaxHealth,0,1),0,1,0);d.dl.Visible=S.eD;d.dl.Text=string.format("%dm",math.floor((hrp.Position-mp).Magnitude));d.box.Enabled=S.eB
  else d.bb.Adornee=nil;d.box.Adornee=nil end
 end
end)
sw("Aim")
