#!/bin/sh

# begin
git config --global alias.cl clone
git config --global alias.co checkout
git config --global alias.br branch
git config --global alias.ci commit
git config --global alias.cm 'commit -m'
git config --global alias.st status
git config --global alias.unstage 'reset HEAD --'
git config --global alias.last 'log -1 HEAD'
git config --global alias.visual '!gitk'
git config --global alias.sync 'remote update --prune'
git config --global alias.mkbr 'checkout -b'
git config --global alias.rmbr 'branch --delete'
git config --global alias.track 'checkout --track'
git config --global alias.amd 'commit --amend --no-edit --date=now'
git config --global alias.amm 'commit --amend -m'
git config --global alias.rpo 'remote prune origin'
git config --global alias.rpu 'remote prune upstream'
git config --global alias.rmrb 'push origin --delete'
git config --global alias.rmrt 'push origin --delete'
git config --global alias.lsr 'ls-remote'
git config --global alias.cp 'cherry-pick'
git config --global alias.sth stash
git config --global alias.l log
git config --global alias.lo log
git config --global alias.lg log
git config --global alias.rb rebase
git config --global alias.rbi 'rebase -i'
# "format-patch" group
git config --global alias.fp format-patch
git config --global alias.fp1 'format-patch HEAD~1'
git config --global alias.fp2 'format-patch HEAD~2'
git config --global alias.fp3 'format-patch HEAD~3'
git config --global alias.fp4 'format-patch HEAD~4'
git config --global alias.fp5 'format-patch HEAD~5'
git config --global alias.fp6 'format-patch HEAD~6'
git config --global alias.fp7 'format-patch HEAD~7'
git config --global alias.fp8 'format-patch HEAD~8'
git config --global alias.fp9 'format-patch HEAD~9'
git config --global alias.fp10 'format-patch HEAD~10'
git config --global alias.fp11 'format-patch HEAD~11'
git config --global alias.fp12 'format-patch HEAD~12'
git config --global alias.fp13 'format-patch HEAD~13'
git config --global alias.fp14 'format-patch HEAD~14'
git config --global alias.fp15 'format-patch HEAD~15'
git config --global alias.fp16 'format-patch HEAD~16'
# end

# to list git aliases
git config --global alias.alias "! git config --get-regexp ^alias\. | sed -e s/^alias\.// -e s/\ /\ =\ /"
git config --global alias.la "! git config --get-regexp ^alias\. | sed -e s/^alias\.// -e s/\ /\ =\ /"

# END
