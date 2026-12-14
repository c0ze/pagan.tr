// (year, event, kind): kind picks the timeline marker.
type marker = Release | Quiet | Latest

let timeline = [
  ("1995", "Formed in Istanbul", Release),
  ("1995", "In Hoc Signo Vinces demo", Release),
  ("1996", "Rehearsal Tape '96", Release),
  ("1998", "Heathen Upheaval demo", Release),
  ("2007", "Oz : In Transcendence", Release),
  (`—`, "12-year hiatus", Quiet),
  ("2019", "Return: Rehearsal Tape '19", Release),
  ("2022", "Heathen Upheaval remastered", Release),
  ("2024", "Acolytes EP", Latest),
]

let lineup = [
  ("Talciron", `Guitars · Vocals`),
  ("Noctivagus", `Guitars · Vocals`),
  ("Anker", "Bass"),
  ("War", "Drums"),
]

module Title = {
  @react.component
  let make = (~text) => <i className="text-accent"> {React.string(text)} </i>
}

@react.component
let make = () =>
  <section id="biography" className="pt-20 md:pt-28">
    <div className="mx-auto w-full max-w-6xl px-6">
      <Ui.SectionLabel numeral="II" text="Biography" />
      <Ui.SectionHeading text="Formed in Istanbul" />
      <div className="mt-12 grid gap-14 md:grid-cols-2 md:gap-20">
        <div className="space-y-5 text-lg leading-relaxed text-prose md:text-[21px]">
          <p>
            <strong className="font-semibold text-foreground"> {React.string("Pagan")} </strong>
            {React.string(
              ` is a black metal band from Istanbul, Türkiye, formed in 1995. Pioneering the Turkish black metal scene, Pagan explores themes of paganism, shamanism, and mysticism through their raw and atmospheric sound.`,
            )}
          </p>
          <p>
            {React.string(
              "Active from 1995 to 2007, the band released early demos culminating in their full-length album ",
            )}
            <Title text="Oz : In Transcendence" />
            {React.string(" in 2007.")}
          </p>
          <p>
            {React.string(
              "After a 12-year hiatus, Pagan returned to the underground in 2019. In 2024, they released their latest work, the ",
            )}
            <Title text="Acolytes" />
            {React.string(" EP.")}
          </p>
        </div>
        <ol
          className="relative space-y-4 self-start before:absolute before:top-3 before:bottom-3 before:left-[5px] before:w-px before:bg-border before:content-['']">
          {timeline
          ->Array.map(((year, event, kind)) => {
            let markerClass = switch kind {
            | Release => "bg-primary"
            | Quiet => "border border-muted-foreground bg-background"
            | Latest => "bg-accent"
            }
            <li key={year ++ event} className="relative flex items-baseline gap-6 pl-8">
              <span
                ariaHidden=true
                className={"absolute top-2 left-0 size-[11px] rotate-45 " ++ markerClass}
              />
              <span
                className={"w-14 shrink-0 font-title text-base font-bold md:text-lg " ++ (
                  kind == Quiet ? "text-muted-foreground" : "text-accent"
                )}>
                {React.string(year)}
              </span>
              <span
                className={"text-lg md:text-xl " ++ (
                  kind == Quiet ? "italic text-muted-foreground" : "text-foreground"
                )}>
                {React.string(event)}
              </span>
            </li>
          })
          ->React.array}
        </ol>
      </div>
    </div>
    <div className="mt-20 border-y border-border bg-card md:mt-24">
      <div className="mx-auto w-full max-w-6xl px-6 py-10">
        <h3
          className="font-title text-xs font-bold uppercase tracking-[0.4em] text-muted-foreground">
          {React.string("Current Lineup")}
        </h3>
        <ul className="mt-6 grid grid-cols-2 gap-x-6 gap-y-8 md:grid-cols-4">
          {lineup
          ->Array.map(((name, role)) =>
            <li key=name>
              <p className="font-display text-4xl font-semibold text-foreground md:text-[44px]">
                {React.string(name)}
              </p>
              <p
                className="mt-1 font-title text-[11px] font-semibold uppercase tracking-[0.25em] text-accent md:text-[13px]">
                {React.string(role)}
              </p>
            </li>
          )
          ->React.array}
        </ul>
      </div>
    </div>
  </section>
