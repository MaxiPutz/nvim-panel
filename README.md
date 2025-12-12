# panel.nvim

`panel.nvim` is a minimal **command panel / launcher** for Neovim.

It opens a simple scratch buffer inside a **normal split or tab** and lets you trigger actions via **single-key shortcuts**.

No floating windows.  
No UI framework.  
Just text, splits and keymaps.

---

## Philosophy

- ❌ No floating windows
- ❌ No layout engine
- ❌ No HTML / DOM abstraction
- ✅ Pure Neovim primitives
- ✅ Predictable behavior
- ✅ User controls layout

Think of it as:

- a **command palette**
- a **launcher**
- a lightweight alternative to **which-key** for custom workflows

---

## How it works

1. You define a list of panel items via `panel.setup()`
2. Each item has:
   - `trigger` — a single key to activate the action
   - `desc` — text shown inside the panel buffer
   - `action` — function executed when the trigger is pressed
3. `panel.open()` renders the descriptions into a **scratch buffer**
4. All keymaps are **buffer-local** and only active while the panel is open

> **Important:**  
> `panel.nvim` does **not** manage splits or tabs.  
> This is intentional.  
> You decide **where** the panel opens (tab, split, vsplit).

---

## Installation (lazy.nvim)

```lua
return {
  dir = "/Users/max/workspace/panel",

  dependencies = {
    { "MunifTanjim/nui.nvim" },
    { "nvim-telescope/telescope.nvim" },
    { "nvim-lua/plenary.nvim" },
  },

  config = function()
    local panel = require("panel")

    panel.setup({
      list = {
        {
          trigger = "e",
          desc = "e → File Explorer (nvim-tree)",
          action = function()
            vim.cmd("close")
            vim.cmd("NvimTreeOpen")
          end,
        },
        {
          trigger = "f",
          desc = "f → Find Files (Telescope)",
          action = function()
            vim.cmd("close")
            require("telescope.builtin").find_files()
          end,
        },
        {
          trigger = "t",
          desc = "t → Terminal",
          action = function()
            vim.cmd("close")
            vim.cmd("terminal")
          end,
        },
      },
    })

    vim.keymap.set("n", "<leader>t", function()
      vim.cmd("tabnew")
      panel.open()
    end, { desc = "Open Panel in new tab" })

    vim.keymap.set("n", "<leader>v", function()
      vim.cmd("vsplit")
      vim.cmd("wincmd l")
      panel.open()
    end, { desc = "Open Panel (vertical split)" })

    vim.keymap.set("n", "<leader>h", function()
      vim.cmd("split")
      vim.cmd("wincmd j")
      panel.open()
    end, { desc = "Open Panel (horizontal split)" })
  end,
}
```

---

## Recommended Usage Pattern

`panel.nvim` works best as a **launcher**.

Typical flow:

1. Open panel
2. Select an action
3. Panel closes
4. Target UI takes over (Explorer, Telescope, Terminal, …)

This avoids focus issues and keeps behavior predictable.

---

## What panel.nvim is NOT

- ❌ A file explorer
- ❌ A floating UI
- ❌ A layout manager
- ❌ A replacement for Telescope or lazygit

---

## Roadmap (Ideas)

- Centered / styled text rendering
- Resize-aware re-rendering
- Highlighted triggers
- Optional floating mode
- Cursor-based navigation (j/k + Enter)

---

## License

MIT
