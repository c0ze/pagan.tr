@module("./assets/covers/acolytes-thumb.webp") external acolytesThumb: string = "default"
@module("./assets/covers/heathen-upheaval-thumb.webp")
external heathenUpheavalThumb: string = "default"
@module("./assets/covers/rehearsal-tape-19-thumb.webp")
external rehearsalTape19Thumb: string = "default"
@module("./assets/covers/oz-in-transcendence-thumb.webp")
external ozThumb: string = "default"
@module("./assets/covers/rehearsal-tape-96-thumb.webp")
external rehearsalTape96Thumb: string = "default"
@module("./assets/covers/in-hoc-signo-vinces-thumb.webp")
external inHocSignoVincesThumb: string = "default"

type release = {
  title: string,
  releaseType: string,
  year: int,
  description: string,
  cover: option<string>,
  spotify: option<string>,
  bandcamp: option<string>,
}

let releases = [
  {
    title: "Acolytes",
    releaseType: "EP",
    year: 2024,
    description: "Latest offering from the depths of the underground",
    cover: Some(acolytesThumb),
    spotify: Some("https://open.spotify.com/album/02azDsT2v1xCQ0yjLob72H"),
    bandcamp: Some("https://pagantr.bandcamp.com/album/acolytes"),
  },
  {
    title: "Heathen Upheaval (Remaster)",
    releaseType: "Re-release",
    year: 2022,
    description: "The 1998 demo, remastered. Released via Saturnal Records",
    cover: Some(heathenUpheavalThumb),
    spotify: Some("https://open.spotify.com/album/0uWo78eCphS18kjcqBWzA1"),
    bandcamp: Some("https://pagantr.bandcamp.com/album/heathen-upheaval"),
  },
  {
    title: "Rehearsal Tape '19",
    releaseType: "Demo",
    year: 2019,
    description: "Marking the return after years of silence",
    cover: Some(rehearsalTape19Thumb),
    spotify: Some("https://open.spotify.com/album/3sUQFGTH8HVpiX597Wh4H4"),
    bandcamp: Some("https://pagantr.bandcamp.com/album/rehearsal-tape-19"),
  },
  {
    title: "Oz : In Transcendence",
    releaseType: "Full-length",
    year: 2007,
    description: "Full-length album exploring mystical realms",
    cover: Some(ozThumb),
    spotify: Some("https://open.spotify.com/album/22vacS185EF58q4mV79J6Y"),
    bandcamp: None,
  },
  {
    title: "Heathen Upheaval",
    releaseType: "Demo",
    year: 1998,
    description: "Raw and uncompromising blackened assault",
    cover: Some(heathenUpheavalThumb),
    spotify: Some("https://open.spotify.com/album/0uWo78eCphS18kjcqBWzA1"),
    bandcamp: Some("https://pagantr.bandcamp.com/album/heathen-upheaval"),
  },
  {
    title: "Rehearsal Tape '96",
    releaseType: "Demo",
    year: 1996,
    description: "Early recordings showcasing primitive intensity",
    cover: Some(rehearsalTape96Thumb),
    spotify: None,
    bandcamp: None,
  },
  {
    title: "In Hoc Signo Vinces",
    releaseType: "Demo",
    year: 1995,
    description: "The beginning: first recorded material",
    cover: Some(inHocSignoVincesThumb),
    spotify: None,
    bandcamp: None,
  },
]

module ListenLink = {
  @react.component
  let make = (~href, ~service, ~title) =>
    <a
      href
      target="_blank"
      rel="noopener noreferrer"
      ariaLabel={title ++ " on " ++ service}
      className="font-title text-[11px] font-bold uppercase tracking-[0.2em] text-foreground hover:text-accent md:text-[13px]">
      {React.string(service ++ Ui.externalArrow)}
    </a>
}

module Row = {
  @react.component
  let make = (~release: release, ~featured) => {
    let year = Int.toString(release.year)
    <li
      className={"grid grid-cols-[4rem_1fr] items-center gap-x-4 border-b border-border py-4 lg:grid-cols-[5.5rem_5.25rem_1fr_10rem_16rem] lg:gap-x-6 lg:px-5 " ++ (
        featured ? "bg-card" : ""
      )}>
      <span
        className="hidden font-title text-xl font-bold text-accent lg:block">
        {React.string(year)}
      </span>
      {switch release.cover {
      | Some(src) =>
        <img
          src
          alt=""
          width="176"
          height="176"
          loading=#lazy
          className="row-span-3 size-16 self-start border border-border object-cover lg:row-span-1 lg:size-21"
        />
      | None =>
        <span
          ariaHidden=true
          className="row-span-3 flex size-16 items-center justify-center self-start border border-border bg-card lg:row-span-1 lg:size-21">
          <span className="font-rune text-lg text-primary lg:text-2xl"> {React.string(`𐰯𐰍𐰣`)} </span>
        </span>
      }}
      <p
        className="font-title text-[11px] font-bold uppercase tracking-[0.25em] text-accent lg:hidden">
        {React.string(year ++ ` · ` ++ release.releaseType)}
      </p>
      <div className="min-w-0">
        <h3 className="font-display text-[26px] font-semibold leading-tight text-foreground lg:text-[38px]">
          {React.string(release.title)}
        </h3>
        <p className="hidden text-lg italic text-muted-foreground lg:block">
          {React.string(release.description)}
        </p>
      </div>
      <span
        className="hidden font-title text-[13px] font-bold uppercase tracking-[0.3em] text-muted-foreground lg:block">
        {React.string(release.releaseType)}
      </span>
      <div className="col-start-2 flex gap-5 lg:col-start-auto lg:justify-end">
        {switch release.spotify {
        | Some(href) => <ListenLink href service="Spotify" title=release.title />
        | None => React.null
        }}
        {switch release.bandcamp {
        | Some(href) => <ListenLink href service="Bandcamp" title=release.title />
        | None => React.null
        }}
      </div>
    </li>
  }
}

@react.component
let make = () =>
  <section id="discography" className="py-20 md:py-28">
    <div className="mx-auto w-full max-w-6xl px-6">
      <Ui.SectionLabel numeral="III" text="Discography" />
      <div className="flex flex-wrap items-end justify-between gap-x-10 gap-y-4">
        <Ui.SectionHeading text="Three decades of darkness" />
        <a
          href="https://www.metal-archives.com/bands/Pagan/4260"
          target="_blank"
          rel="noopener noreferrer"
          className="pb-3 font-title text-xs font-bold uppercase tracking-[0.25em] text-muted-foreground hover:text-accent md:text-[13px]">
          {React.string("Metal Archives" ++ Ui.externalArrow)}
        </a>
      </div>
      <ol className="mt-10 border-t border-border">
        {releases
        ->Array.mapWithIndex((release, index) =>
          <Row key={Int.toString(index)} release featured={index == 0} />
        )
        ->React.array}
      </ol>
    </div>
  </section>
