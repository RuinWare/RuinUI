local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/RuinWare/RuinUI/refs/heads/main/Library.lua?token=GHSAT0AAAAAAEQ57ERRTVD5UVWRHR7UIE522Y66CNQ"))()

local window = Library:CreateWindow({
    name = "Test",
    subtitle = "testing",
    icon = 102709320603376,
})

local fabrictab = window:CreateTab({
    name = "Fabric",
    icon = 120597962040224,
})

local ve = fabrictab:CreateTabSection({
    name = "Value Elements",
    icon = 130515857256476,
})
ve:CreateLeftRow()
ve:CreateSection({ name = "Toggles", })

ve:CreateToggle({
    name = "Toggle",
    value = false,
    callback = function(v)
      print(v)
    end,
})

ve:CreateToggle({
    name = "Toggle w/ mb and kb",
    value = false,
    haveKeybinds = true,
    haveMB = true,
    callback = function(v)
      print(v)
    end,
})

local vetwc = ve:CreateToggle({
    name = "Toggle w/ children",
    value = false,
    callback = function(v)
      print(v)
    end,
})

vetwc:CreateToggle({
    WhenOn = true,
    name = "child",
    value = false,
    callback = function(v)
      print(v)
    end,
})

ve:CreateRightRow()

ve:CreateSection({ name = "Buttons", })

ve:CreateButton({
      name = "Button",
      callback = function()
          print("button clicked")
      end,
  })
tab:CreateButton({
      name = "Button",
      haveKeybinds = true,
      haveMB = true,
      callback = function()
          print("button clicked")
      end,
  })
ve:CreateLeftRow()
ve:CreateSection({ name = "Sliders", })

ve:CreateSlider({
      name = "Slider",
      range = { 0, 120 },
      increment = 0.01,
      value = 10,
      callback = function(v)
          print("Slider:", v)
      end,
  })

ve:CreateRightRow()
ve:CreateSection({ name = "Dropdowns", })

ve:CreateDropdown({
      name = "DropDown",
      multiSelect = false,
      options = { "option 1", "option 2", "option 3" },
      value = "option 1",
      callback = function(selected)
          print("Dropdown:", selected)
      end,
  })

ve:CreateDropdown({
      name = "MultiSelect",
      multiSelect = true,
      options = { "option 1", "option 2", "option 3" },
      value = { "option 1", "option 2" },
      callback = function(selected)
          print("Dropdown:", selected)         -- a string
      end,
  })

ve:CreateLeftRow()
ve:CreateSection({ name = "Inputs", })

ve:CreateInput({
      name = "Input",
      value = "16",
      placeholder = "Enter a number",
      callback = function(text)
          print("Committed:", text)
      end,
  })

ve:CreateRightRow()
ve:CreateSection({ name = "Keybinds", })

tab:CreateKeybind({
      name = "Keybind",
      value = Enum.KeyCode.LeftShift,
      callback = function(key)
          print("Pressed", key)          -- Enum.KeyCode.LeftShift
      end,
  })

ve:CreateLeftRow()
ve:CreateSection({ name = "Color Pickers", })
