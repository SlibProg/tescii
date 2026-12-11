import strutils, docopt

let doc = """
Usage:
  tescii [options] [TEXT]

Options:
  -h --help     Show this screen.
  -v --version  Show version.
  -d --dot      Text to dots ascii art
  -s --square   Text to square ascii art
  -ha --hashtag  Text to line ascii art
"""

let args = docopt(doc, version = "Tescii 1.0")

proc dots(textc: string) =
  let a = @[" ...  ", ".   . ", "..... ", ".   . ", ".   . "]

  let b = @["....  ", ".   . ", "....  ", ".   . ", "....  "]

  let c = @["..... ", ".     ", ".     ", ".     ", "..... "]

  let d = @["....  ", ".   . ", ".   . ", ".   . ", "....  "]

  let e = @["..... ", ".     ", "....  ", ".     ", "..... "]

  let f = @["..... ", ".     ", "..... ", ".     ", ".     "]

  let g = @[" .... ", ".     ", ". ... ", ".   . ", "....  "]

  let h = @[".   . ", ".   . ", "..... ", ".   . ", ".   . "]

  let ii = @["..... ", "  .   ", "  .   ", "  .   ", "..... "]

  let j = @["..... ", "   .  ", "   .  ", ".  .  ", " ..   "]

  let k = @[".   . ", ".  .  ", "...   ", ".  .  ", ".   . "]

  let l = @[".     ", ".     ", ".     ", ".     ", "..... "]

  let m = @[".   . ", ".. .. ", ". . . ", ".   . ", ".   . "]

  let n = @[".   . ", "..  . ", ". . . ", ".  .. ", ".   . "]

  let o = @[" ...  ", ".   . ", ".   . ", ".   . ", " ...  "]

  let p = @["....  ", ".   . ", "....  ", ".     ", ".     "]

  let q = @[" ...  ", ".   . ", ". . . ", ".  .  ", " .. . "]

  let r = @["....  ", ".   . ", "....  ", ".  .  ", ".   . "]

  let s = @[" .... ", ".     ", " ...  ", "    . ", "....  "]

  let t = @["..... ", "  .   ", "  .   ", "  .   ", "  .   "]

  let u = @[".   . ", ".   . ", ".   . ", ".   . ", " ...  "]

  let v = @[".   . ", ".   . ", ".   . ", " . .  ", "  .   "]

  let w = @[".   . ", ".   . ", ". . . ", ".. .. ", ".   . "]

  let x = @[".   . ", " . .  ", "  .   ", " . .  ", ".   . "]

  let y = @[".   . ", " . .  ", "  .   ", "  .   ", "  .   "]

  let z = @["..... ", "   .  ", "  .   ", " .    ", "..... "]

  let dot = @["      ", "      ", "      ", "..    ", "..    "]
  let ex = @["  .   ", "  .    ", "  .   ", "     ", "  .   "]
  let question = @[" ...  ", "   .  ", "  ..  ", "     ", "  .   "]

  let zero = @[" ...  ", " . .  ", " . .  ", " . .  ", " ...  "]
  let one = @["  .   ", " ..   ", "  .   ", "  .   ", " ...  "]
  let two = @[" ...  ", "   .  ", " ...  ", " .    ", " ...  "]
  let three = @[" ...  ", "   .  ", "  ..  ", "   .  ", " ...  "]
  let four = @[" . .  ", " . .  ", " ...  ", "   .  ", "   .  "]
  let five = @["...   ", ".     ", "...   ", "  .   ", "...   "]
  let six = @[" ...  ", " .    ", " ...  ", " . .  ", " ...  "]
  let seven = @[" ...  ", "   .  ", "   .  ", "  .   ", "  .   "]
  let eight = @[" ...  ", " . .  ", " ...  ", " . .  ", " ...  "]
  let nine = @[" ...  ", " . .  ", " ...  ", "   .  ", " ...  "]

  for (name, glyph) in [("zero", zero), ("one", one), ("two", two), ("three", three), ("four", four), ("five", five), ("six", six), ("seven", seven), ("eight", eight), ("nine", nine)]:
    for line in glyph:
          if line.len != 6: echo name, " tem ", line.len, " colunas: '", line, "'"
  
  for i in 0 ..< min(a.len, b.len):
    echo textc.toLowerAscii.multiReplace(
      {
        "a": a[i],
        " ": " ",
        "b": b[i],
        "c": c[i],
        "d": d[i],
        "e": e[i],
        "f": f[i],
        "g": g[i],
        "h": h[i],
        "i": ii[i],
        "j": j[i],
        "k": k[i],
        "l": l[i],
        "m": m[i],
        "n": n[i],
        "o": o[i],
        "p": p[i],
        "q": q[i],
        "r": r[i],
        "s": s[i],
        "t": t[i],
        "u": u[i],
        "v": v[i],
        "w": w[i],
        "x": x[i],
        "y": y[i],
        "z": z[i],
        "?": question[i],
        ".": dot[i],
        "!": ex[i],
        "0": zero[i],
        "1": one[i],
        "2": two[i],
        "3": three[i],
        "4": four[i],
        "5": five[i],
        "6": six[i],
        "7": seven[i],
        "8": eight[i],
        "9": nine[i],
      }
    )

proc square(textc: string) =
  let a = @[" ■■■  ", "■   ■ ", "■■■■■ ", "■   ■ ", "■   ■ "]
  let b = @["■■■■  ", "■   ■ ", "■■■■  ", "■   ■ ", "■■■■  "]
  let c = @["■■■■■ ", "■     ", "■     ", "■     ", "■■■■■ "]
  let d = @["■■■■  ", "■   ■ ", "■   ■ ", "■   ■ ", "■■■■  "]
  let e = @["■■■■■ ", "■     ", "■■■■  ", "■     ", "■■■■■ "]
  let f = @["■■■■■ ", "■     ", "■■■■■ ", "■     ", "■     "]
  let g = @[" ■■■■ ", "■     ", "■  ■■ ", "■   ■ ", "■■■■■ "]
  let h = @["■   ■ ", "■   ■ ", "■■■■■ ", "■   ■ ", "■   ■ "]
  let ii = @["■■■■■ ", "  ■   ", "  ■   ", "  ■   ", "■■■■■ "]
  let j = @["■■■■■ ", "   ■  ", "   ■  ", "■  ■  ", " ■■   "]
  let k = @["■   ■ ", "■  ■  ", "■■■   ", "■  ■  ", "■   ■ "]
  let l = @["■     ", "■     ", "■     ", "■     ", "■■■■■ "]
  let m = @["■   ■ ", "■■ ■■ ", "■ ■ ■ ", "■   ■ ", "■   ■ "]
  let n = @["■   ■ ", "■■  ■ ", "■ ■ ■ ", "■  ■■ ", "■   ■ "]
  let o = @[" ■■■  ", "■   ■ ", "■   ■ ", "■   ■ ", " ■■■  "]
  let p = @["■■■■  ", "■   ■ ", "■■■■  ", "■     ", "■     "]
  let q = @[" ■■■  ", "■   ■ ", "■ ■ ■ ", "■  ■  ", " ■■ ■ "]
  let r = @["■■■■  ", "■   ■ ", "■■■■  ", "■  ■  ", "■   ■ "]
  let s = @[" ■■■■ ", "■     ", " ■■■  ", "    ■ ", "■■■■  "]
  let t = @["■■■■■ ", "  ■   ", "  ■   ", "  ■   ", "  ■   "]
  let u = @["■   ■ ", "■   ■ ", "■   ■ ", "■   ■ ", " ■■■  "]
  let v = @["■   ■ ", "■   ■ ", "■   ■ ", " ■ ■  ", "  ■   "]
  let w = @["■   ■ ", "■   ■ ", "■ ■ ■ ", "■■ ■■ ", "■   ■ "]
  let x = @["■   ■ ", " ■ ■  ", "  ■   ", " ■ ■  ", "■   ■ "]
  let y = @["■   ■ ", " ■ ■  ", "  ■   ", "  ■   ", "  ■   "]
  let z = @["■■■■■ ", "   ■  ", "  ■   ", " ■    ", "■■■■■ "]

  let dot = @["      ", "      ", "      ", "■■    ", "■■    "]
  let ex = @["  ■   ", "  ■    ", "  ■   ", "     ", "  ■   "]
  let question = @[" ■■■  ", "   ■  ", "  ■■ ", "     ", "  ■   "]

  let zero = @[" ■■■  ", " ■ ■  ", " ■ ■  ", " ■ ■  ", " ■■■  "]
  let one = @["  ■   ", " ■■   ", "  ■   ", "  ■   ", " ■■■  "]
  let two = @[" ■■■  ", "   ■  ", " ■■■  ", " ■    ", " ■■■  "]
  let three = @[" ■■■  ", "   ■  ", "  ■■  ", "   ■  ", " ■■■  "]
  let four = @[" ■ ■  ", " ■ ■  ", " ■■■  ", "   ■  ", "   ■  "]
  let five = @[" ■■■  ", "■     ", " ■■■  ", "   ■  ", " ■■■  "]
  let six = @[" ■■■  ", " ■    ", " ■■■  ", " ■ ■  ", " ■■■  "]
  let seven = @[" ■■■  ", "   ■  ", "   ■  ", "  ■   ", "  ■   "]
  let eight = @[" ■■■  ", " ■ ■  ", " ■■■  ", " ■ ■  ", " ■■■  "]
  let nine = @[" ■■■  ", " ■ ■  ", " ■■■  ", "   ■  ", " ■■■  "]

  for (name, glyph) in [("zero", zero), ("one", one), ("two", two), ("three", three), ("four", four), ("five", five), ("six", six), ("seven", seven), ("eight", eight), ("nine", nine)]:
    for line in glyph:
          if line.len != 6: echo name, " tem ", line.len, " colunas: '", line, "'"
    
  for i in 0 ..< min(a.len, b.len):
    echo textc.toLowerAscii.multiReplace(
      {
        "a": a[i],
        " ": " ",
        "b": b[i],
        "c": c[i],
        "d": d[i],
        "e": e[i],
        "f": f[i],
        "g": g[i],
        "h": h[i],
        "i": ii[i],
        "j": j[i],
        "k": k[i],
        "l": l[i],
        "m": m[i],
        "n": n[i],
        "o": o[i],
        "p": p[i],
        "q": q[i],
        "r": r[i],
        "s": s[i],
        "t": t[i],
        "u": u[i],
        "v": v[i],
        "w": w[i],
        "x": x[i],
        "y": y[i],
        "z": z[i],
        "?": question[i],
        ".": dot[i],
        "!": ex[i],
        "0": zero[i],
        "1": one[i],
        "2": two[i],
        "3": three[i],
        "4": four[i],
        "5": five[i],
        "6": six[i],
        "7": seven[i],
        "8": eight[i],
        "9": nine[i],
       }
    )
    
proc hashtag(textc: string) =
  let a =  @[" ###  ", "#   # ", "##### ", "#   # ", "#   # "]
  let b = @["####  ", "#   # ", "####  ", "#   # ", "####  "]
  let c = @["##### ", "#     ", "#     ", "#     ", "##### "]
  let d = @["####  ", "#   # ", "#   # ", "#   # ", "####  "]
  let e = @["##### ", "#     ", "####  ", "#     ", "##### "]
  let f = @["##### ", "#     ", "##### ", "#     ", "#     "]
  let g = @[" #### ", "#     ", "#  ## ", "#   # ", "##### "]
  let h = @["#   # ", "#   # ", "##### ", "#   # ", "#   # "]
  let ii = @["##### ", "  #   ", "  #   ", "  #   ", "##### "]
  let j = @["##### ", "   #  ", "   #  ", "#  #  ", " ##   "]
  let k = @["#   # ", "#  #  ", "###   ", "#  #  ", "#   # "]
  let l = @["#     ", "#     ", "#     ", "#     ", "##### "]
  let m = @["#   # ", "## ## ", "# # # ", "#   # ", "#   # "]
  let n = @["#   # ", "##  # ", "# # # ", "#  ## ", "#   # "]
  let o = @[" ###  ", "#   # ", "#   # ", "#   # ", " ###  "]
  let p = @["####  ", "#   # ", "####  ", "#     ", "#     "]
  let q = @[" ###  ", "#   # ", "# # # ", "#  #  ", " ## # "]
  let r = @["####  ", "#   # ", "####  ", "#  #  ", "#   # "]
  let s = @[" #### ", "#     ", " ###  ", "    # ", "####  "]
  let t = @["##### ", "  #   ", "  #   ", "  #   ", "  #   "]
  let u = @["#   # ", "#   # ", "#   # ", "#   # ", " ###  "]
  let v = @["#   # ", "#   # ", "#   # ", " # #  ", "  #   "]
  let w = @["#   # ", "#   # ", "# # # ", "## ## ", "#   # "]
  let x = @["#   # ", " # #  ", "  #   ", " # #  ", "#   # "]
  let y = @["#   # ", " # #  ", "  #   ", "  #   ", "  #   "]
  let z = @["##### ", "   #  ", "  #   ", " #    ", "##### "]

  let dot = @["      ", "      ", "      ", "##    ", "##    "]
  let ex = @["  #   ", "  #    ", "  #   ", "     ", "  #   "]
  let question = @[" ###  ", "   #  ", "  ##  ", "     ", "  #   "]

  let zero = @[" ###  ", " # #  ", " # #  ", " # #  ", " ###  "]
  let one = @["  #   ", " ##   ", "  #   ", "  #   ", " ###  "]
  let two = @[" ###  ", "   #  ", " ###  ", " #    ", " ###  "]
  let three = @[" ###  ", "   #  ", "  ##  ", "   #  ", " ###  "]
  let four = @[" # #  ", " # #  ", " ###  ", "   #  ", "   #  "]
  let five = @[" ###  ", "#     ", " ###  ", "   #  ", " ###  "]
  let six = @[" ###  ", " #    ", " ###  ", " # #  ", " ###  "]
  let seven = @[" ###  ", "   #  ", "   #  ", "  #   ", "  #   "]
  let eight = @[" ###  ", " # #  ", " ###  ", " # #  ", " ###  "]
  let nine = @[" ###  ", " # #  ", " ###  ", "   #  ", " ###  "]

  for (name, glyph) in [("zero", zero), ("one", one), ("two", two), ("three", three), ("four", four), ("five", five), ("six", six), ("seven", seven), ("eight", eight), ("nine", nine)]:
    for line in glyph:
          if line.len != 6: echo name, " tem ", line.len, " colunas: '", line, "'"
    
  
  for i in 0 ..< min(a.len, b.len):
    echo textc.toLowerAscii.multiReplace(
      {
        "a": a[i],
        " ": " ",
        "b": b[i],
        "c": c[i],
        "d": d[i],
        "e": e[i],
        "f": f[i],
        "g": g[i],
        "h": h[i],
        "i": ii[i],
        "j": j[i],
        "k": k[i],
        "l": l[i],
        "m": m[i],
        "n": n[i],
        "o": o[i],
        "p": p[i],
        "q": q[i],
        "r": r[i],
        "s": s[i],
        "t": t[i],
        "u": u[i],
        "v": v[i],
        "w": w[i],
        "x": x[i],
        "y": y[i],
        "z": z[i],
        "?": question[i],
        ".": dot[i],
        "!": ex[i],
        "0": zero[i],
        "1": one[i],
        "2": two[i],
        "3": three[i],
        "4": four[i],
        "5": five[i],
        "6": six[i],
        "7": seven[i],
        "8": eight[i],
        "9": nine[i],
      }
    )
    
if args["--dot"] and args["TEXT"]:
  dots($args["TEXT"])
elif args["--square"] and args["TEXT"]:
  square($args["TEXT"])
elif args["--hashtag"] and args["TEXT"]:
  hashtag($args["TEXT"])
else:
  echo doc


