# TODO
- The runtime issue should have something to do with both the name and the place the files are bing saved to
Currently helpfiles are being saved in "./.local/share/nvim/vimdoc/" and the plugin itself is in
"./.local/share/nvim/plugins/Vimdoc" there is a capitalization issue with the plugin name for one, and 
also the first file path is prepended to the runtime when the plugin is run so for that instance it can access those help files
but once you close neovim and reopen it it is no longer part of the runtime path becuase the plugin hasn't been run. Afterwards rrunning the plugin results in strange behaviour with thr runtimpath and the cache check .

FIGURE THIS OUT

- runtime works in one instance, when neovim is closed
and reopened it can't find the helptags anymore and it says the help for those files doesn't exist

- documentation deletion API


## ISSUES
- Some of the website links aren't formatting correctly so the hitting <gx> takes
you nowhere
- Code block highlighting and formatting is inconsistent, it exists and is nice when
it works, but when it doesn't you get large condensed blocks of text that are hard to look at.
- This error for arch and probably media wiki doc rendering where theres duplicate help tags
either silence and ignore it and run the :help arch.installation_guide anyways because it works
or do something about the duplicate tags
Lua :command callback: [string "vim/_core/editor"]:355: nvim_exec2(), line 1: Vim(helptags):E154: Duplicate tag "arch.installation_guid
e-contents" in file ./doc/archlinux/doc/arch.installation_guide.txt
stack traceback:
        [C]: in function 'nvim_exec2'
        [string "vim/_core/editor"]:355: in function 'cmd'
        /home/mohm/Vimdoc/lua/vimdoc/helptags.lua:5: in function 'update_helptags'
        /home/mohm/Vimdoc/lua/vimdoc/open.lua:60: in function 'open'
        /home/mohm/Vimdoc/plugin/vimdoc.lua:9: in function </home/mohm/Vimdoc/plugin/vimdoc.lua:3>


### Add a parse_generic_tags function to the markdown inline parser


Code Blocks Strip Blank Lines (render.lua):
(block.text or ""):gmatch("[^\r\n]+") skips empty lines entirely. Code blocks containing blank lines between logic blocks or functions will have those blank lines removed.
Lua

-- Fix in render_code:
local lines = vim.split(block.text or "", "\n", { plain = true })
for _, line in ipairs(lines) do
    table.insert(output, "    " .. line)
end


Markdown Link Offset Calculation (inline_parsers/markdown_inline.lua):
Calculating consumed length as #label + #target + 4 assumes strict [label](target) syntax. If the target contains a title ([label](target "title")) or extra whitespace, the substring slice gets offset, corrupting subsequent token parsing.
Nested HTML Tags in Inline HTML Parser (inline_parsers/html_inline.lua):
Lua patterns like "^(<a%f[%s>][^>]*href=[\"']([^\"']-)[\"'][^>]*>(.-)</a>)" are non-greedy (.-) and cannot handle nested HTML tags (e.g., <a><code>foo</code></a>). They will cut off at the first inner closing tag.

Incomplete Entity Decoding (adapters/html.lua):
handle_pre manually replaces only 5 basic entities (&lt;, &gt;, &amp;, &quot;, &apos;). It misses numerical entities (&#39;) and common HTML entities (&nbsp;). Route pre-block unescaping through your existing parse_entity module for consistency.

Blocking UI Thread on HTTP (http.get):
vim.system(...):wait() freezes Neovim's main UI thread while fetching documents over the network. Consider supporting asynchronous callbacks in vimdoc.open using vim.system without :wait().

Sub-String Matching on Runtimepath (vimdoc.open):
vim.o.runtimepath:find(doc_dir, 1, true) can produce false positives if another path contains doc_dir as a substring. Use vim.opt.runtimepath:get() to check actual list entries.


Unbounded Word Wrapping (render.lua):
In wrap_text, if a single continuous string (such as a long URL or extended tag) exceeds limit, it is pushed to lines as-is, causing line overflows beyond column 78.
