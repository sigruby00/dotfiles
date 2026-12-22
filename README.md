# dotfiles

GNU Stow로 Zsh, tmux, Neovim을 연결합니다. macOS에서만 AeroSpace와 Kitty 설정을 연결합니다.
Kitty는 두 프로필 모두에서 `~/.config/kitty`를 저장소의 `.config/kitty`에 연결합니다.
기본 테마는 Vague입니다. 기존 Kitty 설정이 있으면 `./run_stow.sh --backup`으로 먼저 백업하고 연결하세요.

현재 Mac과의 호환성을 위해 `.config/nvim`, `.config/aerospace`, `~/theme.tmux` 경로를 유지합니다.

## 처음 설치하기

Git과 Bash가 필요합니다. Mac은 Homebrew를 먼저 설치하세요. Linux에서는 apt-get 또는 pacman을 사용합니다.
일반 사용자 계정으로 실행하세요. Linux 패키지 설치 단계에서 필요한 경우에만 sudo를 호출합니다.

```bash
git clone https://github.com/sigruby00/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh --dry-run
./install.sh
```

기존 파일이나 디렉터리와 충돌하면 중단합니다. 목록을 확인한 후 기존 설정을 통째로
`~/.dotfiles-backups/날짜-시간-PID/`로 옮기려면 `./install.sh --backup`을 실행하세요.
백업한 디렉터리의 내용은 자동 병합하지 않습니다. 설치가 중단되면 출력된 백업 경로를 확인하세요.
설치 후 새 Zsh를 열어 적용합니다. 기본 로그인 셸은 바꾸지 않습니다.

| 명령 | 동작 |
| --- | --- |
| `./install.sh --full` | 개발 도구, NVM, 기존 Neovim 플러그인 구성 사용 |
| `./install.sh --minimal` | 공통 도구와 Neovim 기본 옵션 및 키맵만 사용 |
| `./run_stow.sh` | 패키지 설치와 Git 동기화 없이 링크와 프로필만 적용 |
| `./run_stow.sh --minimal` | 설치된 도구를 유지하고 경량 모드로 전환 |
| `./update.sh` | 작업 트리가 깨끗할 때만 fast-forward로 pull 후 링크 재확인 |
| `./tests/smoke.sh` | 임시 홈에서 OS 분기, 충돌, 백업, 재실행, Zsh와 Neovim 검사 |

첫 설치 시 Raspberry Pi와 화면 세션이 없는 Linux는 minimal, 그 외에는 full을 선택합니다.
이후에는 `~/.config/dotfiles/profile`의 값을 유지합니다. 한 번만 경량 모드를 쓰려면
`DOTFILES_PROFILE=minimal nvim`을 실행하세요. 모드를 바꿔도 기존 패키지를 삭제하지 않습니다.

## 설치 범위

- 공통 패키지는 Git, GNU Stow, Zsh, tmux, Neovim, fzf, ripgrep입니다.
- Oh My Zsh, autosuggestions, syntax highlighting, TPM, vim-tmux-navigator는 없는 경우에만 Git으로 설치합니다.
- full은 Node.js, Python과 NVM도 준비합니다. Mac에서는 컴파일 도구가 필요할 수 있습니다.
  Neovim 첫 실행 시 lazy.nvim과 Mason이 추가 도구를 내려받습니다. 배포판의 Neovim이 오래됐거나
  ARM용 언어 서버가 없으면 minimal을 사용하거나 필요한 도구를 별도로 설치하세요.
- AeroSpace와 Kitty 앱, Ruby, TeX, Zathura, Nerd Font, Copilot 인증은 필요할 때 따로 준비하세요.
- 다른 Linux 배포판에서는 공통 패키지와 필요한 플러그인을 직접 설치한 뒤 `./run_stow.sh`를 사용하세요.
- 기기별 Zsh 설정은 `~/.zshrc.local`에 둡니다. 공통 설정은 `scripts/zsh/`에서 관리합니다.
- `--dry-run`은 예정된 명령을 출력합니다. 패키지 설치 성공 여부까지 검증하지는 않습니다.
