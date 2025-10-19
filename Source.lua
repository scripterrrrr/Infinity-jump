local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

humanoid.Jumping:Connect(function()
  wait(0.1) 
  if humanoid.Health > 0 and humanoid.PlatformStand == false then
    humanoid:ChangeState(Enum.HumanoidStateType.Landed)
  end
end)
