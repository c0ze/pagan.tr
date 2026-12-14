// Shared pieces of the "ash & ritual" design.

// "Tengri" in Old Turkic (Göktürk) runes; decoration only.
let tengri = `𐱅𐰭𐰼𐰃`

module Runes = {
  @react.component
  let make = (~className="") =>
    <span ariaHidden=true className={"font-rune " ++ className}> {React.string(tengri)} </span>
}

// "I — LATEST RELEASE": small spaced capitals above a section heading.
module SectionLabel = {
  @react.component
  let make = (~numeral, ~text) =>
    <p
      className="font-title text-xs md:text-sm font-bold uppercase tracking-[0.35em] text-accent">
      {React.string(numeral ++ ` — ` ++ text)}
    </p>
}

module SectionHeading = {
  @react.component
  let make = (~id=?, ~text, ~className="") =>
    <h2
      ?id
      className={"font-display font-semibold text-5xl md:text-7xl leading-[1.05] text-foreground mt-3 " ++
      className}>
      {React.string(text)}
    </h2>
}

// Hairline, diamond, hairline.
module Divider = {
  @react.component
  let make = () =>
    <div ariaHidden=true className="mx-auto flex w-full max-w-6xl items-center gap-6 px-6">
      <span className="h-px flex-1 bg-border" />
      <span className="size-3 rotate-45 border border-primary" />
      <span className="h-px flex-1 bg-border" />
    </div>
}

let externalArrow = ` ↗`

// Filled rust button and outlined button, as links.
let buttonBase = "inline-flex min-h-13 items-center justify-center px-7 font-title text-[13px] font-bold uppercase tracking-[0.2em] transition-colors duration-300"
let buttonFilled =
  buttonBase ++ " border border-transparent bg-primary text-primary-foreground hover:bg-[hsl(8_65%_40%)]"
let buttonOutline =
  buttonBase ++ " border border-foreground text-foreground hover:border-accent hover:text-accent"
