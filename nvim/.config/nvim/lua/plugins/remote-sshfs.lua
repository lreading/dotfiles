-- pacman -S sshfs
return {
    "nosduco/remote-sshfs.nvim",
    dependencies = {
        "nvim-telescope/telescope.nvim",
        "nvim-lua/plenary.nvim",
    },
    config = function()
        require("remote-sshfs").setup({})
        require("telescope").load_extension("remote-sshfs")
    end,
    cmd = {
        "RemoteSSHFSConnect",
        "RemoteSSHFSDisconnect",
        "RemoteSSHFSEdit",
        "RemoteSSHFSReload",
        "RemoteSSHFSFindFiles",
        "RemoteSSHFSLiveGrep",
    },
    keys = {
        {
            "<leader>rs",
            "<cmd>RemoteSSHFSConnect<cr>",
            desc = "Connect to remote server",
        },
    },
}
