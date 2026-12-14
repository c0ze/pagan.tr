@module("./assets/pagan-logo.webp") external paganLogo: string = "default"
@module("./assets/pagan-band-photo.webp") external bandPhoto: string = "default"

// JSX has no fetchPriority prop, so create the band photo (the LCP image)
// directly, the way Media creates its iframe.
type imgProps = {
  src: string,
  alt: string,
  width: string,
  height: string,
  fetchPriority: string,
  className: string,
}

@module("react")
external createImg: (@as("img") _, imgProps) => React.element = "createElement"

let acolytesSpotify = "https://open.spotify.com/album/02azDsT2v1xCQ0yjLob72H"

// Always dark: the band photo and fog sit behind bone-colored type in both themes.
@react.component
let make = () =>
  <section
    id="top"
    className="relative isolate flex min-h-[100svh] flex-col overflow-hidden bg-void text-bone">
    {createImg({
      src: bandPhoto,
      alt: "The four members of Pagan standing in a misty forest",
      width: "1184",
      height: "864",
      fetchPriority: "high",
      className: "absolute inset-x-0 bottom-0 top-20 -z-30 h-[calc(100%-5rem)] w-full object-cover object-[50%_15%] [mask-image:linear-gradient(to_bottom,transparent,black_6rem)] md:top-32 md:h-[calc(100%-8rem)] md:[mask-image:linear-gradient(to_bottom,transparent,black_10rem)]",
    })}
    <div ariaHidden=true className="absolute inset-0 -z-20 bg-ash/15" />
    <div ariaHidden=true className="fogwrapper absolute inset-0 -z-20 pointer-events-none">
      <div id="foglayer_01" className="fog">
        <div className="image01" />
        <div className="image02" />
      </div>
      <div id="foglayer_02" className="fog">
        <div className="image01" />
        <div className="image02" />
      </div>
      <div id="foglayer_03" className="fog">
        <div className="image01" />
        <div className="image02" />
      </div>
    </div>
    <div
      ariaHidden=true
      className="absolute inset-0 -z-10 bg-[linear-gradient(180deg,hsl(30_10%_4%/0.35)_0%,hsl(30_10%_4%/0.25)_52%,hsl(30_10%_4%/0.85)_80%,var(--color-void)_100%)]"
    />
    <div
      ariaHidden=true
      className="absolute inset-x-0 bottom-0 -z-10 h-2/5 bg-[radial-gradient(ellipse_at_50%_100%,hsl(8_71%_32%/0.35),transparent_70%)]"
    />
    <div
      className="mx-auto flex w-full max-w-6xl flex-1 flex-col items-center justify-between gap-12 px-6 pt-24 pb-14 md:pt-28 md:pb-20">
      <h1 className="w-full max-w-[41rem]">
        <img
          src=paganLogo
          alt="Pagan"
          width="1344"
          height="768"
          className="h-auto w-full drop-shadow-[0_0_30px_rgba(0,0,0,0.9)]"
        />
      </h1>
      <div className="flex w-full flex-col items-center gap-6 text-center">
        <Ui.Runes className="text-xl tracking-[0.7em] text-ember md:text-2xl" />
        <p
          className="flex flex-col gap-1 font-title text-sm font-semibold uppercase tracking-[0.35em] md:flex-row md:text-xl md:tracking-[0.5em]">
          <span> {React.string("Turkish Black Metal")} </span>
          <span>
            <span ariaHidden=true className="hidden md:inline"> {React.string(` · `)} </span>
            {React.string(`Istanbul · 1995`)}
          </span>
        </p>
        <div className="mt-2 flex w-full flex-col gap-3 sm:w-auto sm:flex-row sm:gap-5">
          <a
            href=acolytesSpotify
            target="_blank"
            rel="noopener noreferrer"
            className={Ui.buttonBase ++ " border border-transparent bg-rust text-bone hover:bg-[hsl(8_65%_40%)] sm:min-w-64"}>
            {React.string("Listen to Acolytes")}
          </a>
          <a
            href="#shop"
            className="inline-flex min-h-13 items-center justify-center border border-bone bg-void/60 px-7 font-mono text-[15px] text-bone transition-colors duration-300 hover:border-ember hover:text-ember sm:min-w-64">
            {React.string("$ ssh shop.pagan.tr")}
          </a>
        </div>
      </div>
    </div>
  </section>
