{
  description = "SQLite sandbox environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        buildInputs = [
          pkgs.sqlite
          pkgs.sqlite-utils  # SQLiteをCLIで便利に操作するツール
          pkgs.litecli       # 補完・ハイライト付きのSQLiteクライアント
        ];

        shellHook = ''
          echo "--- SQLite Sandbox ---"
          echo "sqlite3  : $(sqlite3 --version)"
          echo ""
          echo "Commands:"
          echo "  sqlite3 <file.db>          -- open or create a database"
          echo "  sqlite-utils insert ...    -- insert JSON/CSV data"
          echo "  litecli <file.db>          -- interactive client with autocomplete"
        '';
      };
    };
}
