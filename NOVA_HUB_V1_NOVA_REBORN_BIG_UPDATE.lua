--================================================
-- NOVA HUB V1 - NOVA REBORN
-- Delta Android | Personal Test Map
--================================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")


local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local Lighting = game:GetService("Lighting")
local HttpService = game:GetService("HttpService")
local CollectionService = game:GetService("CollectionService")


local LP = Players.LocalPlayer
local Camera = workspace.CurrentCamera


local Purple = Color3.fromRGB(155,55,255)
local Dark = Color3.fromRGB(13,8,24)
local White = Color3.fromRGB(255,255,255)


local SpeedValue = 50
local JumpValue = 50
local FlyValue = 80


local SpeedOn = false
local JumpOn = false
local FlyOn = false
local ESPOn = false
local FullbrightOn = false
local NoFogOn = false
local ItemESPOn = false
local MonsterESPOn = false
local FollowOn = false
local NoClipOn = false
local InvisibleOn = false
local Dead = false


local SelectedTP = nil
local SelectedFollow = nil


local Connections = {}
local FlyConnection
local FollowConnection
local FlyObjects = {}


local function Connect(c)
      table.insert(Connections,c)
      return c
end


local function New(class,props,parent)
      local o = Instance.new(class)
      for k,v in pairs(props or {}) do
            o[k] = v
      end


      o.Parent = parent
      return o
end


local function Round(o,r)
      local c = Instance.new("UICorner")
      c.CornerRadius = UDim.new(0,r)
      c.Parent = o
end


local function Stroke(o,color,thickness,transparency)
      local s = Instance.new("UIStroke")
      s.Color = color
      s.Thickness = thickness or 1
      s.Transparency = transparency or 0
      s.Parent = o
      return s
end


local function GetCharacter()
      local char = LP.Character
      if not char then return end
      local hum = char:FindFirstChildOfClass("Humanoid")
      local root = char:FindFirstChild("HumanoidRootPart")
      if hum and root then
            return char,hum,root
      end
end


--================================================
-- GUI PARENT
--================================================

-- Chon noi dat GUI theo thu tu uu tien, co fallback neu executor chan CoreGui
local GUI
local ParentCandidates = {}

pcall(function()
    if typeof(gethui) == "function" then
        local hui = gethui()
        if hui then table.insert(ParentCandidates, hui) end
    end
end)

table.insert(ParentCandidates, CoreGui)

pcall(function()
    local playerGui = LP:WaitForChild("PlayerGui", 5)
    if playerGui then table.insert(ParentCandidates, playerGui) end
end)

for _, candidate in ipairs(ParentCandidates) do
    local ok, result = pcall(function()
        local old = candidate:FindFirstChild("NOVA_HUB_V1")
        if old then old:Destroy() end

        local gui = Instance.new("ScreenGui")
        gui.Name = "NOVA_HUB_V1"
        gui.ResetOnSpawn = false
        gui.IgnoreGuiInset = true
        gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        gui.Parent = candidate
        return gui
    end)

    if ok and result then
        GUI = result
        Parent = candidate
        break
    end
end

if not GUI then
    error("NOVA HUB: Khong the tao ScreenGui trong gethui, CoreGui hoac PlayerGui")
end


--================================================
-- ICON
--================================================

local Icon = New("TextButton",{
    Name = "NIcon",
    Size = UDim2.fromOffset(65,65),
    Position = UDim2.new(0,20,0.48,0),
    BackgroundColor3 = Color3.fromRGB(15,5,30),
    Text = "",
    AutoButtonColor = false,
    ZIndex = 20
},GUI)


Round(Icon,20)
Stroke(Icon,Color3.fromRGB(105,35,180),2,0)


New("UIGradient",{
    Color = ColorSequence.new({
          ColorSequenceKeypoint.new(0,Color3.fromRGB(35,10,65)),
          ColorSequenceKeypoint.new(1,Color3.fromRGB(5,3,15))
    }),
    Rotation = 45
},Icon)


local Ring = New("Frame",{
    AnchorPoint = Vector2.new(0.5,0.5),
    Position = UDim2.fromScale(0.5,0.5),
    Size = UDim2.fromOffset(49,49),
    BackgroundTransparency = 1,
    ZIndex = 21
},Icon)


Round(Ring,100)
Stroke(Ring,Purple,3,0)


New("TextLabel",{
    Position = UDim2.fromOffset(1,1),
    Size = UDim2.fromScale(1,1),
    BackgroundTransparency = 1,
    Text = "N",
    TextColor3 = Purple,
    TextSize = 43,
    Font = Enum.Font.GothamBlack,
    ZIndex = 22
},Icon)


New("TextLabel",{
    Size = UDim2.fromScale(1,1),
    BackgroundTransparency = 1,
    Text = "N",
    TextColor3 = White,
    TextSize = 40,
    Font = Enum.Font.GothamBlack,
    ZIndex = 23
},Icon)


local IconStroke = Icon:FindFirstChildOfClass("UIStroke")


task.spawn(function()
    while not Dead and GUI.Parent do
          TweenService:Create(IconStroke,
             TweenInfo.new(1,Enum.EasingStyle.Sine),
             {Color=Color3.fromRGB(220,160,255),Thickness=3}
          ):Play()


          task.wait(1)
          if Dead then break end
          TweenService:Create(IconStroke,
                TweenInfo.new(1,Enum.EasingStyle.Sine),
                {Color=Purple,Thickness=2}
          ):Play()
          task.wait(1)
    end
end)


--================================================
-- MAIN PANEL
--================================================

local Panel = New("Frame",{
    AnchorPoint = Vector2.new(0.5,0.5),
    Size = UDim2.new(0.85,0,0,190),
    Position = UDim2.new(0.5,0,0.5,0),
    BackgroundColor3 = Dark,
    Visible = false,
    ClipsDescendants = true
},GUI)


Round(Panel,17)
Stroke(Panel,Purple,2,0.15)


local Scale = New("UIScale",{
    Scale = 1
},Panel)


local Header = New("Frame",{
    Size = UDim2.new(1,0,0,36),
    BackgroundColor3 = Color3.fromRGB(35,17,58),
    BorderSizePixel = 0
},Panel)


Round(Header,15)


New("Frame",{
    Position = UDim2.new(0,0,1,-12),
    Size = UDim2.new(1,0,0,12),


    BackgroundColor3 = Header.BackgroundColor3,
    BorderSizePixel = 0
},Header)


New("TextLabel",{
    Position = UDim2.fromOffset(10,0),
    Size = UDim2.new(1,-90,1,0),
    BackgroundTransparency = 1,
    Text = "NOVA HUB - V1",
    TextColor3 = White,
    TextSize = 16,
    Font = Enum.Font.GothamBlack,
    TextXAlignment = Enum.TextXAlignment.Left
},Header)


local Min = New("TextButton",{
    Position = UDim2.new(1,-66,0,5),
    Size = UDim2.fromOffset(25,25),
    BackgroundColor3 = Color3.fromRGB(90,45,140),
    Text = "-",
    TextColor3 = White,
    TextSize = 20,
    Font = Enum.Font.GothamBold
},Header)
Round(Min,7)


local Close = New("TextButton",{
    Position = UDim2.new(1,-35,0,5),
    Size = UDim2.fromOffset(25,25),
    BackgroundColor3 = Color3.fromRGB(160,40,70),
    Text = "X",
    TextColor3 = White,
    TextSize = 14,
    Font = Enum.Font.GothamBold
},Header)
Round(Close,7)


--================================================
-- DRAG
--================================================


local function MakeDraggable(obj,handle)
      local dragging = false
      local start
      local origin
      local active


      Connect(handle.InputBegan:Connect(function(input)
          if input.UserInputType == Enum.UserInputType.MouseButton1
          or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true
                start = input.Position
                origin = obj.Position
                active = input
          end
      end))


      Connect(UIS.InputChanged:Connect(function(input)
          if dragging and (
                input == active or
                input.UserInputType == Enum.UserInputType.MouseMovement
          ) then
                local d = input.Position-start
                obj.Position = UDim2.new(
                    origin.X.Scale,origin.X.Offset+d.X,
                    origin.Y.Scale,origin.Y.Offset+d.Y
                )
          end
      end))


      Connect(UIS.InputEnded:Connect(function(input)
          if input.UserInputType == Enum.UserInputType.MouseButton1
          or input.UserInputType == Enum.UserInputType.Touch then
                dragging = false
          end
      end))
end


MakeDraggable(Icon,Icon)
MakeDraggable(Panel,Header)


--================================================
-- OPEN / MINIMIZE
--================================================

local function OpenPanel()
      Panel.Visible = true
      Icon.Visible = false
      Scale.Scale = 0.9
      TweenService:Create(
            Scale,
            TweenInfo.new(0.25,Enum.EasingStyle.Back,Enum.EasingDirection.Out),
            {Scale=1}
      ):Play()
end


Connect(Icon.Activated:Connect(OpenPanel))


Connect(Min.Activated:Connect(function()
      local t = TweenService:Create(
            Scale,
            TweenInfo.new(0.15,Enum.EasingStyle.Quad),
            {Scale=0.9}
      )
      t:Play()
      t.Completed:Wait()
      if not Dead then
            Panel.Visible = false
            Icon.Visible = true
      end
end))


--================================================
-- TABS
--================================================

local function MakeTab(text,x,iconType)
    local b = New("TextButton",{
        Position=UDim2.new(x,3,0,40),
        Size=UDim2.new(1/4,-6,0,25),
        BackgroundColor3=Color3.fromRGB(42,30,58),
        Text="",
        AutoButtonColor=true
    },Panel)
    Round(b,7)
    local icon=New("Frame",{Position=UDim2.fromOffset(5,6),Size=UDim2.fromOffset(13,13),BackgroundTransparency=1},b)
    if iconType=="movement" then
        New("Frame",{Position=UDim2.fromOffset(5,0),Size=UDim2.fromOffset(3,8),Rotation=25,BackgroundColor3=Color3.fromRGB(220,180,255),BorderSizePixel=0},icon)
        New("Frame",{Position=UDim2.fromOffset(3,6),Size=UDim2.fromOffset(3,7),Rotation=25,BackgroundColor3=Color3.fromRGB(220,180,255),BorderSizePixel=0},icon)
    elseif iconType=="players" then
        local head=New("Frame",{Position=UDim2.fromOffset(4,0),Size=UDim2.fromOffset(5,5),BackgroundColor3=Color3.fromRGB(220,180,255),BorderSizePixel=0},icon); Round(head,8)
        local body=New("Frame",{Position=UDim2.fromOffset(1,6),Size=UDim2.fromOffset(11,7),BackgroundColor3=Color3.fromRGB(220,180,255),BorderSizePixel=0},icon); Round(body,5)
    elseif iconType=="display" then
        local eye=New("Frame",{Position=UDim2.fromOffset(0,3),Size=UDim2.fromOffset(13,7),BackgroundTransparency=1,BorderSizePixel=0},icon); Round(eye,8); Stroke(eye,Color3.fromRGB(220,180,255),1.4,0)
        local pupil=New("Frame",{Position=UDim2.fromOffset(5,4),Size=UDim2.fromOffset(4,5),BackgroundColor3=Color3.fromRGB(220,180,255),BorderSizePixel=0},icon); Round(pupil,8)
    else
        local center=New("Frame",{Position=UDim2.fromOffset(4,4),Size=UDim2.fromOffset(5,5),BackgroundTransparency=1,BorderSizePixel=0},icon); Round(center,8); Stroke(center,Color3.fromRGB(220,180,255),1.5,0)
        for _,v in ipairs({{6,0,2,4},{6,9,2,4},{0,6,4,2},{9,6,4,2}}) do
            New("Frame",{Position=UDim2.fromOffset(v[1],v[2]),Size=UDim2.fromOffset(v[3],v[4]),BackgroundColor3=Color3.fromRGB(220,180,255),BorderSizePixel=0},icon)
        end
    end
    New("TextLabel",{Position=UDim2.fromOffset(20,0),Size=UDim2.new(1,-21,1,0),BackgroundTransparency=1,Text=text,TextColor3=White,TextSize=7,Font=Enum.Font.GothamBold,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left},b)
    return b
end

local TabMovement = MakeTab("CHUYỂN ĐỘNG",0,"movement")
local TabPlayers = MakeTab("NGƯỜI CHƠI",1/4,"players")
local TabDisplay = MakeTab("HIỂN THỊ",2/4,"display")
local TabSettings = MakeTab("CÀI ĐẶT",3/4,"settings")

local function MakePage(name)
    return New("ScrollingFrame",{
        Name=name,
        Position=UDim2.fromOffset(0,70),
        Size=UDim2.new(1,0,1,-70),
        BackgroundTransparency=1,
        BorderSizePixel=0,
        ScrollBarThickness=3,
        ScrollBarImageColor3=Purple,
        CanvasSize=UDim2.fromOffset(0,230),
        Visible=false
    },Panel)
end

local MovementPage = MakePage("MovementPage")
local PlayerPage = MakePage("PlayerPage")
local DisplayPage = MakePage("DisplayPage")
local SettingsPage = MakePage("SettingsPage")

local function ShowTab(tab)
    local movement = tab == "Movement"
    local players = tab == "Players"
    local display = tab == "Display"
    MovementPage.Visible = movement
    PlayerPage.Visible = players
    DisplayPage.Visible = display
    SettingsPage.Visible = tab == "Settings"
    TabMovement.BackgroundColor3 = movement and Purple or Color3.fromRGB(42,30,58)
    TabPlayers.BackgroundColor3 = players and Purple or Color3.fromRGB(42,30,58)
    TabDisplay.BackgroundColor3 = display and Purple or Color3.fromRGB(42,30,58)
    TabSettings.BackgroundColor3 = tab == "Settings" and Purple or Color3.fromRGB(42,30,58)
end

Connect(TabMovement.Activated:Connect(function() ShowTab("Movement") end))
Connect(TabPlayers.Activated:Connect(function() ShowTab("Players") end))
Connect(TabDisplay.Activated:Connect(function() ShowTab("Display") end))
Connect(TabSettings.Activated:Connect(function() ShowTab("Settings") end))

--================================================
-- MOVEMENT
--================================================

local function ApplyMovement()
      local _,hum = GetCharacter()
      if not hum then return end


      hum.WalkSpeed = SpeedOn and SpeedValue or 16
      hum.UseJumpPower = true
      hum.JumpPower = JumpOn and JumpValue or 50
end


--================================================
-- FLY V2
--================================================

local function StopFly()
      if FlyConnection then
            FlyConnection:Disconnect()
            FlyConnection = nil
      end


      for _,v in ipairs(FlyObjects) do
            pcall(function() v:Destroy() end)
      end
      table.clear(FlyObjects)


      local _,hum = GetCharacter()


      if hum then
            hum.AutoRotate = true
            hum.PlatformStand = false
      end
end


local jumpUntil = 0


Connect(UIS.JumpRequest:Connect(function()
      if FlyOn then
            jumpUntil = os.clock()+0.35
      end
end))


Connect(UIS.InputBegan:Connect(function(input,processed)
      if processed then return end
      if input.KeyCode == Enum.KeyCode.Space and FlyOn then
            jumpUntil = os.clock()+0.35
      end
end))


local function StartFly()
      StopFly()


      local _,hum,root = GetCharacter()
      if not hum or not root then return end


      hum.AutoRotate = false
      hum.PlatformStand = false


      local att = New("Attachment",{
            Name="NOVA_FlyAttachment"
      },root)


      local lv = New("LinearVelocity",{
            Name="NOVA_FlyVelocity",
            Attachment0=att,
            RelativeTo=Enum.ActuatorRelativeTo.World,
            VelocityConstraintMode=Enum.VelocityConstraintMode.Vector,
            VectorVelocity=Vector3.zero,


        MaxForce=100000000
    },root)


    local ao = New("AlignOrientation",{
        Name="NOVA_FlyOrientation",
        Mode=Enum.OrientationAlignmentMode.OneAttachment,
        Attachment0=att,
        RigidityEnabled=false,
        Responsiveness=18,
        MaxTorque=100000000
    },root)


    table.insert(FlyObjects,att)
    table.insert(FlyObjects,lv)
    table.insert(FlyObjects,ao)


    hum:ChangeState(Enum.HumanoidStateType.Freefall)


    FlyConnection = RunService.Heartbeat:Connect(function()
        if not FlyOn or not root.Parent or not hum.Parent then
              StopFly()
              return
        end


        Camera = workspace.CurrentCamera
        if not Camera then return end


        local look = Camera.CFrame.LookVector
        local right = Camera.CFrame.RightVector
        local move = hum.MoveDirection


        local forward = Vector3.new(look.X,0,look.Z)
        if forward.Magnitude < 0.01 then
              forward =
Vector3.new(root.CFrame.LookVector.X,0,root.CFrame.LookVector.Z)
        end
        if forward.Magnitude > 0 then
              forward = forward.Unit
        end


          local side = Vector3.new(right.X,0,right.Z)
          if side.Magnitude > 0 then
                side = side.Unit
          else
                side = Vector3.new(1,0,0)
          end


          local x = move:Dot(side)
          local z = move:Dot(forward)


          local direction = side*x + look*z


          if os.clock() < jumpUntil or hum.Jump then
                direction += Vector3.new(0,1,0)
          end


          if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then
                direction -= Vector3.new(0,1,0)
          end


          if direction.Magnitude > 1 then
                direction = direction.Unit
          end


          lv.VectorVelocity = direction * FlyValue


          local face = Vector3.new(look.X,0,look.Z)
          if face.Magnitude > 0.01 then
                ao.CFrame = CFrame.lookAt(
                    Vector3.zero,face.Unit,Vector3.yAxis
                )
          end
      end)
end


local StopFollow


local function SetFly(value)
      if value and StopFollow then
          StopFollow()


      end


      FlyOn = value


      if value then
             StartFly()
      else
             StopFly()
      end
end


--================================================
-- MOVEMENT ROWS + DETACHED UTILITY WINDOWS
--================================================

local UtilityPanel
local UtilityPanelOwner
local MovementRows = {}

local function MakeControl(parent,name,y,getValue,setValue,getEnabled,setEnabled)
    local row = New("Frame",{
        Position=UDim2.fromOffset(7,y),
        Size=UDim2.new(1,-14,0,55),
        BackgroundColor3=Color3.fromRGB(29,21,42),
        BorderSizePixel=0
    },parent)
    Round(row,8)
    Stroke(row,Color3.fromRGB(90,55,130),1,0.55)

    New("TextLabel",{
        Position=UDim2.fromOffset(8,2),
        Size=UDim2.new(0.45,0,0,22),
        BackgroundTransparency=1,
        Text=name,
        TextColor3=White,
        TextSize=11,
        Font=Enum.Font.GothamBold,
        TextXAlignment=Enum.TextXAlignment.Left
    },row)

    local toggle = New("TextButton",{
        Position=UDim2.new(1,-119,0,3),
        Size=UDim2.fromOffset(48,21),
        BackgroundColor3=Color3.fromRGB(70,60,80),
        Text="TẮT",
        TextColor3=White,
        TextSize=9,
        Font=Enum.Font.GothamBold
    },row)
    Round(toggle,6)

    local utility = New("TextButton",{
        Position=UDim2.new(1,-66,0,3),
        Size=UDim2.fromOffset(60,21),
        BackgroundColor3=Color3.fromRGB(65,40,100),
        Text="TIỆN ÍCH",
        TextColor3=White,
        TextSize=8,
        Font=Enum.Font.GothamBold
    },row)
    Round(utility,6)

    local track = New("TextButton",{
        Position=UDim2.new(0,8,0,34),
        Size=UDim2.new(0.39,-8,0,9),
        BackgroundColor3=Color3.fromRGB(67,55,78),
        Text="",
        AutoButtonColor=false
    },row)
    Round(track,5)
    local fill = New("Frame",{
        Size=UDim2.new(math.clamp((tonumber(getValue()) or 0)/500,0,1),0,1,0),
        BackgroundColor3=Purple,
        BorderSizePixel=0
    },track)
    Round(fill,5)

    local minus = New("TextButton",{
        Position=UDim2.new(0.42,0,0,27),
        Size=UDim2.new(0.09,-2,0,24),
        BackgroundColor3=Color3.fromRGB(75,43,112),
        Text="−",TextColor3=White,TextSize=17,Font=Enum.Font.GothamBold
    },row)
    Round(minus,6)

    local valueBox = New("TextBox",{
        Position=UDim2.new(0.52,0,0,27),
        Size=UDim2.new(0.17,-2,0,24),
        BackgroundColor3=Color3.fromRGB(15,10,24),
        Text=tostring(getValue()),
        PlaceholderText="0-500",
        TextColor3=Color3.fromRGB(225,190,255),
        TextSize=11,
        Font=Enum.Font.GothamBold,
        ClearTextOnFocus=false
    },row)
    Round(valueBox,6)
    Stroke(valueBox,Color3.fromRGB(90,55,130),1,0.6)

    local plus = New("TextButton",{
        Position=UDim2.new(0.71,0,0,27),
        Size=UDim2.new(0.09,-2,0,24),
        BackgroundColor3=Color3.fromRGB(75,43,112),
        Text="+",TextColor3=White,TextSize=17,Font=Enum.Font.GothamBold
    },row)
    Round(plus,6)

    local function RefreshMain()
        local v=math.clamp(math.floor((tonumber(getValue()) or 0)+0.5),0,500)
        valueBox.Text=tostring(v)
        fill.Size=UDim2.new(v/500,0,1,0)
    end

    local function SetNumber(v)
        v=math.clamp(math.floor((tonumber(v) or 0)+0.5),0,500)
        setValue(v)
        RefreshMain()
        if UtilityPanel and UtilityPanel.Parent and UtilityPanelOwner==name then
            local box=UtilityPanel:FindFirstChild("UtilityValueBox",true)
            local bar=UtilityPanel:FindFirstChild("UtilityFill",true)
            if box then box.Text=tostring(v) end
            if bar then bar.Size=UDim2.new(v/500,0,1,0) end
        end
    end

    local function UpdateToggle()
        local on=getEnabled()
        toggle.Text=on and "BẬT" or "TẮT"
        toggle.BackgroundColor3=on and Color3.fromRGB(120,50,210) or Color3.fromRGB(70,60,80)
        if UtilityPanel and UtilityPanel.Parent and UtilityPanelOwner==name then
            local b=UtilityPanel:FindFirstChild("UtilityStateButton",true)
            if b then
                b.Text=on and "ĐANG BẬT" or "ĐANG TẮT"
                b.BackgroundColor3=on and Color3.fromRGB(120,50,210) or Color3.fromRGB(70,60,80)
            end
        end
    end

    Connect(toggle.Activated:Connect(function()
        setEnabled(not getEnabled())
        UpdateToggle()
    end))
    Connect(minus.Activated:Connect(function() SetNumber(getValue()-10) end))
    Connect(plus.Activated:Connect(function() SetNumber(getValue()+10) end))
    Connect(valueBox.FocusLost:Connect(function()
        local v=tonumber(valueBox.Text)
        if v then SetNumber(v) else RefreshMain() end
    end))

    local mainDragging=false
    local mainTouch
    local function SetMainFromX(x)
        local width=track.AbsoluteSize.X
        if width>0 then SetNumber(((x-track.AbsolutePosition.X)/width)*500) end
    end
    Connect(track.InputBegan:Connect(function(input)
        if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
            mainDragging=true
            mainTouch=input.UserInputType==Enum.UserInputType.Touch and input or nil
            SetMainFromX(input.Position.X)
        end
    end))
    local mainMove=UIS.InputChanged:Connect(function(input)
        if mainDragging and (input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch) then
            SetMainFromX(input.Position.X)
        end
    end)
    local mainEnd=UIS.InputEnded:Connect(function(input)
        if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
            mainDragging=false
            mainTouch=nil
        end
    end)
    row.Destroying:Connect(function()
        mainMove:Disconnect()
        mainEnd:Disconnect()
    end)

    Connect(utility.Activated:Connect(function()
        if UtilityPanel then
            UtilityPanel:Destroy()
            UtilityPanel=nil
        end

        local panel=New("Frame",{
            Name="NOVA_DetachedUtility_"..name:gsub("%s+",""),
            AnchorPoint=Vector2.new(0.5,0),
            Position=UDim2.new(0.5,0,0.5,135),
            Size=UDim2.fromOffset(220,166),
            BackgroundColor3=Color3.fromRGB(24,15,36),
            BorderSizePixel=0,
            ClipsDescendants=true,
            ZIndex=30
        },GUI)
        UtilityPanel=panel
        UtilityPanelOwner=name
        Round(panel,11)
        Stroke(panel,Purple,2,0.12)

        local bar=New("Frame",{
            Size=UDim2.new(1,0,0,30),
            BackgroundColor3=Color3.fromRGB(43,22,66),
            BorderSizePixel=0,
            ZIndex=31
        },panel)
        Round(bar,10)
        New("Frame",{Position=UDim2.new(0,0,1,-8),Size=UDim2.new(1,0,0,8),BackgroundColor3=bar.BackgroundColor3,BorderSizePixel=0,ZIndex=31},bar)
        New("TextLabel",{
            Position=UDim2.fromOffset(9,0),Size=UDim2.new(1,-68,1,0),
            BackgroundTransparency=1,Text="TIỆN ÍCH - "..name,
            TextColor3=White,TextSize=11,Font=Enum.Font.GothamBold,
            TextXAlignment=Enum.TextXAlignment.Left,ZIndex=32
        },bar)

        local collapse=New("TextButton",{
            Position=UDim2.new(1,-57,0,4),Size=UDim2.fromOffset(23,22),
            BackgroundColor3=Color3.fromRGB(75,43,112),Text="",
            TextColor3=White,TextSize=14,Font=Enum.Font.GothamBold,ZIndex=33
        },bar)
        Round(collapse,5)
        local chevronA=New("Frame",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.38,0.5),Size=UDim2.fromOffset(2,9),Rotation=-45,BackgroundColor3=White,BorderSizePixel=0,ZIndex=34},collapse)
        local chevronB=New("Frame",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.62,0.5),Size=UDim2.fromOffset(2,9),Rotation=45,BackgroundColor3=White,BorderSizePixel=0,ZIndex=34},collapse)
        local close=New("TextButton",{
            Position=UDim2.new(1,-29,0,4),Size=UDim2.fromOffset(23,22),
            BackgroundColor3=Color3.fromRGB(125,35,65),Text="X",
            TextColor3=White,TextSize=13,Font=Enum.Font.GothamBold,ZIndex=33
        },bar)
        Round(close,5)

        local stateButton=New("TextButton",{
            Name="UtilityStateButton",Position=UDim2.fromOffset(9,37),Size=UDim2.new(1,-18,0,23),
            BackgroundColor3=getEnabled() and Color3.fromRGB(120,50,210) or Color3.fromRGB(70,60,80),
            Text=getEnabled() and "ĐANG BẬT" or "ĐANG TẮT",TextColor3=White,
            TextSize=10,Font=Enum.Font.GothamBold,ZIndex=32
        },panel)
        Round(stateButton,6)

        local utilityTrack=New("TextButton",{
            Position=UDim2.fromOffset(10,72),Size=UDim2.new(1,-20,0,9),
            BackgroundColor3=Color3.fromRGB(67,55,78),BorderSizePixel=0,Text="",AutoButtonColor=false,ZIndex=32
        },panel)
        Round(utilityTrack,5)
        local utilityFill=New("Frame",{
            Name="UtilityFill",Size=UDim2.new(math.clamp(getValue()/500,0,1),0,1,0),
            BackgroundColor3=Purple,BorderSizePixel=0,ZIndex=33
        },utilityTrack)
        Round(utilityFill,5)

        local utilityMinus=New("TextButton",{
            Position=UDim2.fromOffset(10,94),Size=UDim2.fromOffset(34,27),
            BackgroundColor3=Color3.fromRGB(75,43,112),Text="−",
            TextColor3=White,TextSize=18,Font=Enum.Font.GothamBold,ZIndex=32
        },panel)
        Round(utilityMinus,6)
        local utilityBox=New("TextBox",{
            Name="UtilityValueBox",Position=UDim2.fromOffset(51,94),Size=UDim2.new(1,-102,0,27),
            BackgroundColor3=Color3.fromRGB(15,10,24),Text=tostring(getValue()),
            PlaceholderText="0-500",TextColor3=Color3.fromRGB(225,190,255),
            TextSize=13,Font=Enum.Font.GothamBold,ClearTextOnFocus=false,ZIndex=32
        },panel)
        Round(utilityBox,6)
        local utilityPlus=New("TextButton",{
            Position=UDim2.new(1,-44,0,94),Size=UDim2.fromOffset(34,27),
            BackgroundColor3=Color3.fromRGB(75,43,112),Text="+",
            TextColor3=White,TextSize=18,Font=Enum.Font.GothamBold,ZIndex=32
        },panel)
        Round(utilityPlus,6)

        local function SetUtilityNumber(v)
            v=math.clamp(math.floor((tonumber(v) or 0)+0.5),0,500)
            setValue(v)
            utilityBox.Text=tostring(v)
            utilityFill.Size=UDim2.new(v/500,0,1,0)
            RefreshMain()
        end
        Connect(utilityMinus.Activated:Connect(function() SetUtilityNumber(getValue()-10) end))
        Connect(utilityPlus.Activated:Connect(function() SetUtilityNumber(getValue()+10) end))
        Connect(utilityBox.FocusLost:Connect(function()
            local v=tonumber(utilityBox.Text)
            if v then SetUtilityNumber(v) else SetUtilityNumber(getValue()) end
        end))
        Connect(stateButton.Activated:Connect(function()
            setEnabled(not getEnabled())
            UpdateToggle()
        end))

        local utilityDragging=false
        local function SetUtilityFromX(x)
            local width=utilityTrack.AbsoluteSize.X
            if width>0 then SetUtilityNumber(((x-utilityTrack.AbsolutePosition.X)/width)*500) end
        end
        Connect(utilityTrack.InputBegan:Connect(function(input)
            if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
                utilityDragging=true
                SetUtilityFromX(input.Position.X)
            end
        end))
        local utilMove=UIS.InputChanged:Connect(function(input)
            if utilityDragging and (input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch) then
                SetUtilityFromX(input.Position.X)
            end
        end)
        local utilEnd=UIS.InputEnded:Connect(function(input)
            if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then utilityDragging=false end
        end)
        local dragging=false
        local dragInput
        local dragStart
        local dragOrigin
        local dragBegan=bar.InputBegan:Connect(function(input)
            if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
                dragging=true
                dragInput=input.UserInputType==Enum.UserInputType.Touch and input or nil
                dragStart=input.Position
                dragOrigin=panel.Position
            end
        end)
        local dragChanged=UIS.InputChanged:Connect(function(input)
            if dragging and (input.UserInputType==Enum.UserInputType.MouseMovement or input==dragInput) then
                local delta=input.Position-dragStart
                panel.Position=UDim2.new(dragOrigin.X.Scale,dragOrigin.X.Offset+delta.X,dragOrigin.Y.Scale,dragOrigin.Y.Offset+delta.Y)
            end
        end)
        local dragEnded=UIS.InputEnded:Connect(function(input)
            if input.UserInputType==Enum.UserInputType.MouseButton1 or input==dragInput then
                dragging=false
                dragInput=nil
            end
        end)
        panel.Destroying:Connect(function()
            utilMove:Disconnect()
            utilEnd:Disconnect()
            dragBegan:Disconnect()
            dragChanged:Disconnect()
            dragEnded:Disconnect()
        end)

        local expanded=true
        local function UpdateChevron()
            chevronA.Rotation=expanded and -45 or 45
            chevronB.Rotation=expanded and 45 or -45
        end
        UpdateChevron()
        Connect(collapse.Activated:Connect(function()
            expanded=not expanded
            panel:TweenSize(UDim2.fromOffset(220,expanded and 166 or 30),Enum.EasingDirection.Out,Enum.EasingStyle.Quad,0.16,true)
            UpdateChevron()
        end))
        Connect(close.Activated:Connect(function()
            if UtilityPanel==panel then UtilityPanel=nil UtilityPanelOwner=nil end
            panel:Destroy()
        end))
    end))

    UpdateToggle()
    RefreshMain()
    table.insert(MovementRows,row)
    return row
end

MakeControl(MovementPage,"CHẠY",3,
    function() return SpeedValue end,
    function(v) SpeedValue=v if SpeedOn then ApplyMovement() end end,
    function() return SpeedOn end,
    function(v) SpeedOn=v ApplyMovement() end
)

MakeControl(MovementPage,"NHẢY",61,
    function() return JumpValue end,
    function(v) JumpValue=v if JumpOn then ApplyMovement() end end,
    function() return JumpOn end,
    function(v) JumpOn=v ApplyMovement() end
)

MakeControl(MovementPage,"BAY",119,
    function() return FlyValue end,
    function(v) FlyValue=v end,
    function() return FlyOn end,
    function(v) SetFly(v) end
)

MovementPage.CanvasSize=UDim2.fromOffset(0,245)

-- NOCLIP: luu va khoi phuc CanCollide goc
local NoClipOriginal={}
local NoClipStepConnection
local NoClipButton
local function RestoreNoClip()
    for part,original in pairs(NoClipOriginal) do
        if part and part.Parent then pcall(function() part.CanCollide=original end) end
    end
    table.clear(NoClipOriginal)
end
local function ApplyNoClipToCharacter(char)
    if not char then return end
    for _,obj in ipairs(char:GetDescendants()) do
        if obj:IsA("BasePart") then
            if NoClipOriginal[obj]==nil then NoClipOriginal[obj]=obj.CanCollide end
            obj.CanCollide=false
        end
    end
end
local function SetNoClip(value)
    NoClipOn=value
    if NoClipStepConnection then NoClipStepConnection:Disconnect(); NoClipStepConnection=nil end
    if value then
        ApplyNoClipToCharacter(LP.Character)
        NoClipStepConnection=RunService.Stepped:Connect(function()
            if NoClipOn and LP.Character then ApplyNoClipToCharacter(LP.Character) end
        end)
    else
        RestoreNoClip()
    end
    if NoClipButton then
        NoClipButton.Text=value and "BẬT" or "TẮT"
        NoClipButton.BackgroundColor3=value and Color3.fromRGB(120,50,210) or Color3.fromRGB(70,60,80)
    end
end

local NoClipCard=New("Frame",{Position=UDim2.fromOffset(7,177),Size=UDim2.new(1,-14,0,48),BackgroundColor3=Color3.fromRGB(29,21,42),BorderSizePixel=0},MovementPage)
Round(NoClipCard,8)
New("TextLabel",{Position=UDim2.fromOffset(9,0),Size=UDim2.new(1,-85,1,0),BackgroundTransparency=1,Text="ĐI XUYÊN TƯỜNG",TextColor3=White,TextSize=11,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Left},NoClipCard)
NoClipButton=New("TextButton",{Position=UDim2.new(1,-68,0,11),Size=UDim2.fromOffset(58,26),BackgroundColor3=Color3.fromRGB(70,60,80),Text="TẮT",TextColor3=White,TextSize=10,Font=Enum.Font.GothamBold},NoClipCard)
Round(NoClipButton,7)
Connect(NoClipButton.Activated:Connect(function() SetNoClip(not NoClipOn) end))

--================================================
-- PLAYER PAGE UI
--================================================

local PlayerScroll = New("ScrollingFrame",{
    Position=UDim2.fromOffset(5,3),
    Size=UDim2.new(1,-10,1,-6),
    BackgroundTransparency=1,
    BorderSizePixel=0,
    ScrollBarThickness=3,
    ScrollBarImageColor3=Purple,
    CanvasSize=UDim2.fromOffset(0,370)
},PlayerPage)


local ESPButton
local InvisibilityCard
local InvisibilityButton
local TPList
local FollowList
local TPButton
local FollowButton
local TPDropButton
local FollowDropButton
local TPExpanded = false
local FollowExpanded = false


local function MakeSectionTitle(parent,text,y)
    return New("TextLabel",{
        Position=UDim2.fromOffset(7,y),
        Size=UDim2.new(1,-14,0,23),
        BackgroundTransparency=1,
        Text=text,
        TextColor3=Color3.fromRGB(220,190,255),
        TextSize=13,
        Font=Enum.Font.GothamBold,
        TextXAlignment=Enum.TextXAlignment.Left
    },parent)


end


local ESPCard = New("Frame",{
      Position=UDim2.fromOffset(5,3),
      Size=UDim2.new(1,-10,0,48),
      BackgroundColor3=Color3.fromRGB(29,21,42),
      BorderSizePixel=0
},PlayerScroll)
Round(ESPCard,9)


New("TextLabel",{
      Position=UDim2.fromOffset(10,0),
      Size=UDim2.new(1,-95,1,0),
      BackgroundTransparency=1,
      Text="ĐỊNH VỊ TẤT CẢ NGƯỜI CHƠI",
      TextColor3=White,
      TextSize=11,
      Font=Enum.Font.GothamBold,
      TextXAlignment=Enum.TextXAlignment.Left
},ESPCard)


ESPButton = New("TextButton",{
      Position=UDim2.new(1,-72,0,11),
      Size=UDim2.fromOffset(62,26),
      BackgroundColor3=Color3.fromRGB(70,60,80),
      Text="TẮT",
      TextColor3=White,
      TextSize=10,
      Font=Enum.Font.GothamBold
},ESPCard)
Round(ESPButton,7)


MakeSectionTitle(PlayerScroll,"DỊCH CHUYỂN - CHỌN NGƯỜI CHƠI",58)


TPDropButton = New("TextButton",{
    Position=UDim2.fromOffset(5,83),
    Size=UDim2.new(1,-10,0,32),
    BackgroundColor3=Color3.fromRGB(29,21,42),
    Text="  Chọn người chơi  ▼",
    TextColor3=White,
    TextSize=11,
    Font=Enum.Font.Gotham,
    TextXAlignment=Enum.TextXAlignment.Left
},PlayerScroll)
Round(TPDropButton,8)
Stroke(TPDropButton,Color3.fromRGB(90,55,130),1,0.5)

TPList = New("ScrollingFrame",{
    Position=UDim2.fromOffset(5,119),
    Size=UDim2.new(1,-10,0,0),
    BackgroundColor3=Color3.fromRGB(29,21,42),
    BorderSizePixel=0,
    ScrollBarThickness=3,
    ScrollBarImageColor3=Purple,
    CanvasSize=UDim2.fromOffset(0,0),
    Visible=false
},PlayerScroll)
Round(TPList,8)

TPButton = New("TextButton",{
    Position=UDim2.fromOffset(5,123),
    Size=UDim2.new(1,-10,0,34),
    BackgroundColor3=Color3.fromRGB(105,45,175),
    Text="DỊCH CHUYỂN",
    TextColor3=White,
    TextSize=12,
    Font=Enum.Font.GothamBold
},PlayerScroll)
Round(TPButton,8)

local FollowSectionTitle = MakeSectionTitle(PlayerScroll,"BÁM THEO",165)
FollowSectionTitle.Name = "FollowSectionTitle"

FollowDropButton = New("TextButton",{
    Position=UDim2.fromOffset(5,190),
    Size=UDim2.new(1,-10,0,32),
    BackgroundColor3=Color3.fromRGB(29,21,42),
    Text="  Chọn người chơi  ▼",
    TextColor3=White,
    TextSize=11,
    Font=Enum.Font.Gotham,
    TextXAlignment=Enum.TextXAlignment.Left
},PlayerScroll)
Round(FollowDropButton,8)
Stroke(FollowDropButton,Color3.fromRGB(90,55,130),1,0.5)

FollowList = New("ScrollingFrame",{
    Position=UDim2.fromOffset(5,226),
    Size=UDim2.new(1,-10,0,0),
    BackgroundColor3=Color3.fromRGB(29,21,42),
    BorderSizePixel=0,
    ScrollBarThickness=3,
    ScrollBarImageColor3=Purple,
    CanvasSize=UDim2.fromOffset(0,0),
    Visible=false
},PlayerScroll)
Round(FollowList,8)

FollowButton = New("TextButton",{
    Position=UDim2.fromOffset(5,230),
    Size=UDim2.new(1,-10,0,36),
    BackgroundColor3=Color3.fromRGB(70,60,80),
    Text="BẬT BÁM THEO",
    TextColor3=White,
    TextSize=12,
    Font=Enum.Font.GothamBold
},PlayerScroll)
Round(FollowButton,8)

local PlayerPageHint = New("TextLabel",{
    Position=UDim2.fromOffset(5,273),
    Size=UDim2.new(1,-10,0,30),
    BackgroundTransparency=1,
    Text="Danh sách tự cập nhật khi người chơi vào hoặc rời server.",
    TextColor3=Color3.fromRGB(145,125,165),
    TextSize=9,
    TextWrapped=true,
    Font=Enum.Font.Gotham
},PlayerScroll)

local function LayoutPlayerPage()
    local tpExtra = TPExpanded and 105 or 0
    local followExtra = FollowExpanded and 105 or 0

    TPList.Visible = TPExpanded
    TPList.Size = UDim2.new(1,-10,0,TPExpanded and 100 or 0)
    TPButton.Position = UDim2.fromOffset(5,123+tpExtra)

    FollowSectionTitle.Position = UDim2.fromOffset(7,165+tpExtra)
    FollowDropButton.Position = UDim2.fromOffset(5,190+tpExtra)
    FollowList.Position = UDim2.fromOffset(5,226+tpExtra)
    FollowList.Visible = FollowExpanded
    FollowList.Size = UDim2.new(1,-10,0,FollowExpanded and 100 or 0)
    FollowButton.Position = UDim2.fromOffset(5,230+tpExtra+followExtra)
    PlayerPageHint.Position = UDim2.fromOffset(5,273+tpExtra+followExtra)

    if InvisibilityCard then InvisibilityCard.Position=UDim2.fromOffset(5,310+tpExtra+followExtra) end
    PlayerScroll.CanvasSize = UDim2.fromOffset(0,365+tpExtra+followExtra)
end

-- TANG HINH: chi thay doi tren may nguoi chay script
local InvisibleOriginal={}
local InvisDescendantConnection
local function ApplyInvisible(char)
    if not char then return end
    for _,obj in ipairs(char:GetDescendants()) do
        if obj:IsA("BasePart") then
            if InvisibleOriginal[obj]==nil then InvisibleOriginal[obj]=obj.LocalTransparencyModifier end
            obj.LocalTransparencyModifier=0.75
        end
    end
end
local function RestoreInvisible()
    for part,original in pairs(InvisibleOriginal) do
        if part and part.Parent then pcall(function() part.LocalTransparencyModifier=original end) end
    end
    table.clear(InvisibleOriginal)
end
local function SetInvisible(value)
    InvisibleOn=value
    if InvisDescendantConnection then InvisDescendantConnection:Disconnect(); InvisDescendantConnection=nil end
    if value then
        ApplyInvisible(LP.Character)
        if LP.Character then InvisDescendantConnection=LP.Character.DescendantAdded:Connect(function(obj)
            if obj:IsA("BasePart") then
                if InvisibleOriginal[obj]==nil then InvisibleOriginal[obj]=obj.LocalTransparencyModifier end
                obj.LocalTransparencyModifier=0.75
            end
        end) end
    else
        RestoreInvisible()
    end
    if InvisibilityButton then
        InvisibilityButton.Text=value and "BẬT" or "TẮT"
        InvisibilityButton.BackgroundColor3=value and Color3.fromRGB(120,50,210) or Color3.fromRGB(70,60,80)
    end
end

InvisibilityCard=New("Frame",{Position=UDim2.fromOffset(5,310),Size=UDim2.new(1,-10,0,43),BackgroundColor3=Color3.fromRGB(29,21,42),BorderSizePixel=0},PlayerScroll)
Round(InvisibilityCard,8)
New("TextLabel",{Position=UDim2.fromOffset(9,0),Size=UDim2.new(1,-85,1,0),BackgroundTransparency=1,Text="TÀNG HÌNH",TextColor3=White,TextSize=11,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Left},InvisibilityCard)
InvisibilityButton=New("TextButton",{Position=UDim2.new(1,-68,0,8),Size=UDim2.fromOffset(58,26),BackgroundColor3=Color3.fromRGB(70,60,80),Text="TẮT",TextColor3=White,TextSize=10,Font=Enum.Font.GothamBold},InvisibilityCard)
Round(InvisibilityButton,7)
Connect(InvisibilityButton.Activated:Connect(function() SetInvisible(not InvisibleOn) end))

Connect(TPDropButton.Activated:Connect(function()
    TPExpanded = not TPExpanded
    LayoutPlayerPage()
end))

Connect(FollowDropButton.Activated:Connect(function()
    FollowExpanded = not FollowExpanded
    LayoutPlayerPage()
end))


--================================================
-- DISPLAY PAGE
--================================================

local function MakeDisplayToggle(parent,text,y,getState,setState)
    local card=New("Frame",{
        Position=UDim2.fromOffset(5,y),
        Size=UDim2.new(1,-10,0,25),
        BackgroundColor3=Color3.fromRGB(29,21,42),
        BorderSizePixel=0
    },parent)
    Round(card,7)
    New("TextLabel",{
        Position=UDim2.fromOffset(8,0),
        Size=UDim2.new(1,-75,1,0),
        BackgroundTransparency=1,
        Text=text,
        TextColor3=White,
        TextSize=10,
        Font=Enum.Font.GothamBold,
        TextXAlignment=Enum.TextXAlignment.Left
    },card)
    local b=New("TextButton",{
        Position=UDim2.new(1,-61,0,3),
        Size=UDim2.fromOffset(53,19),
        BackgroundColor3=Color3.fromRGB(70,60,80),
        Text="TẮT",
        TextColor3=White,
        TextSize=9,
        Font=Enum.Font.GothamBold
    },card)
    Round(b,5)
    local function refresh()
        b.Text=getState() and "BẬT" or "TẮT"
        b.BackgroundColor3=getState() and Color3.fromRGB(120,50,210) or Color3.fromRGB(70,60,80)
    end
    Connect(b.Activated:Connect(function()
        setState(not getState())
        refresh()
    end))
    refresh()
end

local OldLighting = {
    Brightness=Lighting.Brightness,
    Ambient=Lighting.Ambient,
    OutdoorAmbient=Lighting.OutdoorAmbient,
    ClockTime=Lighting.ClockTime,
    FogStart=Lighting.FogStart,
    FogEnd=Lighting.FogEnd
}

local function SetFullbright(value)
    FullbrightOn=value
    if value then
        Lighting.Brightness=3
        Lighting.Ambient=Color3.new(1,1,1)
        Lighting.OutdoorAmbient=Color3.new(1,1,1)
        Lighting.ClockTime=14
    else
        Lighting.Brightness=OldLighting.Brightness
        Lighting.Ambient=OldLighting.Ambient
        Lighting.OutdoorAmbient=OldLighting.OutdoorAmbient
        Lighting.ClockTime=OldLighting.ClockTime
    end
end

local function SetNoFog(value)
    NoFogOn=value
    if value then
        Lighting.FogStart=0
        Lighting.FogEnd=1000000
    else
        Lighting.FogStart=OldLighting.FogStart
        Lighting.FogEnd=OldLighting.FogEnd
    end
end

-- Broad client-visible object scanner. It deliberately does not use a fixed keyword list.
local ObjectESP={}
local ItemNameEnabled={}
local MonsterNameEnabled={}
local KnownItemNames={}
local KnownMonsterNames={}
local ItemNameList
local MonsterNameList
local RefreshTargetNameList

local function GetObjectPart(obj)
    if obj:IsA("BasePart") then return obj end
    if obj:IsA("Model") then return obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart",true) end
    if obj:IsA("Folder") or obj:IsA("Tool") then return obj:FindFirstChildWhichIsA("BasePart",true) end
end

local function HasInteraction(obj)
    return obj:FindFirstChildWhichIsA("ProximityPrompt",true) ~= nil
        or obj:FindFirstChildWhichIsA("ClickDetector",true) ~= nil
end

local function HasAnyTag(obj)
    local ok,tags=pcall(function() return CollectionService:GetTags(obj) end)
    return ok and #tags>0
end

local function CountParts(model)
    local count=0
    for _,d in ipairs(model:GetDescendants()) do if d:IsA("BasePart") then count+=1 end end
    return count
end

local function IsMonsterCandidate(obj)
    if not (obj:IsA("Model") or obj:IsA("Folder")) then
        return obj:IsA("BasePart") and HasAnyTag(obj)
    end
    if obj:IsA("Model") and Players:GetPlayerFromCharacter(obj) then return false end
    if obj==LP.Character then return false end
    if obj:FindFirstChildOfClass("Humanoid") then return true end
    if obj:FindFirstChildOfClass("AnimationController") then return true end
    for _,d in ipairs(obj:GetDescendants()) do
        if d:IsA("Motor6D") or d:IsA("AnimationController") then return true end
    end
    -- Catch custom rigs that use folders or unusual model names instead of Humanoids.
    local count=CountParts(obj)
    local hasUnanchored=false
    for _,d in ipairs(obj:GetDescendants()) do
        if d:IsA("BasePart") and not d.Anchored then hasUnanchored=true; break end
    end
    if count>=4 and (obj:IsA("Model") and obj.PrimaryPart~=nil or HasAnyTag(obj) or hasUnanchored) then return true end
    return false
end

local function IsItemCandidate(obj)
    if obj:IsA("Tool") then return true end
    if obj:IsA("BasePart") then return HasInteraction(obj) or HasAnyTag(obj) end
    if not (obj:IsA("Model") or obj:IsA("Folder")) then return false end
    if IsMonsterCandidate(obj) then return false end
    if HasInteraction(obj) or HasAnyTag(obj) then return true end
    -- Broad fallback: multi-part world models/folders, even when their names are unusual.
    return CountParts(obj)>=2
end

local function RemoveObjectESP(obj)
    local record=ObjectESP[obj]
    if record then
        pcall(function() if record.billboard then record.billboard:Destroy() end end)
        pcall(function() if record.highlight then record.highlight:Destroy() end end)
        ObjectESP[obj]=nil
    end
end

local function ClearObjectESP(kind)
    for obj,record in pairs(ObjectESP) do
        if not kind or record.kind==kind then RemoveObjectESP(obj) end
    end
end

local function AddObjectESP(obj,kind)
    if not obj or not obj.Parent or ObjectESP[obj] then return end
    local name=obj.Name
    if kind=="ITEM" and ItemNameEnabled[name]==false then return end
    if kind=="MONSTER" and MonsterNameEnabled[name]==false then return end
    local part=GetObjectPart(obj)
    if not part then return end

    local highlight=New("Highlight",{
        Name="NOVA_"..kind.."_Highlight",
        Adornee=obj,
        FillColor=kind=="ITEM" and Color3.fromRGB(65,170,255) or Color3.fromRGB(255,75,90),
        OutlineColor=kind=="ITEM" and Color3.fromRGB(150,220,255) or Color3.fromRGB(255,190,190),
        FillTransparency=0.78,
        OutlineTransparency=0.08,
        DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
    },workspace)
    local billboard=New("BillboardGui",{
        Name="NOVA_"..kind.."_ESP",Adornee=part,Size=UDim2.fromOffset(135,24),
        StudsOffset=Vector3.new(0,2,0),AlwaysOnTop=true,MaxDistance=0
    },GUI)
    New("TextLabel",{
        Size=UDim2.fromScale(1,1),BackgroundTransparency=1,
        Text=(kind=="ITEM" and "◆ " or "! ")..name,
        TextColor3=kind=="ITEM" and Color3.fromRGB(100,220,255) or Color3.fromRGB(255,110,120),
        TextStrokeColor3=Color3.new(0,0,0),TextStrokeTransparency=0,TextSize=11,Font=Enum.Font.GothamBold
    },billboard)
    ObjectESP[obj]={billboard=billboard,highlight=highlight,kind=kind,name=name}
end

local function AddNameToList(kind,name)
    local known=kind=="ITEM" and KnownItemNames or KnownMonsterNames
    local states=kind=="ITEM" and ItemNameEnabled or MonsterNameEnabled
    if known[name] then return end
    known[name]=true
    if states[name]==nil then states[name]=true end
    if RefreshTargetNameList then RefreshTargetNameList(kind) end
end

local function ScanObjectESP()
    if not ItemESPOn and not MonsterESPOn then return end
    for _,obj in ipairs(workspace:GetDescendants()) do
        if MonsterESPOn and IsMonsterCandidate(obj) then
            AddNameToList("MONSTER",obj.Name)
            AddObjectESP(obj,"MONSTER")
        elseif ItemESPOn and IsItemCandidate(obj) then
            AddNameToList("ITEM",obj.Name)
            AddObjectESP(obj,"ITEM")
        end
    end
    for obj,record in pairs(ObjectESP) do
        if not obj.Parent then RemoveObjectESP(obj) end
    end
end

local function SetItemESP(value)
    ItemESPOn=value
    if not value then ClearObjectESP("ITEM") else ScanObjectESP() end
end
local function SetMonsterESP(value)
    MonsterESPOn=value
    if not value then ClearObjectESP("MONSTER") else ScanObjectESP() end
end

MakeDisplayToggle(DisplayPage,"TĂNG ĐỘ SÁNG",2,function() return FullbrightOn end,SetFullbright)
MakeDisplayToggle(DisplayPage,"TẮT SƯƠNG MÙ",31,function() return NoFogOn end,SetNoFog)
MakeDisplayToggle(DisplayPage,"ĐỊNH VỊ VẬT PHẨM",60,function() return ItemESPOn end,SetItemESP)
MakeDisplayToggle(DisplayPage,"ĐỊNH VỊ QUÁI VẬT",89,function() return MonsterESPOn end,SetMonsterESP)

local function MakeTargetList(parent,title,y,kind)
    New("TextLabel",{Position=UDim2.fromOffset(7,y),Size=UDim2.new(1,-14,0,20),BackgroundTransparency=1,Text=title,TextColor3=Color3.fromRGB(220,190,255),TextSize=11,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Left},parent)
    local list=New("ScrollingFrame",{Position=UDim2.fromOffset(5,y+21),Size=UDim2.new(1,-10,0,95),BackgroundColor3=Color3.fromRGB(24,17,35),BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=Purple,CanvasSize=UDim2.fromOffset(0,0)},parent)
    Round(list,7)
    return list
end

ItemNameList=MakeTargetList(DisplayPage,"DANH SÁCH VẬT PHẨM",120,"ITEM")
MonsterNameList=MakeTargetList(DisplayPage,"DANH SÁCH QUÁI VẬT",240,"MONSTER")
DisplayPage.CanvasSize=UDim2.fromOffset(0,365)

RefreshTargetNameList=function(kind)
    local list=kind=="ITEM" and ItemNameList or MonsterNameList
    local known=kind=="ITEM" and KnownItemNames or KnownMonsterNames
    local states=kind=="ITEM" and ItemNameEnabled or MonsterNameEnabled
    for _,child in ipairs(list:GetChildren()) do if child:IsA("TextButton") or child:IsA("TextLabel") then child:Destroy() end end
    local names={}
    for name in pairs(known) do table.insert(names,name) end
    table.sort(names,function(a,b) return a:lower()<b:lower() end)
    for i,name in ipairs(names) do
        local enabled=states[name]~=false
        local b=New("TextButton",{Position=UDim2.fromOffset(4,(i-1)*29+3),Size=UDim2.new(1,-8,0,25),BackgroundColor3=enabled and Color3.fromRGB(65,40,100) or Color3.fromRGB(48,42,55),Text=name..(enabled and "   ON" or "   OFF"),TextColor3=White,TextSize=10,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left},list)
        Round(b,5)
        b.Activated:Connect(function()
            states[name]=not (states[name]~=false)
            if states[name]==false then
                for obj,record in pairs(ObjectESP) do if record.kind==kind and record.name==name then RemoveObjectESP(obj) end end
            else
                ScanObjectESP()
            end
            RefreshTargetNameList(kind)
        end)
    end
    list.CanvasSize=UDim2.fromOffset(0,math.max(#names*29+5,10))
end

RefreshTargetNameList("ITEM")
RefreshTargetNameList("MONSTER")

task.spawn(function()
    while not Dead and GUI.Parent do
        task.wait(3)
        pcall(ScanObjectESP)
    end
end)

--================================================
-- SETTINGS: GUI SIZE
--================================================
local SettingsFile="NOVA_HUB_V1_SETTINGS.json"
local WidthValue=85
local HeightValue=190
local function LoadSavedSize()
    if type(isfile)=="function" and type(readfile)=="function" then
        local ok,exists=pcall(isfile,SettingsFile)
        if ok and exists then
            local readOk,data=pcall(readfile,SettingsFile)
            if readOk and type(data)=="string" then
                local decodeOk,decoded=pcall(function() return HttpService:JSONDecode(data) end)
                if decodeOk and type(decoded)=="table" then
                    WidthValue=math.clamp(tonumber(decoded.width) or 85,40,100)
                    HeightValue=math.clamp(tonumber(decoded.height) or 190,150,500)
                end
            end
        end
    end
end
LoadSavedSize()
Panel.Size=UDim2.new(WidthValue/100,0,0,HeightValue)

New("TextLabel",{Position=UDim2.fromOffset(7,3),Size=UDim2.new(1,-14,0,22),BackgroundTransparency=1,Text="KÍCH THƯỚC GIAO DIỆN",TextColor3=Color3.fromRGB(220,190,255),TextSize=12,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Left},SettingsPage)
local WidthBox=New("TextBox",{Position=UDim2.new(0,7,0,30),Size=UDim2.new(0.48,-8,0,30),BackgroundColor3=Color3.fromRGB(25,17,36),Text=tostring(WidthValue),PlaceholderText="Rộng (%)",TextColor3=White,TextSize=12,Font=Enum.Font.GothamBold,ClearTextOnFocus=false},SettingsPage)
Round(WidthBox,6)
local HeightBox=New("TextBox",{Position=UDim2.new(0.52,1,0,30),Size=UDim2.new(0.48,-8,0,30),BackgroundColor3=Color3.fromRGB(25,17,36),Text=tostring(HeightValue),PlaceholderText="Cao (px)",TextColor3=White,TextSize=12,Font=Enum.Font.GothamBold,ClearTextOnFocus=false},SettingsPage)
Round(HeightBox,6)
local function ApplySize()
    WidthValue=math.clamp(tonumber(WidthBox.Text) or WidthValue,40,100)
    HeightValue=math.clamp(tonumber(HeightBox.Text) or HeightValue,150,500)
    WidthBox.Text=tostring(WidthValue)
    HeightBox.Text=tostring(HeightValue)
    Panel.Size=UDim2.new(WidthValue/100,0,0,HeightValue)
end
local function MakeSettingsButton(text,y,color)
    local b=New("TextButton",{Position=UDim2.fromOffset(7,y),Size=UDim2.new(1,-14,0,27),BackgroundColor3=color,Text=text,TextColor3=White,TextSize=10,Font=Enum.Font.GothamBold},SettingsPage)
    Round(b,6)
    return b
end
local ApplySizeButton=MakeSettingsButton("ÁP DỤNG",68,Color3.fromRGB(90,45,140))
local SaveSizeButton=MakeSettingsButton("LƯU",101,Color3.fromRGB(115,55,180))
local DefaultSizeButton=MakeSettingsButton("MẶC ĐỊNH",134,Color3.fromRGB(65,50,80))
Connect(ApplySizeButton.Activated:Connect(ApplySize))
Connect(SaveSizeButton.Activated:Connect(function()
    ApplySize()
    if type(writefile)=="function" then
        local ok=pcall(writefile,SettingsFile,HttpService:JSONEncode({width=WidthValue,height=HeightValue}))
        SaveSizeButton.Text=ok and "ĐÃ LƯU" or "DELTA KHÔNG HỖ TRỢ LƯU"
    else
        SaveSizeButton.Text="DELTA KHÔNG HỖ TRỢ LƯU"
    end
    task.delay(1.5,function() if SaveSizeButton.Parent then SaveSizeButton.Text="LƯU" end end)
end))
Connect(DefaultSizeButton.Activated:Connect(function()
    WidthValue=85; HeightValue=190
    WidthBox.Text="85"; HeightBox.Text="190"
    ApplySize()
end))
SettingsPage.CanvasSize=UDim2.fromOffset(0,175)

--================================================
-- PLAYER LISTS
--================================================

local function PlayerLabel(player)
      return player.DisplayName.."        @"..player.Name
end


local function ClearPlayerButtons(list)
      for _,child in ipairs(list:GetChildren()) do
            if child:IsA("TextButton") then
                  child:Destroy()
            end
      end
end


local RefreshLists


local function MakePlayerList(list,selected,setSelected)
      ClearPlayerButtons(list)


      local available = {}


      for _,player in ipairs(Players:GetPlayers()) do
            if player ~= LP then
                  table.insert(available,player)
            end
      end


table.sort(available,function(a,b)
      return a.Name:lower() < b.Name:lower()
end)


for i,player in ipairs(available) do
      local chosen = selected == player


      local button = New("TextButton",{
         Position=UDim2.fromOffset(5,(i-1)*34+4),
         Size=UDim2.new(1,-10,0,29),
         BackgroundColor3=chosen
                and Color3.fromRGB(100,45,155)
                or Color3.fromRGB(45,34,58),
         Text=PlayerLabel(player),
         TextColor3=White,
         TextSize=11,
         Font=Enum.Font.Gotham,
         TextXAlignment=Enum.TextXAlignment.Left
      },list)


      Round(button,6)


      button.Activated:Connect(function()
         setSelected(player)
         if list == TPList then
               TPExpanded = false
         else
               FollowExpanded = false
         end
         LayoutPlayerPage()
         RefreshLists()
      end)
end


if #available == 0 then
      local empty = New("TextLabel",{
         Position=UDim2.fromOffset(5,5),
         Size=UDim2.new(1,-10,0,28),
         BackgroundTransparency=1,
         Text="Chưa có người chơi khác",
         TextColor3=Color3.fromRGB(160,145,175),
         TextSize=11,
         Font=Enum.Font.Gotham
      },list)
end


      list.CanvasSize=UDim2.fromOffset(0,math.max(#available*34+5,40))
end


RefreshLists = function()
      if Dead then return end


      if SelectedTP and SelectedTP.Parent ~= Players then
            SelectedTP = nil
      end


      if SelectedFollow and SelectedFollow.Parent ~= Players then
            SelectedFollow = nil
      end


      MakePlayerList(TPList,SelectedTP,function(p)
            SelectedTP=p
      end)


      MakePlayerList(FollowList,SelectedFollow,function(p)
            SelectedFollow=p
      end)

      TPDropButton.Text = SelectedTP
            and ("  "..SelectedTP.DisplayName.."  ▼")
            or "  Chọn người chơi  ▼"

      FollowDropButton.Text = SelectedFollow
            and ("  "..SelectedFollow.DisplayName.."  ▼")
            or "  Chọn người chơi  ▼"
end


LayoutPlayerPage()
RefreshLists()


--================================================
-- TELEPORT - ONE TIME ONLY
--================================================

Connect(TPButton.Activated:Connect(function()
      local target = SelectedTP
      if not target or target.Parent ~= Players then
            TPButton.Text = "HÃY CHỌN NGƯỜI CHƠI"
            task.delay(1.2,function()
               if TPButton.Parent then
                     TPButton.Text = "DỊCH CHUYỂN"
               end
            end)
            return
      end


      local targetChar = target.Character
      local targetRoot = targetChar and
targetChar:FindFirstChild("HumanoidRootPart")
      local _,myHum,myRoot = GetCharacter()


      if not targetRoot or not myRoot then
            TPButton.Text = "KHÔNG TÌM THẤY MỤC TIÊU"
            task.delay(1.2,function()
                  if TPButton.Parent then
                        TPButton.Text = "DỊCH CHUYỂN"
                  end
            end)
            return
      end


      -- Dịch chuyển đúng một lần đến vị trí hiện tại
      myRoot.CFrame = targetRoot.CFrame * CFrame.new(0,0,3)
      myRoot.AssemblyLinearVelocity = Vector3.zero


      TPButton.Text = "ĐÃ DỊCH CHUYỂN"
      task.delay(1,function()
            if TPButton.Parent then
                  TPButton.Text = "DỊCH CHUYỂN"
            end
      end)
end))


--================================================
-- FOLLOW / HEAD SIT STYLE
--================================================

local function UpdateFollowButton()
      FollowButton.Text = FollowOn and "TẮT BÁM THEO" or "BẬT BÁM THEO"
      FollowButton.BackgroundColor3 = FollowOn
            and Color3.fromRGB(160,45,75)
            or Color3.fromRGB(70,60,80)
end


StopFollow = function()


      FollowOn = false


      if FollowConnection then
            FollowConnection:Disconnect()
            FollowConnection = nil
      end


      UpdateFollowButton()
end


local function StartFollow()
      if not SelectedFollow or SelectedFollow.Parent ~= Players then
            FollowButton.Text = "HÃY CHỌN NGƯỜI CHƠI"
            task.delay(1.2,function()
               if FollowButton.Parent then
                     UpdateFollowButton()
               end
            end)
            return
      end


      if FlyOn then
            SetFly(false)
      end


      if FollowConnection then
            FollowConnection:Disconnect()
            FollowConnection = nil
      end


      FollowOn = true
      UpdateFollowButton()


      FollowConnection = RunService.Heartbeat:Connect(function()
            if not FollowOn then return end


            local target = SelectedFollow
            if not target or target.Parent ~= Players then
               StopFollow()
               return


             end


             local targetChar = target.Character
             local targetRoot = targetChar and
targetChar:FindFirstChild("HumanoidRootPart")
             local targetHum = targetChar and
targetChar:FindFirstChildOfClass("Humanoid")
             local targetHead = targetChar and targetChar:FindFirstChild("Head")


             local _,myHum,myRoot = GetCharacter()


             if not targetRoot or not targetHum or not myRoot or not myHum then
                   return
             end


             -- Đặt nhân vật phía trên đầu mục tiêu
             local height = targetHead
                 and (targetHead.Size.Y/2 + myHum.HipHeight + 1)
                 or (targetHum.HipHeight + myHum.HipHeight + 2)


             local position = targetRoot.CFrame * CFrame.new(0,height,0)


             myRoot.CFrame = position
             myRoot.AssemblyLinearVelocity = Vector3.zero
             myRoot.AssemblyAngularVelocity = Vector3.zero
      end)
end


Connect(FollowButton.Activated:Connect(function()
      if FollowOn then
             StopFollow()
      else
             StartFollow()
      end
end))


--================================================
-- PLAYER ESP / ĐỊNH VỊ
--================================================


local ESPObjects = {}


local function RemoveESP(player)
      local gui = ESPObjects[player]
      if gui then
            pcall(function() gui:Destroy() end)
            ESPObjects[player] = nil
      end
end


local function CreateESP(player)
      if not ESPOn or player == LP then return end


      local char = player.Character
      if not char then return end


      local head = char:FindFirstChild("Head")
      if not head then return end


      local existing = head:FindFirstChild("NOVA_PlayerESP")
      if existing then
            ESPObjects[player] = existing
            return
      end


      RemoveESP(player)


      local billboard = New("BillboardGui",{
            Name="NOVA_PlayerESP",
            Adornee=head,
            Size=UDim2.fromOffset(180,45),
            StudsOffset=Vector3.new(0,2.7,0),
            AlwaysOnTop=true,
            MaxDistance=1000
      },head)


      local label = New("TextLabel",{
            Size=UDim2.fromScale(1,1),
            BackgroundTransparency=1,
            Text=player.DisplayName,


             TextColor3=White,
             TextStrokeColor3=Color3.new(0,0,0),
             TextStrokeTransparency=0,
             TextSize=13,
             Font=Enum.Font.GothamBold,
             TextWrapped=true
      },billboard)


      ESPObjects[player] = billboard
end


local function SetESP(value)
      ESPOn = value


      ESPButton.Text = value and "BẬT" or "TẮT"
      ESPButton.BackgroundColor3 = value
             and Color3.fromRGB(120,50,210)
             or Color3.fromRGB(70,60,80)


      if not value then
             for player in pairs(ESPObjects) do
                   RemoveESP(player)
             end
      else
             for _,player in ipairs(Players:GetPlayers()) do
                   CreateESP(player)
             end
      end
end


Connect(ESPButton.Activated:Connect(function()
      SetESP(not ESPOn)
end))


-- Cập nhật tên và máu
local espTimer = 0


Connect(RunService.Heartbeat:Connect(function(dt)
      if not ESPOn then return end


    espTimer += dt
    if espTimer < 0.2 then return end
    espTimer = 0


    for _,player in ipairs(Players:GetPlayers()) do
          if player ~= LP then
                local char = player.Character
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                local head = char and char:FindFirstChild("Head")


                if head then
                       if not ESPObjects[player]
                       or not ESPObjects[player].Parent then
                             CreateESP(player)
                       end


                       local gui = ESPObjects[player]
                       local label = gui and gui:FindFirstChildOfClass("TextLabel")


                       if label then
                             if hum then
                                    label.Text = player.DisplayName
                                       .. "\nMáu: "
                                       .. math.floor(hum.Health)
                                       .. "/" .. math.floor(hum.MaxHealth)
                             else
                                    label.Text = player.DisplayName
                             end
                       end
                else
                       RemoveESP(player)
                end
          end
    end
end))


--================================================
-- PLAYER JOIN / LEAVE
--================================================


Connect(Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function()
          task.wait(0.5)
          if ESPOn then
                CreateESP(player)
          end
    end)


    task.delay(0.5,RefreshLists)
end))


Connect(Players.PlayerRemoving:Connect(function(player)
    RemoveESP(player)


    if SelectedTP == player then
          SelectedTP = nil
    end


    if SelectedFollow == player then
          SelectedFollow = nil
          if FollowOn then
                StopFollow()
          end
    end


    task.defer(RefreshLists)
end))


-- Refresh dự phòng để cập nhật danh sách
task.spawn(function()
    while not Dead and GUI.Parent do
        task.wait(3)
        RefreshLists()
    end
end)


--================================================
-- RESPAWN
--================================================


Connect(LP.CharacterAdded:Connect(function()
    task.wait(0.7)
    if Dead then return end


    ApplyMovement()


    if FlyOn then
          StartFly()
    end
    if NoClipOn then SetNoClip(true) end
    if InvisibleOn then SetInvisible(true) end
end))


--================================================
-- FULL CLOSE
--================================================

local function DestroyHub()
    if Dead then return end
    Dead = true


    FlyOn = false
    StopFly()
    StopFollow()
    SetESP(false)
    SetNoClip(false)
    SetInvisible(false)
    SetFullbright(false)
    SetNoFog(false)
    SetItemESP(false)
    SetMonsterESP(false)


    for _,c in ipairs(Connections) do
          pcall(function()
               c:Disconnect()
          end)
    end


    table.clear(Connections)


    local _,hum = GetCharacter()
    if hum then
          hum.WalkSpeed = 16
          hum.JumpPower = 50
          hum.AutoRotate = true
    end


    GUI:Destroy()


end


Connect(Close.Activated:Connect(DestroyHub))


ApplyMovement()
UpdateFollowButton()
ShowTab("Movement")


print("NOVA HUB V1 - NOVA REBORN loaded")
