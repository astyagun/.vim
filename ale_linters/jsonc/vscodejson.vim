call ale#Set("jsonc_vscodejson_executable", "<auto>")

function! ale_linters#jsonc#vscodejson#GetExecutable(buffer) abort
  let l:executable = ale#Var(a:buffer, "jsonc_vscodejson_executable")

  if l:executable isnot# "<auto>"
    return l:executable
  endif

  for l:candidate in ["vscode-json-languageserver", "vscode-json-language-server"]
    if ale#engine#IsExecutable(a:buffer, l:candidate)
      return l:candidate
    endif
  endfor

  return ""
endfunction

function! ale_linters#jsonc#vscodejson#GetProjectRoot(buffer) abort
  let l:git_path = ale#path#FindNearestDirectory(a:buffer, ".git")

  return !empty(l:git_path) ? fnamemodify(l:git_path, ":h:h") : ""
endfunction

call ale#linter#Define("jsonc", {
      \   "name": "vscodejson",
      \   "lsp": "stdio",
      \   "language": "jsonc",
      \   "executable": function("ale_linters#jsonc#vscodejson#GetExecutable"),
      \   "command": "%e --stdio",
      \   "project_root": function("ale_linters#jsonc#vscodejson#GetProjectRoot"),
      \ })
