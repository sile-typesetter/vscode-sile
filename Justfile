set ignore-comments := true
set shell := ["zsh", "+o", "nomatch", "-ecu"]
set unstable := true
set script-interpreter := ["zsh", "+o", "nomatch", "-eu"]

code := require('code')
git := require('git')
just := just_executable()
npx := require('npx')

[default]
[private]
@list:
    @{{ just }} --list --unsorted

nuke-n-pave:
    {{ git }} clean -dxff

dev-conf: nuke-n-pave
    ./configure --enable-developer-mode --enable-debug
    {{ just }} build

rel-conf: nuke-n-pave
    ./configure --enable-developer-mode
    {{ just }} build

build:
    {{ npx }} vsce package

[doc('Launch VS Code with the extension loaded for testing')]
preview-vscode: build
    {{ code }} --extensionDevelopmentPath={{ justfile_directory() }}
