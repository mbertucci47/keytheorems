--[=========================[--
   l3build file for keytheorems
--]=========================]--

module = "keytheorems"
version = "2026-12-08 v0.4.3"

checkengines = {"pdftex"}
checkruns = 4
checkconfigs = {"build", "config-tagging"}
recordstatus = true
-- use build dir prefixed by . to prevent kpathsea from looking inside
maindir = "."
builddir = maindir .. "/.build"

specialformats = specialformats or {}
specialformats["latex-dev"] = specialformats["latex-dev"] or
  {
    luatex = {binary="luahbtex",format="lualatex-nightly"},
    pdftex = {binary="pdftex",format="pdflatex-nightly"},
  }

installfiles = {"tex/keytheorems.sty"}
auxfiles = {"*.aux","*.lof","*.lot","*.toc","*.thlist","*.unq"}
---- We handle typesetting the doc independently
-- maxprintline = 10000
-- typesetruns = 4
-- typesetexe = "lualatex"

-- All I want 'l3build ctan' to do is move the doc and tex folders into a zip file
packtdszip = false
docfiles = {"doc"}
sourcefiles = {"tex"}
textfiles = {"CHANGELOG.md","README.md","DEPENDS.txt"}
excludefiles = {"*.aux","*.hd","*.idx","*.ilg","*.ind","*.listing","*.log",
                "*.synctex.gz","*.tcbtemp","*.thlist","*.toc","*.minted"}

-- Upload meta data

-- announce = {}
-- announce["2026-10-09 v1.0c"] = [[
-- Tag documentation; update maintainer to the LaTeX Project
-- ]]

uploadconfig = {
 pkg = "keytheorems",
 version = version,
 author = "Matthew Bertucci",
 license = "lppl1.3c",
 summary = [[An l3keys interface to amsthm]],
 ctanPath = "/macros/latex/contrib"..module,
 repository = "https://github.com/mbertucci47/keytheorems",
 bugtracker = "https://github.com/mbertucci47/keytheorems/issues",
 uploader = "Matthew Bertucci",
 email = "saints4774@gmail.com",
 update = true ,
 -- announcement = announce[version],
 description = [[
  A key-value interface to [amsthm](https://www.ctan.org/pkg/amsthm) using the [L3](https://www.ctan.org/pkg/l3kernel) programming layer, implementing most of the functionality provided by [thmtools](https://www.ctan.org/pkg/thmtools).
  Several issues encountered with thmtools are avoided (see the README for a list) and several new features are added.
 ]]
}