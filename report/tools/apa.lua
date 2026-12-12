-- APA 7 helpers for the PDF build:
--  * builds the APA student title page from the YAML metadata
--  * inserts the Table of Contents on its own page
--  * renders figures with "Figure N" + italic title ABOVE the image (APA),
--    pinned in place ([H]) so screenshots stay next to their text
--  * tables drawn as plain grid tables

local function latex(inlines)
  return pandoc.write(pandoc.Pandoc({ pandoc.Plain(inlines) }), "latex"):gsub("%s+$", "")
end

local function meta_str(m)
  if m == nil then return "" end
  return latex(pandoc.utils.type(m) == "Inlines" and m or pandoc.Inlines(pandoc.utils.stringify(m)))
end

function Figure(fig)
  if not FORMAT:match("latex") then return nil end
  local img
  fig:walk({ Image = function(i) img = i end })
  if not img then return nil end
  local w = img.attributes.width or "100%"
  local frac = tonumber(w:match("([%d%.]+)%%")) or 100
  local cap = latex(pandoc.utils.blocks_to_inlines(fig.caption.long))
  return pandoc.RawBlock("latex", string.format(
    "\\begin{figure}[H]\n\\centering\n\\caption{%s}\n" ..
    "\\includegraphics[width=%.2f\\linewidth,height=0.62\\textheight,keepaspectratio]{%s}\n\\end{figure}",
    cap, frac / 100, img.src))
end

-- Tables: plain grid tables (every cell bordered, bold header row), the same
-- look as the tables of the original Google Docs document.
local ALIGN = {
  AlignLeft = "\\raggedright", AlignRight = "\\raggedleft",
  AlignCenter = "\\centering", AlignDefault = "\\raggedright",
}

local function cell_tex(cell, bold)
  local t = pandoc.write(pandoc.Pandoc(cell.contents), "latex"):gsub("%s+$", "")
  if bold and t ~= "" then t = "\\textbf{" .. t .. "}" end
  return t
end

local function row_tex(row, bold)
  local out = {}
  for _, c in ipairs(row.cells) do out[#out + 1] = cell_tex(c, bold) end
  return table.concat(out, " & ") .. " \\\\ \\hline"
end

function Table(tbl)
  if not FORMAT:match("latex") then return nil end
  local n = #tbl.colspecs
  local widths, given = {}, true
  for i, cs in ipairs(tbl.colspecs) do
    local w = cs[2]
    if type(w) ~= "number" or w <= 0 then given = false end
    widths[i] = w
  end
  local total = 0
  for i = 1, n do
    if not given then widths[i] = 1 / n end
    total = total + widths[i]
  end
  local cols = {}
  for i, cs in ipairs(tbl.colspecs) do
    local a = ALIGN[tostring(cs[1])] or "\\raggedright"
    cols[i] = string.format(
      ">{%s\\arraybackslash}p{(\\linewidth - %d\\tabcolsep - %d\\arrayrulewidth) * \\real{%.4f}}",
      a, 2 * n, n + 1, widths[i] / total)
  end
  local head = {}
  -- the "Network addressing plan" table had a plain (not bold) header in the original
  local first = tbl.head.rows[1] and pandoc.utils.stringify(tbl.head.rows[1].cells[1].contents) or ""
  local bold = first ~= "Network"
  for _, r in ipairs(tbl.head.rows) do head[#head + 1] = row_tex(r, bold) end
  local body = {}
  for _, b in ipairs(tbl.bodies) do
    for _, r in ipairs(b.body) do body[#body + 1] = row_tex(r, false) end
  end
  local cap = latex(pandoc.utils.blocks_to_inlines(tbl.caption.long))
  local size = n > 4 and "\\small" or "\\normalsize"
  local h = table.concat(head, "\n")
  local tex = table.concat({
    "\\begingroup" .. size,
    "\\begin{longtable}[l]{|" .. table.concat(cols, "|") .. "|}",
    (cap ~= "" and ("\\caption{" .. cap .. "}\\tabularnewline") or ""),
    "\\hline", h, "\\endfirsthead",
    "\\hline", h, "\\endhead",
    table.concat(body, "\n"),
    "\\end{longtable}",
    "\\endgroup",
  }, "\n")
  return pandoc.RawBlock("latex", tex)
end

function Pandoc(doc)
  if not FORMAT:match("latex") then return nil end
  local m = doc.meta
  local tp = {
    "\\begin{titlepage}",
    "\\thispagestyle{fancy}",
    "\\centering\\doublespacing",
    "\\vspace*{2in}",
    "{\\bfseries " .. meta_str(m["paper-title"]) .. "}\\par",
    "\\vspace{\\baselineskip}",
    meta_str(m["student"]) .. "\\par",
    meta_str(m["institution"]) .. "\\par",
    meta_str(m["course"]) .. "\\par",
    meta_str(m["instructor"]) .. "\\par",
    meta_str(m["due-date"]) .. "\\par",
    "\\end{titlepage}",
    "\\setcounter{page}{2}",
    "\\begingroup\\singlespacing",
    "\\renewcommand{\\contentsname}{\\centering\\normalsize\\bfseries Table of Contents}",
    "\\tableofcontents",
    "\\endgroup",
    "\\clearpage",
  }
  table.insert(doc.blocks, 1, pandoc.RawBlock("latex", table.concat(tp, "\n")))
  return doc
end
