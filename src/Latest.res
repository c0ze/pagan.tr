@module("./assets/covers/acolytes.webp") external acolytesCover: string = "default"

@react.component
let make = () =>
  <section id="latest" className="py-20 md:py-28">
    <div className="mx-auto w-full max-w-6xl px-6">
      <Ui.SectionLabel numeral="I" text="Latest Release" />
      <div className="mt-8 grid items-center gap-12 md:grid-cols-[minmax(0,34rem)_1fr] md:gap-20">
        <div className="relative mr-3 mb-3">
          <div
            ariaHidden=true className="absolute inset-0 translate-x-3 translate-y-3 border border-primary"
          />
          <img
            src=acolytesCover
            alt="Acolytes cover art"
            width="640"
            height="640"
            loading=#lazy
            className="relative aspect-square w-full border border-border object-cover shadow-[0_30px_60px_rgba(0,0,0,0.6)]"
          />
        </div>
        <div>
          <p
            className="font-title text-sm font-semibold uppercase tracking-[0.3em] text-muted-foreground">
            {React.string(`EP · 2024`)}
          </p>
          <h2
            className="mt-2 font-display text-7xl font-semibold leading-none text-foreground md:text-9xl">
            {React.string("Acolytes")}
          </h2>
          <p className="mt-6 max-w-md text-xl leading-relaxed text-prose md:text-[22px]">
            {React.string("Latest offering from the depths of the underground.")}
          </p>
          <div className="mt-10 grid grid-cols-2 gap-3 sm:flex sm:gap-5">
            <a
              href="https://open.spotify.com/album/02azDsT2v1xCQ0yjLob72H"
              target="_blank"
              rel="noopener noreferrer"
              className={Ui.buttonFilled ++ " sm:min-w-56"}>
              {React.string("Spotify")}
            </a>
            <a
              href="https://pagantr.bandcamp.com/album/acolytes"
              target="_blank"
              rel="noopener noreferrer"
              className={Ui.buttonOutline ++ " sm:min-w-56"}>
              {React.string("Bandcamp")}
            </a>
          </div>
        </div>
      </div>
    </div>
  </section>
