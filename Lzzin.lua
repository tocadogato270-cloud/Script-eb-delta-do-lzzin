-- Lzzin/Eb do delta — versão corrigida e compacta
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Tween = game:GetService("TweenService")
local LP = Players.LocalPlayer

local S = {
    headInd=false, torsoInd=false, target="Head",
    fovVis=true, fovSize=3.0, fovThick=1.5,
    fovCol=Color3.fromRGB(255,255,255), fovTrans=0,
    espOn=false, espName=true, espHp=true, espDist=true, espBox=true,
    espCol=Color3.fromRGB(0,170,255), infJump=false
}
local espData = {}  -- declarado ANTES de qualquer uso

local T = {
    bg=Color3.fromRGB(14,16,22), bg2=Color3.fromRGB(20,23,32),
    card=Color3.fromRGB(26,30,42), card2=Color3.fromRGB(32,37,52),
    acc=Color3.fromRGB(0,170,255), acc2=Color3.fromRGB(0,120,210),
    txt=Color3.fromRGB(235,240,250), dim=Color3.fromRGB(140,150,170),
    grn=Color3.fromRGB(40,200,120), red=Color3.fromRGB(220,70,70)
}

local function crn(p,r) local c=Instance.new("UICorner"); c.CornerRadius=UDim.new(0,r or 10); c.Parent=p; return c end
local function str(p,c,t,tr) local s=Instance.new("UIStroke"); s.Color=c or T.acc; s.Thickness=t or 1; s.Transparency=tr or 0; s.Parent=p; return s end
local function gp() local ok,h=pcall(function() return gethui() end); if ok and h then return h end; local ok2,c=pcall(function() return game:GetService("CoreGui") end); if ok2 and c then return c end; return LP:WaitForChild("PlayerGui") end

local SG = Instance.new("ScreenGui")
SG.Name="LzzinEbDelta"; SG.ResetOnSpawn=false; SG.IgnoreGuiInset=true; SG.DisplayOrder=999
SG.Parent=gp()

local W,H,HH = 320,390,42
local Main = Instance.new("Frame")
Main.Size=UDim2.new(0,W,0,H); Main.Position=UDim2.new(0.5,-W/2,0.5,-H/2)
Main.BackgroundColor3=T.bg; Main.BorderSizePixel=0; Main.ClipsDescendants=true; Main.Parent=SG
crn(Main,16); str(Main,Color3.fromRGB(45,55,80),1,0.4)

local Header = Instance.new("Frame")
Header.Size=UDim2.new(1,0,0,HH); Header.BackgroundColor3=T.bg2; Header.BorderSizePixel=0; Header.Parent=Main
crn(Header,16)

local Logo=Instance.new("Frame"); Logo.Size=UDim2.new(0,24,0,24); Logo.Position=UDim2.new(0,12,0.5,-12); Logo.BackgroundColor3=T.acc; Logo.BorderSizePixel=0; Logo.Parent=Header; crn(Logo,6)
local LogoT=Instance.new("TextLabel"); LogoT.Size=UDim2.new(1,0,1,0); LogoT.BackgroundTransparency=1; LogoT.Text="L"; LogoT.TextColor3=Color3.new(0,0,0); LogoT.Font=Enum.Font.GothamBlack; LogoT.TextSize=13; LogoT.Parent=Logo

local Title=Instance.new("TextLabel"); Title.Size=UDim2.new(0,170,1,0); Title.Position=UDim2.new(0,44,0,0); Title.BackgroundTransparency=1; Title.Text="Lzzin/Eb do delta"; Title.TextColor3=T.txt; Title.Font=Enum.Font.GothamBold; Title.TextSize=13; Title.TextXAlignment=Enum.TextXAlignment.Left; Title.Parent=Header

local MinBtn=Instance.new("TextButton"); MinBtn.Size=UDim2.new(0,26,0,26); MinBtn.Position=UDim2.new(1,-66,0.5,-13); MinBtn.BackgroundColor3=T.card; MinBtn.BorderSizePixel=0; MinBtn.Text="−"; MinBtn.TextColor3=T.txt; MinBtn.Font=Enum.Font.GothamBold; MinBtn.TextSize=16; MinBtn.Parent=Header; crn(MinBtn,7)

local CloseBtn=Instance.new("TextButton"); CloseBtn.Size=UDim2.new(0,26,0,26); CloseBtn.Position=UDim2.new(1,-34,0.5,-13); CloseBtn.BackgroundColor3=T.card; CloseBtn.BorderSizePixel=0; CloseBtn.Text="×"; CloseBtn.TextColor3=T.red; CloseBtn.Font=Enum.Font.GothamBold; CloseBtn.TextSize=16; CloseBtn.Parent=Header; crn(CloseBtn,7)

local Pill=Instance.new("TextButton"); Pill.Size=UDim2.new(0,54,0,32); Pill.Position=UDim2.new(0,16,0.5,-16); Pill.BackgroundColor3=T.bg2; Pill.BorderSizePixel=0; Pill.Text="Lz"; Pill.TextColor3=T.acc; Pill.Font=Enum.Font.GothamBlack; Pill.TextSize=13; Pill.Visible=false; Pill.Parent=SG; crn(Pill,16); str(Pill,T.acc,1.2,0.3)

-- arrastar janela
do
    local d,s,o=false,nil,nil
    Header.InputBegan:Connect(function(i)
        if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then
            local p=i.Position; local ma,ms=MinBtn.AbsolutePosition,MinBtn.AbsoluteSize; local ca,cs=CloseBtn.AbsolutePosition,CloseBtn.AbsoluteSize
            local onM=p.X>=ma.X and p.X<=ma.X+ms.X and p.Y>=ma.Y and p.Y<=ma.Y+ms.Y
            local onC=p.X>=ca.X and p.X<=ca.X+cs.X and p.Y>=ca.Y and p.Y<=ca.Y+cs.Y
            if not onM and not onC then d=true; s=i.Position; o=Main.Position; i.Changed:Connect(function() if i.UserInputState==Enum.UserInputState.End then d=false end end) end
        end
    end)
    UIS.InputChanged:Connect(function(i) if d and (i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseMovement) then local dd=i.Position-s; Main.Position=UDim2.new(o.X.Scale,o.X.Offset+dd.X,o.Y.Scale,o.Y.Offset+dd.Y) end end)
end

-- arrastar pill
do
    local d,s,o=false,nil,nil
    Pill.InputBegan:Connect(function(i)
        if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then d=true; s=i.Position; o=Pill.Position; i.Changed:Connect(function() if i.UserInputState==Enum.UserInputState.End then d=false end end) end
    end)
    UIS.InputChanged:Connect(function(i) if d and (i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseMovement) then local dd=i.Position-s; Pill.Position=UDim2.new(o.X.Scale,o.X.Offset+dd.X,o.Y.Scale,o.Y.Offset+dd.Y) end end)
end

local Side=Instance.new("Frame"); Side.Size=UDim2.new(0,78,1,-HH-12); Side.Position=UDim2.new(0,10,0,HH+6); Side.BackgroundColor3=T.bg2; Side.BorderSizePixel=0; Side.Parent=Main; crn(Side,12)
local Content=Instance.new("Frame"); Content.Size=UDim2.new(1,-98,1,-HH-12); Content.Position=UDim2.new(0,88,0,HH+6); Content.BackgroundColor3=T.card; Content.BorderSizePixel=0; Content.ClipsDescendants=true; Content.Parent=Main; crn(Content,12)

local PageTitle=Instance.new("TextLabel"); PageTitle.Size=UDim2.new(1,-24,0,26); PageTitle.Position=UDim2.new(0,12,0,8); PageTitle.BackgroundTransparency=1; PageTitle.Text="AIM"; PageTitle.TextColor3=T.txt; PageTitle.Font=Enum.Font.GothamBold; PageTitle.TextSize=13; PageTitle.TextXAlignment=Enum.TextXAlignment.Left; PageTitle.Parent=Content

local sideBtns, pages, cur = {}, {}, nil
local function switchPage(name)
    if cur==name then return end
    for _,p in pairs(pages) do p.Visible=false end
    if pages[name] then pages[name].Visible=true end
    for n,b in pairs(sideBtns) do
        if n==name then b.BackgroundColor3=T.card2; b.TextColor3=T.acc; str(b,T.acc,1,0.5)
        else b.BackgroundColor3=T.bg2; b.TextColor3=T.dim; str(b,Color3.fromRGB(40,46,62),1,0.7) end
    end
    PageTitle.Text=name; cur=name
end
local function mkSide(name,label,order)
    local b=Instance.new("TextButton"); b.Size=UDim2.new(1,-14,0,32); b.Position=UDim2.new(0,7,0,7+(order-1)*38); b.BackgroundColor3=T.bg2; b.BorderSizePixel=0; b.Text=label; b.TextColor3=T.dim; b.Font=Enum.Font.GothamBold; b.TextSize=10; b.Parent=Side; crn(b,8); str(b,Color3.fromRGB(40,46,62),1,0.7); sideBtns[name]=b
    local page=Instance.new("Frame"); page.Size=UDim2.new(1,-16,1,-44); page.Position=UDim2.new(0,8,0,36); page.BackgroundTransparency=1; page.Visible=false; page.Parent=Content
    local l=Instance.new("UIListLayout"); l.Padding=UDim.new(0,8); l.SortOrder=Enum.SortOrder.LayoutOrder; l.Parent=page
    pages[name]=page; b.MouseButton1Click:Connect(function() switchPage(name) end); return page
end
local AimP=mkSide("Aim","AIM",1)
local EspP=mkSide("ESP","ESP",2)
local MovP=mkSide("Mov","MOV",3)
local VisP=mkSide("Visual","VISUAL",4)

local function mkCard(parent,label,h)
    local c=Instance.new("Frame"); c.Size=UDim2.new(1,-4,0,h or 46); c.BackgroundColor3=T.card2; c.BorderSizePixel=0; c.Parent=parent; crn(c,10)
    local l=Instance.new("TextLabel"); l.Size=UDim2.new(1,-80,1,0); l.Position=UDim2.new(0,12,0,0); l.BackgroundTransparency=1; l.Text=label; l.TextColor3=T.txt; l.Font=Enum.Font.Gotham; l.TextSize=11; l.TextXAlignment=Enum.TextXAlignment.Left; l.Parent=c
    return c
end

local function mktoggle(parent,label,init,cb)
    local c=mkCard(parent,label,40); local st=init or false
    local tr=Instance.new("Frame"); tr.Size=UDim2.new(0,44,0,22); tr.Position=UDim2.new(1,-56,0.5,-11); tr.BackgroundColor3=st and T.grn or Color3.fromRGB(60,66,84); tr.BorderSizePixel=0; tr.Parent=c; crn(tr,11)
    local k=Instance.new("Frame"); k.Size=UDim2.new(0,16,0,16); k.Position=st and UDim2.new(1,-18,0.5,-8) or UDim2.new(0,3,0.5,-8); k.BackgroundColor3=Color3.new(1,1,1); k.BorderSizePixel=0; k.Parent=tr; crn(k,8)
    local sl=Instance.new("TextLabel"); sl.Size=UDim2.new(0,42,0,16); sl.Position=UDim2.new(1,-104,0.5,-8); sl.BackgroundTransparency=1; sl.Text=st and "ON" or "OFF"; sl.TextColor3=st and T.grn or T.dim; sl.Font=Enum.Font.GothamBold; sl.TextSize=9; sl.Parent=c
    local function tg() st=not st; tr.BackgroundColor3=st and T.grn or Color3.fromRGB(60,66,84); sl.Text=st and "ON" or "OFF"; sl.TextColor3=st and T.grn or T.dim; Tween:Create(k,TweenInfo.new(0.15),{Position=st and UDim2.new(1,-18,0.5,-8) or UDim2.new(0,3,0.5,-8)}):Play(); if cb then cb(st) end end
    tr.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then tg() end end)
    c.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then tg() end end)
    return c
end

local function mkslider(parent,label,min,max,step,init,cb)
    local c=mkCard(parent,label,52)
    local vl=Instance.new("TextLabel"); vl.Size=UDim2.new(0,44,0,16); vl.Position=UDim2.new(1,-54,0,6); vl.BackgroundTransparency=1; vl.Text=string.format("%.1f",init); vl.TextColor3=T.acc; vl.Font=Enum.Font.GothamBold; vl.TextSize=10; vl.TextXAlignment=Enum.TextXAlignment.Right; vl.Parent=c
    local tr=Instance.new("Frame"); tr.Size=UDim2.new(1,-24,0,5); tr.Position=UDim2.new(0,12,0,34); tr.BackgroundColor3=Color3.fromRGB(50,56,74); tr.BorderSizePixel=0; tr.Parent=c; crn(tr,3)
    local f=Instance.new("Frame"); f.Size=UDim2.new((init-min)/(max-min),0,1,0); f.BackgroundColor3=T.acc; f.BorderSizePixel=0; f.Parent=tr; crn(f,3)
    local hd=Instance.new("Frame"); hd.Size=UDim2.new(0,12,0,12); hd.Position=UDim2.new((init-min)/(max-min),-6,0.5,-6); hd.BackgroundColor3=Color3.new(1,1,1); hd.BorderSizePixel=0; hd.Parent=tr; crn(hd,6)
    local cv=init; local dr=false
    local function upd(i)
        local a=tr.AbsolutePosition; local sz=tr.AbsoluteSize
        local rx=math.clamp((i.Position.X-a.X)/sz.X,0,1)
        local raw=min+rx*(max-min)
        local st=math.floor(raw/step+0.5)*step; st=math.clamp(st,min,max); st=math.floor(st*10+0.5)/10
        if st~=cv then cv=st; local pc=(st-min)/(max-min); f.Size=UDim2.new(pc,0,1,0); hd.Position=UDim2.new(pc,-6,0.5,-6); vl.Text=string.format("%.1f",st); if cb then cb(st) end end
    end
    tr.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then dr=true; upd(i) end end)
    UIS.InputChanged:Connect(function(i) if dr and (i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseMovement) then upd(i) end end)
    UIS.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then dr=false end end)
    return c
end

local function mkColor(parent,label,cols,idx0,cb)
    local c=mkCard(parent,label,40); local idx=idx0 or 1
    local b=Instance.new("TextButton"); b.Size=UDim2.new(0,66,0,24); b.Position=UDim2.new(1,-78,0.5,-12); b.BackgroundColor3=cols[idx].color; b.BorderSizePixel=0; b.Text=cols[idx].name; b.TextColor3=Color3.new(0,0,0); b.Font=Enum.Font.GothamBold; b.TextSize=9; b.Parent=c; crn(b,12)
    b.MouseButton1Click:Connect(function() idx=idx%#cols+1; b.BackgroundColor3=cols[idx].color; b.Text=cols[idx].name; if cb then cb(cols[idx].color) end end)
    return c
end

-- AIM
mktoggle(AimP,"Indicador na cabeça",false,function(v) S.headInd=v end)
mktoggle(AimP,"Indicador no tronco",false,function(v) S.torsoInd=v end)
do local c=mkCard(AimP,"Parte alvo",40); local b=Instance.new("TextButton"); b.Size=UDim2.new(0,66,0,24); b.Position=UDim2.new(1,-78,0.5,-12); b.BackgroundColor3=T.acc2; b.BorderSizePixel=0; b.Text="CABEÇA"; b.TextColor3=Color3.new(1,1,1); b.Font=Enum.Font.GothamBold; b.TextSize=9; b.Parent=c; crn(b,12); b.MouseButton1Click:Connect(function() if S.target=="Head" then S.target="Torso"; b.Text="TRONCO" else S.target="Head"; b.Text="CABEÇA" end end) end
mktoggle(AimP,"Círculo FOV visível",true,function(v) S.fovVis=v end)
mkslider(AimP,"Tamanho FOV",1.0,10.0,0.1,3.0,function(v) S.fovSize=v end)
mkslider(AimP,"Espessura FOV",1,5,0.5,1.5,function(v) S.fovThick=v end)

-- ESP
mktoggle(EspP,"ESP ON/OFF",false,function(v) S.espOn=v end)
mktoggle(EspP,"Mostrar nome",true,function(v) S.espName=v end)
mktoggle(EspP,"Mostrar vida",true,function(v) S.espHp=v end)
mktoggle(EspP,"Mostrar distância",true,function(v) S.espDist=v end)
mktoggle(EspP,"Mostrar caixa",true,function(v) S.espBox=v end)
mkColor(EspP,"Cor do ESP",{{name="Azul",color=Color3.fromRGB(0,170,255)},{name="Verde",color=Color3.fromRGB(0,255,100)},{name="Vermelho",color=Color3.fromRGB(255,60,60)},{name="Amarelo",color=Color3.fromRGB(255,220,0)},{name="Roxo",color=Color3.fromRGB(180,80,255)}},1,function(c) S.espCol=c end)

-- MOV
mktoggle(MovP,"Infinite Jump",false,function(v) S.infJump=v end)
do local c=mkCard(MovP,"Pânico (desliga tudo)",40); local b=Instance.new("TextButton"); b.Size=UDim2.new(0,56,0,24); b.Position=UDim2.new(1,-68,0.5,-12); b.BackgroundColor3=T.red; b.BorderSizePixel=0; b.Text="OFF"; b.TextColor3=Color3.new(1,1,1); b.Font=Enum.Font.GothamBold; b.TextSize=9; b.Parent=c; crn(b,12); b.MouseButton1Click:Connect(function() S.espOn=false; S.headInd=false; S.torsoInd=false; S.infJump=false; S.fovVis=false; for p,_ in pairs(espData) do if espData[p].bb then espData[p].bb:Destroy() end; if espData[p].box then espData[p].box:Destroy() end; espData[p]=nil end; b.Text="OK!"; task.wait(0.6); b.Text="OFF" end) end

-- VISUAL
mktoggle(VisP,"Círculo FOV visível",true,function(v) S.fovVis=v end)
mkslider(VisP,"Tamanho",1.0,10.0,0.1,3.0,function(v) S.fovSize=v end)
mkslider(VisP,"Espessura",1,5,0.5,1.5,function(v) S.fovThick=v end)
mkslider(VisP,"Transparência",0.0,0.9,0.1,0.0,function(v) S.fovTrans=v end)
mkColor(VisP,"Cor do FOV",{{name="Branco",color=Color3.fromRGB(255,255,255)},{name="Azul",color=Color3.fromRGB(0,170,255)},{name="Verde",color=Color3.fromRGB(0,255,100)},{name="Vermelho",color=Color3.fromRGB(255,60,60)},{name="Amarelo",color=Color3.fromRGB(255,220,0)}},1,function(c) S.fovCol=c end)

-- minimizar / fechar
local minimized=false
local function setMin(v) minimized=v; if v then Side.Visible=false; Content.Visible=false; Main.Size=UDim2.new(0,W,0,HH); Pill.Visible=true; MinBtn.Text="+" else Main.Size=UDim2.new(0,W,0,H); Side.Visible=true; Content.Visible=true; Pill.Visible=false; MinBtn.Text="−" end end
MinBtn.MouseButton1Click:Connect(function() setMin(not minimized) end)
Pill.MouseButton1Click:Connect(function() if minimized then setMin(false) end end)
CloseBtn.MouseButton1Click:Connect(function() S.espOn=false; for p,_ in pairs(espData) do if espData[p].bb then espData[p].bb:Destroy() end; if espData[p].box then espData[p].box:Destroy() end end; SG:Destroy() end)

-- FOV
local Fov=Instance.new("Frame"); Fov.AnchorPoint=Vector2.new(0.5,0.5); Fov.Size=UDim2.new(0,100,0,100); Fov.Position=UDim2.new(0.5,0,0.5,0); Fov.BackgroundTransparency=1; Fov.BorderSizePixel=0; Fov.Parent=SG; crn(Fov,9999)
local FS=Instance.new("UIStroke"); FS.Color=S.fovCol; FS.Thickness=S.fovThick; FS.Transparency=S.fovTrans; FS.Parent=Fov
RunService.RenderStepped:Connect(function() if not Fov or not Fov.Parent then return end; local sz=S.fovSize*100; Fov.Size=UDim2.new(0,sz,0,sz); Fov.Visible=S.fovVis; FS.Color=S.fovCol; FS.Thickness=S.fovThick; FS.Transparency=S.fovTrans end)

-- Infinite Jump
UIS.JumpRequest:Connect(function() if S.infJump then local ch=LP.Character; if ch then local hu=ch:FindFirstChildOfClass("Humanoid"); if hu then hu:ChangeState(Enum.HumanoidStateType.Jumping) end end end end)

-- ESP
local espFolder=Instance.new("Folder"); espFolder.Name="LzzinESP"; espFolder.Parent=workspace
local function mkESP(pl)
    if pl==LP or espData[pl] then return end
    local d={}
    local bb=Instance.new("BillboardGui"); bb.Size=UDim2.new(0,160,0,60); bb.StudsOffset=Vector3.new(0,3,0); bb.AlwaysOnTop=true; bb.MaxDistance=1000; bb.Parent=espFolder; d.bb=bb
    local nl=Instance.new("TextLabel"); nl.Size=UDim2.new(1,0,0,18); nl.BackgroundTransparency=1; nl.Text=pl.Name; nl.TextColor3=S.espCol; nl.Font=Enum.Font.GothamBold; nl.TextSize=12; nl.TextStrokeTransparency=0.5; nl.Parent=bb; d.nl=nl
    local hb=Instance.new("Frame"); hb.Size=UDim2.new(0,80,0,6); hb.Position=UDim2.new(0.5,-40,0,22); hb.BackgroundColor3=Color3.fromRGB(40,40,40); hb.BorderSizePixel=0; hb.Parent=bb; crn(hb,3); d.hb=hb
    local hf=Instance.new("Frame"); hf.Size=UDim2.new(1,0,1,0); hf.BackgroundColor3=T.grn; hf.BorderSizePixel=0; hf.Parent=hb; crn(hf,3); d.hf=hf
    local dl=Instance.new("TextLabel"); dl.Size=UDim2.new(1,0,0,16); dl.Position=UDim2.new(0,0,0,32); dl.BackgroundTransparency=1; dl.Text=""; dl.TextColor3=Color3.new(1,1,1); dl.Font=Enum.Font.Gotham; dl.TextSize=11; dl.TextStrokeTransparency=0.5; dl.Parent=bb; d.dl=dl
    local bx=Instance.new("Highlight"); bx.FillTransparency=1; bx.OutlineColor=S.espCol; bx.OutlineSize=2; bx.Parent=espFolder; d.box=bx
    espData[pl]=d
end
local function rmESP(pl) local d=espData[pl]; if d then if d.bb then d.bb:Destroy() end; if d.box then d.box:Destroy() end; espData[pl]=nil end end
for _,p in ipairs(Players:GetPlayers()) do mkESP(p) end
Players.PlayerAdded:Connect(mkESP)
Players.PlayerRemoving:Connect(rmESP)

local acc=0
RunService.RenderStepped:Connect(function(dt)
    if not S.espOn then if next(espData) then for p,_ in pairs(espData) do rmESP(p) end end; return end
    acc=acc+dt; if acc<0.25 then return end; acc=0
    local mc=LP.Character; local mp=mc and mc:FindFirstChild("HumanoidRootPart") and mc.HumanoidRootPart.Position or Vector3.zero
    for pl,d in pairs(espData) do
        local ch=pl.Character; local hrp=ch and ch:FindFirstChild("HumanoidRootPart"); local hu=ch and ch:FindFirstChildOfClass("Humanoid")
        if ch and hrp and hu and hu.Health>0 then
            d.bb.Adornee=hrp; d.box.Adornee=ch; d.box.OutlineColor=S.espCol
            d.nl.Visible=S.espName; d.nl.TextColor3=S.espCol
            d.hb.Visible=S.espHp; d.hf.Size=UDim2.new(math.clamp(hu.Health/hu.MaxHealth,0,1),0,1,0)
            d.dl.Visible=S.espDist; d.dl.Text=string.format("%d m",math.floor((hrp.Position-mp).Magnitude))
            d.box.Enabled=S.espBox
        else d.bb.Adornee=nil; d.box.Adornee=nil end
    end
end)

switchPage("Aim")
