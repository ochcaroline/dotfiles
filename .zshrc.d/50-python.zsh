alias venvnew="python -m venv .venv"
alias venv=". ./venv/bin/activate"
alias dotvenv=". ./.venv/bin/activate"

alias deptree="pipdeptree --python ./venv/bin/python"
alias deptreereq="pipdeptree --python ./venv/bin/python | grep -E '^\w+' > requirements.txt"
