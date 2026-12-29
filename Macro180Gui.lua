local P=game:GetService("Players")
local UIS=game:GetService("UserInputService")
local TS=game:GetService("TweenService")
local RS=game:GetService("RunService")
local plr=P.LocalPlayer
local cam=workspace.CurrentCamera
local pg=plr:WaitForChild("PlayerGui")
local o=pg:FindFirstChild("Macro180Gui")
if o then o:Destroy() end
if getgenv and getgenv().M_RB then pcall(function() getgenv().M_RB:Disconnect() end); getgenv().M_RB=nil end

local dS=0.04; local a=180; local mz=70; local nz=34
local tC=CFrame.Angles(0,math.rad(a),0)
local bC=CFrame.Angles(0,math.rad(-a),0)
local hold=false; local drag=false; local hideDeg=false; local aIn=nil; local mP=false; local sO=false
local isPC=false
local inputMode="toggle"
local bindKey=Enum.KeyCode.Q
local waitingBind=false
local C3=Color3.fromRGB
local U=UDim2.new
local UC=UDim.new
local C1=UC(1,0)
local V2=Vector2.new
local EF=Enum.Font.GothamBold
local EB=Enum.ApplyStrokeMode.Border

local SK={
    {"Standard",C3(100,100,105),C3(240,240,245),C3(255,255,255),C3(100,100,105),C3(255,255,255),C3(100,100,105),0.25,0.05,C3(25,25,28),C3(45,45,50)},
    {"No Cover",C3(100,100,105),C3(100,100,105),C3(255,255,255),C3(255,255,255),C3(255,255,255),C3(255,255,255),1,1,C3(0,0,0),C3(30,30,30)},
    {"Rainbow"},
    {"Red-Burgundy",C3(115,10,25),C3(235,30,45),C3(255,255,255),C3(115,10,25),C3(235,30,45),C3(115,10,25),0.2,0.05,C3(40,5,10),C3(80,10,20)},
    {"Green",C3(30,100,50),C3(50,220,100),C3(255,255,255),C3(30,100,50),C3(50,220,100),C3(30,100,50),0.2,0.05,C3(10,30,15),C3(20,60,30)},
    {"Yellow",C3(180,150,20),C3(255,230,50),C3(255,255,255),C3(180,150,20),C3(255,230,50),C3(180,150,20),0.2,0.05,C3(35,30,0),C3(80,70,10)},
    {"Blue",C3(20,60,150),C3(50,150,255),C3(255,255,255),C3(20,60,150),C3(50,150,255),C3(20,60,150),0.2,0.05,C3(5,15,35),C3(10,30,80)},
    {"Cat",C3(220,120,40),C3(255,180,100),C3(255,255,255),C3(220,120,40),C3(255,255,255),C3(220,120,40),0.15,0.05,C3(40,20,5),C3(80,50,20)},
    {"Pie",C3(180,130,70),C3(240,190,120),C3(255,255,255),C3(180,130,70),C3(200,20,40),C3(180,130,70),0.15,0.05,C3(40,30,15),C3(70,50,30)},
    {"MM2",C3(40,0,60),C3(255,0,100),C3(255,255,255),C3(255,255,255),C3(255,0,100),C3(255,255,255),0.15,0.05,C3(15,0,20),C3(40,0,60)},
    {"Pink",C3(200,80,140),C3(255,160,200),C3(255,255,255),C3(200,80,140),C3(255,160,200),C3(200,80,140),0.2,0.05,C3(40,10,25),C3(80,30,60)},
    {"Purple",C3(90,30,150),C3(180,100,255),C3(255,255,255),C3(90,30,150),C3(180,100,255),C3(90,30,150),0.2,0.05,C3(20,5,35),C3(50,15,90)}
}
local cI=1
local rC=nil

local function cr(c,p,par) local i=Instance.new(c); for k,v in pairs(p) do i[k]=v end; i.Parent=par; return i end
local sg=cr("ScreenGui",{Name="Macro180Gui",ResetOnSpawn=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},pg)

local function mkB(par,sz,ps,t,tm)
    local b=cr("TextButton",{Size=sz,Position=ps,BackgroundTransparency=1,Text="",AutoButtonColor=false},par)
    local f=cr("Frame",{Size=U(1,0,1,0),BackgroundColor3=SK[1][2],BackgroundTransparency=SK[1][8],ZIndex=1},b)
    cr("UICorner",{CornerRadius=C1},f)
    local p=math.max(3,math.round(sz.Y.Offset*0.1))
    local r=cr("Frame",{Size=U(1,-p*2,1,-p*2),Position=U(0,p,0,p),BackgroundTransparency=1,ZIndex=2},b)
    cr("UICorner",{CornerRadius=C1},r)
    local s=cr("UIStroke",{Color=SK[1][4],Thickness=math.max(2,math.round(sz.Y.Offset*0.06)),ApplyStrokeMode=EB},r)
    local l=cr("TextLabel",{Size=U(1,0,1,0),BackgroundTransparency=1,Text=t,TextColor3=SK[1][4],Font=EF,TextSize=math.max(12,math.round(sz.Y.Offset*tm)),ZIndex=3},b)
    return b,f,s,l,r
end

local b,mF,mS,mL,mR=mkB(sg,U(0,mz,0,mz),U(0.85,0,0.5,-mz/2),tostring(a).."°",0.32)
local sB,sF,sS,sL,sR=mkB(sg,U(0,nz,0,nz),U(0.85,18,0.5,-78),"⚙",0.55)
b.Visible=false; sB.Visible=false

local pan=cr("Frame",{Name="SettingsPanel",Size=U(0,380,0,330),Position=U(0.5,0,0.45,0),AnchorPoint=V2(0.5,0.5),BackgroundColor3=SK[1][10],BackgroundTransparency=0.1,Visible=false,ZIndex=5},sg)
cr("UICorner",{CornerRadius=UC(0,16)},pan)
local pSt=cr("UIStroke",{Color=SK[1][6],Thickness=1.5,ApplyStrokeMode=EB},pan)

local function mkL(txt,y)
    cr("TextLabel",{Size=U(0.45,0,0,20),Position=U(0.05,0,0,y),BackgroundTransparency=1,Text=txt,TextColor3=C3(220,220,220),Font=Enum.Font.GothamMedium,TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=6},pan)
end
local function mkR(txt,def,y)
    mkL(txt,y)
    local bx=cr("TextBox",{Size=U(0.4,0,0,26),Position=U(0.05,0,0,y+20),BackgroundColor3=SK[1][11],Text=tostring(def),TextColor3=C3(255,255,255),Font=EF,TextSize=13,ClearTextOnFocus=false,ZIndex=6},pan)
    cr("UICorner",{CornerRadius=UC(0,6)},bx)
    return bx
end
local function mkBtn(txt,y)
    local btn=cr("TextButton",{Size=U(0.45,0,0,34),Position=U(0.5,0,0,y+13),BackgroundColor3=SK[1][11],Text=txt,TextColor3=C3(220,220,220),Font=EF,TextSize=13,AutoButtonColor=false,ZIndex=6},pan)
    cr("UICorner",{CornerRadius=UC(0,8)},btn)
    local stroke=cr("UIStroke",{Color=SK[1][6],Thickness=1,ApplyStrokeMode=EB},btn)
    return btn,stroke
end

local aB=mkR("Angle (°):",a,20)
local vB,vS=mkBtn("Visual: "..SK[cI][1],16)
local dB=mkR("Delay (ms):",math.round(dS*1000),70)
local hT,hS=mkBtn("Hide Deg: OFF",66)
local mB=mkR("Main Size:",mz,120)
local dT,dS2=mkBtn("Drag: OFF",116)
local nB=mkR("Menu Size:",nz,170)
local mdB,mdS=mkBtn("Mode: Toggle",166)
local bk,bkS=mkBtn("Bind: "..bindKey.Name,216)
bk.Visible=false

local ap,aS=mkBtn("Apply",256)
ap.Size=U(0.9,0,0,34)
ap.Position=U(0.05,0,0,270)
ap.TextSize=14
ap.TextColor3=C3(255,255,255)

-- DEVICE SELECTION
local devBd=cr("Frame",{Size=U(1,0,1,0),BackgroundColor3=C3(0,0,0),BackgroundTransparency=0.5,ZIndex=100},sg)
local devPan=cr("Frame",{Size=U(0,320,0,200),Position=U(0.5,0,0.5,0),AnchorPoint=V2(0.5,0.5),BackgroundColor3=SK[1][10],BackgroundTransparency=0.05,ZIndex=101},devBd)
cr("UICorner",{CornerRadius=UC(0,16)},devPan)
cr("UIStroke",{Color=SK[1][6],Thickness=1.5,ApplyStrokeMode=EB},devPan)
cr("TextLabel",{Size=U(1,0,0,44),Position=U(0,0,0,20),BackgroundTransparency=1,Text="Your device?",TextColor3=C3(255,255,255),Font=EF,TextSize=20,ZIndex=102},devPan)

local pcBtn=cr("TextButton",{Size=U(0.4,0,0,60),Position=U(0.06,0,0,110),BackgroundColor3=SK[1][11],Text="🖥  PC",TextColor3=C3(255,255,255),Font=EF,TextSize=16,AutoButtonColor=false,ZIndex=102},devPan)
cr("UICorner",{CornerRadius=UC(0,10)},pcBtn)
local pcSt=cr("UIStroke",{Color=SK[1][6],Thickness=1,ApplyStrokeMode=EB},pcBtn)

local mobBtn=cr("TextButton",{Size=U(0.4,0,0,60),Position=U(0.54,0,0,110),BackgroundColor3=SK[1][11],Text="📱  Mobile",TextColor3=C3(255,255,255),Font=EF,TextSize=16,AutoButtonColor=false,ZIndex=102},devPan)
cr("UICorner",{CornerRadius=UC(0,10)},mobBtn)
local mobSt=cr("UIStroke",{Color=SK[1][6],Thickness=1,ApplyStrokeMode=EB},mobBtn)

ap.MouseEnter:Connect(function() 
    local s=SK[cI]; if not s[2] then return end; 
    TS:Create(ap, TweenInfo.new(0.2),{BackgroundColor3=Color3.new(math.min(s[11].R+0.1,1),math.min(s[11].G+0.1,1),math.min(s[11].B+0.1,1))}):Play() 
end)
ap.MouseLeave:Connect(function() 
    local s=SK[cI]; if not s[2] then return end; 
    TS:Create(ap, TweenInfo.new(0.2),{BackgroundColor3=s[11]}):Play() 
end)

local function app()
    if rC then pcall(function() rC:Disconnect() end); rC=nil end
    if getgenv and getgenv().M_RB then pcall(function() getgenv().M_RB:Disconnect() end); getgenv().M_RB=nil end
    local s=SK[cI]
    if s[1]=="Rainbow" then
        local t=0
        rC=RS.RenderStepped:Connect(function(dt)
            t=t+dt
            local h=(t*0.25)%1
            local c=Color3.fromHSV(h,0.75,1)
            local cPr=Color3.fromHSV((h+0.5)%1,0.75,1)
            local cPn=Color3.fromHSV(h,0.4,0.15)
            pcall(function()
                mF.BackgroundColor3=mP and cPr or c
                mF.BackgroundTransparency=mP and 0.05 or 0.25
                mL.TextColor3=C3(255,255,255); mS.Color=C3(255,255,255)
                sF.BackgroundColor3=sO and cPr or c
                sF.BackgroundTransparency=sO and 0.05 or 0.25
                sL.TextColor3=C3(255,255,255); sS.Color=C3(255,255,255)
                pan.BackgroundColor3=cPn; pSt.Color=c
                vB.BackgroundColor3=cPn; vS.Color=c
                hT.BackgroundColor3=hideDeg and C3(50,150,80) or cPn; hS.Color=c
                dT.BackgroundColor3=drag and C3(50,150,80) or cPn; dS2.Color=c
                mdB.BackgroundColor3=cPn; mdS.Color=c
                bk.BackgroundColor3=waitingBind and C3(200,150,50) or cPn; bkS.Color=c
                ap.BackgroundColor3=cPn; aS.Color=c
                devPan.BackgroundColor3=cPn; pcBtn.BackgroundColor3=cPn; pcSt.Color=c; mobBtn.BackgroundColor3=cPn; mobSt.Color=c
                for _,v in ipairs(pan:GetChildren()) do if v:IsA("TextBox") then v.BackgroundColor3=cPn end end
            end)
        end)
        if getgenv then getgenv().M_RB=rC end
    else
        mF.BackgroundColor3=mP and s[3] or s[2]
        mF.BackgroundTransparency=mP and s[9] or s[8]
        mL.TextColor3=mP and s[5] or s[4]
        mS.Color=mP and s[7] or s[6]
        sF.BackgroundColor3=sO and s[3] or s[2]
        sF.BackgroundTransparency=sO and s[9] or s[8]
        sL.TextColor3=sO and s[5] or s[4]
        sS.Color=sO and s[7] or s[6]
        pan.BackgroundColor3=s[10]
        pan.BackgroundTransparency=s[1]=="No Cover" and 0.5 or 0.1
        pSt.Color=s[6]
        vB.BackgroundColor3=s[11]; vS.Color=s[6]
        hT.BackgroundColor3=hideDeg and C3(50,150,80) or s[11]; hS.Color=s[6]
        dT.BackgroundColor3=drag and C3(50,150,80) or s[11]; dS2.Color=s[6]
        mdB.BackgroundColor3=s[11]; mdS.Color=s[6]
        bk.BackgroundColor3=waitingBind and C3(200,150,50) or s[11]; bkS.Color=s[6]
        ap.BackgroundColor3=s[11]; aS.Color=s[6]
        devPan.BackgroundColor3=s[10]; pcBtn.BackgroundColor3=s[11]; pcSt.Color=s[6]; mobBtn.BackgroundColor3=s[11]; mobSt.Color=s[6]
        for _,v in ipairs(pan:GetChildren()) do if v:IsA("TextBox") then v.BackgroundColor3=s[11] end end
    end
end

local function setM(p)
    mP=p; local s=SK[cI]; if not s[2] then return end
    local inf=TweenInfo.new(0.15,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
    TS:Create(mF,inf,{BackgroundColor3=p and s[3] or s[2],BackgroundTransparency=p and s[9] or s[8]}):Play()
    TS:Create(mL,inf,{TextColor3=p and s[5] or s[4]}):Play()
    TS:Create(mS,inf,{Color=p and s[7] or s[6]}):Play()
end

local function setS(o)
    sO=o; local s=SK[cI]; if not s[2] then return end
    local inf=TweenInfo.new(0.2,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
    TS:Create(sF,inf,{BackgroundColor3=o and s[3] or s[2],BackgroundTransparency=o and s[9] or s[8]}):Play()
    TS:Create(sL,inf,{TextColor3=o and s[5] or s[4]}):Play()
    TS:Create(sS,inf,{Color=o and s[7] or s[6]}):Play()
end

-- ФИКС #1: st/sp перенесены СЮДА (до обработчика клавиш)
local function st(inp)
    if hold then return end
    hold=true; aIn=inp; setM(true)
    task.spawn(function()
        local f=false
        while hold do
            cam.CFrame=cam.CFrame*(f and bC or tC)
            f=not f
            task.wait(dS)
        end
        if f then cam.CFrame=cam.CFrame*bC end
    end)
end

local function sp()
    if not hold then return end
    hold=false; aIn=nil; setM(false)
end

-- ФИКС #2: dragG по канону (UIS.InputChanged глобально)
local function dragG(g)
    local dragging, dragInput, dragStart, startPos
    g.InputBegan:Connect(function(input)
        if not drag then return end
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = g.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    g.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            g.Position = U(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end

dragG(b); dragG(sB)

vB.MouseButton1Click:Connect(function() cI=cI%#SK+1; vB.Text="Visual: "..SK[cI][1]; app() end)
hT.MouseButton1Click:Connect(function() 
    hideDeg=not hideDeg; 
    hT.Text=hideDeg and "Hide Deg: ON" or "Hide Deg: OFF"; 
    hT.BackgroundColor3=hideDeg and C3(50,150,80) or (SK[cI][11] or SK[1][11]); 
    mL.Text=hideDeg and "?" or (tostring(a).."°") 
end)
dT.MouseButton1Click:Connect(function() drag=not drag; dT.Text=drag and "Drag: ON" or "Drag: OFF"; dT.BackgroundColor3=drag and C3(50,150,80) or (SK[cI][11] or SK[1][11]) end)
sB.MouseButton1Click:Connect(function() pan.Visible=not pan.Visible; setS(pan.Visible) end)

mdB.MouseButton1Click:Connect(function()
    inputMode = inputMode == "toggle" and "hold" or "toggle"
    mdB.Text = "Mode: " .. (inputMode == "toggle" and "Toggle" or "Hold")
end)

bk.MouseButton1Click:Connect(function()
    waitingBind = true
    bk.Text = "Bind: ..."
    bk.BackgroundColor3 = C3(200,150,50)
end)

-- ФИКС #1 (продолжение): убран gp, добавлена проверка TextBox
UIS.InputBegan:Connect(function(input, gp)
    if input.UserInputType == Enum.UserInputType.Keyboard then
        if waitingBind then
            waitingBind = false
            if input.KeyCode ~= Enum.KeyCode.Escape then
                bindKey = input.KeyCode
            end
            bk.Text = "Bind: " .. bindKey.Name
            local s=SK[cI]; if s[2] then bk.BackgroundColor3=s[11] end
        elseif isPC and not UIS:GetFocusedTextBox() and input.KeyCode == bindKey then
            if hold then sp() else st(input) end
        end
    end
end)

ap.MouseButton1Click:Connect(function()
    local na=tonumber(aB.Text); local nd=tonumber(dB.Text); local nm=tonumber(mB.Text); local nn=tonumber(nB.Text)
    if na then a=na; tC=CFrame.Angles(0,math.rad(a),0); bC=CFrame.Angles(0,math.rad(-a),0); mL.Text=hideDeg and "?" or (tostring(a).."°") else aB.Text=tostring(a) end
    if nd and nd>=1 then dS=nd/1000 else dB.Text=tostring(math.round(dS*1000)) end
    if nm then
        mz=math.clamp(math.round(nm),40,150); mB.Text=tostring(mz); b.Size=U(0,mz,0,mz); mL.TextSize=math.max(12,math.round(mz*0.32))
        local p=math.max(3,math.round(mz*0.1)); mR.Size=U(1,-p*2,1,-p*2); mR.Position=U(0,p,0,p); mS.Thickness=math.max(2,math.round(mz*0.06))
    else mB.Text=tostring(mz) end
    if nn then
        nz=math.clamp(math.round(nn),24,80); nB.Text=tostring(nz); sB.Size=U(0,nz,0,nz); sL.TextSize=math.max(14,math.round(nz*0.55))
        local p=math.max(3,math.round(nz*0.1)); sR.Size=U(1,-p*2,1,-p*2); sR.Position=U(0,p,0,p); sS.Thickness=math.max(2,math.round(nz*0.06))
    else nB.Text=tostring(nz) end
    pan.Visible=false; setS(false)
end)

app()

-- ФИКС #1 (продолжение): обработчик отпускания работает и для клавиатуры
UIS.InputEnded:Connect(function(i)
    if inputMode ~= "hold" or not hold or not aIn then return end
    local match = false
    if i.UserInputType == Enum.UserInputType.Keyboard and aIn.UserInputType == Enum.UserInputType.Keyboard then
        match = (i.KeyCode == aIn.KeyCode)
    else
        match = (i == aIn)
    end
    if match then sp() end
end)

b.InputBegan:Connect(function(i)
    if drag then return end
    if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then
        if inputMode == "toggle" then
            if hold then sp() else st(i) end
        else
            st(i)
        end
    end
end)

pcBtn.MouseButton1Click:Connect(function()
    isPC=true
    devBd:Destroy()
    b.Visible=true; sB.Visible=true
    bk.Visible=true
end)

mobBtn.MouseButton1Click:Connect(function()
    isPC=false
    devBd:Destroy()
    b.Visible=true; sB.Visible=true
end)
