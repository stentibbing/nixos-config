{ inputs, ... }:
{
	imports = [ inputs.home-manager.nixosModules.home-manager ];

	home-manager.useGlobalPkgs = true;
	home-manager.useUserPackages = true;
	home-manager.backupFileExtension = "backup";

	home-manager.users.sten = { pkgs, ...}: {
		home.packages = with pkgs; [ 
			# fonts
			nerd-fonts.iosevka 
			# cli utilities
			magic-wormhole 
			ripgrep 
			fd
			tree-sitter
			curl
			wget
			# secrets
			bitwarden-cli
			bitwarden-desktop
			# compilers
			gcc
			go
			#language servers
			bash-language-server
			clang-tools
			gopls
			lua-language-server
			svelte-language-server
			vscode-langservers-extracted
			typescript-language-server
			lemminx
			# formatters
			prettierd	
			libxml2
		];

		imports = [
			../home/zsh
			../home/tmux
			../home/alacritty
			../home/neovim
		];
		
		programs.starship = {
			enable = true;
			enableZshIntegration = true;
		}; 

		programs.zoxide = {
			enable = true;
			enableZshIntegration = true;
		};

		programs.npm = {
			enable = true;
			package = pkgs.nodejs_22;
		};

		programs.git = {
			enable = true;
			settings.user = {
				name = "Sten Tibbing";
				email = "sten.tibbing@gmail.com";
			};
		};

		# Bitwarden desktop acts as the SSH agent (enable it in the app: Settings > SSH agent)
		programs.ssh = {
			enable = true;
			enableDefaultConfig = false;
			settings."Host *".IdentityAgent = "~/.bitwarden-ssh-agent.sock";
		};

		programs.bat.enable = true;
		programs.yazi.enable = true;
		programs.claude-code.enable = true;

		fonts.fontconfig.enable = true;

		home.stateVersion = "26.11";
	};
}
