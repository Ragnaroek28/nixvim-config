_: {
  flake.modules.nixvim.autoCmd = _: {
    autoCmd = [
      {
        event = "FileType";
        pattern = "qml";
        command = "setlocal indentexpr=";
      }
      {
        event = "FileType";
        pattern = [
          "c"
          "cpp"
          "objc"
          "objcpp"
        ];
        callback.__raw = ''
          function()
            vim.opt_local.expandtab = true
            vim.opt_local.shiftwidth = 2
            vim.opt_local.tabstop = 2
            vim.opt_local.softtabstop = 2
            vim.opt_local.cindent = true
          end
        '';
      }
    ];
  };
}
