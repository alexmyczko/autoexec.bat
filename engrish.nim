# engrish: filter text into Engrish (Debian #141997)
# build with: nim c engrish.nim
import std/strutils

const rules = [
  ("best regards", "from the bottom of my heard"),
  ("Best regards", "From the bottom of my heard"),
  ("glad", "gland"),
  ("understand", "under stans"),
  ("really", "raelly"),
  ("don't", "no"),
  ("Don't", "No"),
  ("Wi-Fi", "Wi-fe"),
]

for line in stdin.lines:
  echo line.multiReplace(rules)
