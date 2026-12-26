// JSX has no `allow` prop, and the attribute only applies if set before the
// iframe loads, so create the element directly.
type iframeProps = {
  src: string,
  title: string,
  allow: string,
  allowFullScreen: bool,
  loading: string,
  className: string,
}

@module("react")
external createIframe: (@as("iframe") _, iframeProps) => React.element = "createElement"

module VideoEmbed = {
  @react.component
  let make = () =>
    createIframe({
      src: "https://www.youtube.com/embed/REBYO1Aoaos",
      title: "Pagan - Elenyr | Laneth Bir Gece III",
      allow: "accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture",
      allowFullScreen: true,
      loading: "lazy",
      className: "h-full w-full",
    })
}

type social = {
  name: string,
  handle: string,
  href: string,
  rel: string,
}

let socials = [
  {
    name: "YouTube",
    handle: "@pagan-tr",
    href: "https://www.youtube.com/@pagan-tr",
    rel: "noopener noreferrer",
  },
  {
    name: "Spotify",
    handle: "Pagan",
    href: "https://open.spotify.com/artist/0F3XCY66bjiKz0xPGzp8ZN",
    rel: "noopener noreferrer",
  },
  {
    name: "Bandcamp",
    handle: "pagantr.bandcamp.com",
    href: "https://pagantr.bandcamp.com",
    rel: "noopener noreferrer",
  },
  {
    name: "Instagram",
    handle: "@pagantr",
    href: "https://www.instagram.com/pagantr",
    rel: "noopener noreferrer",
  },
  {
    name: "Facebook",
    handle: "pagan.tr",
    href: "https://www.facebook.com/pagan.tr/",
    rel: "noopener noreferrer",
  },
  {
    name: "Mastodon",
    handle: "@Pagan@metalhead.club",
    href: "https://metalhead.club/@Pagan",
    rel: "me noopener noreferrer",
  },
]

@react.component
let make = () =>
  <section id="media" className="py-20 md:py-28">
    <div className="mx-auto w-full max-w-6xl px-6">
      <Ui.SectionLabel numeral="IV" text="Media" />
      <Ui.SectionHeading text="Video and audio" />
      <div className="mt-10 grid gap-12 md:grid-cols-[19fr_9fr] md:gap-20">
        <div>
          <div className="aspect-video w-full border border-border bg-card">
            <VideoEmbed />
          </div>
          <a
            href="https://www.youtube.com/@pagan-tr"
            target="_blank"
            rel="noopener noreferrer"
            className="mt-4 inline-block font-title text-[11px] font-bold uppercase tracking-[0.25em] text-muted-foreground hover:text-accent md:text-[13px]">
            {React.string("youtube.com/@pagan-tr" ++ Ui.externalArrow)}
          </a>
        </div>
        <ul className="border-t border-border">
          {socials
          ->Array.map(social =>
            <li key=social.name className="border-b border-border">
              <a
                href=social.href
                target="_blank"
                rel=social.rel
                className="group flex items-center justify-between gap-4 py-4">
                <span>
                  <span
                    className="block font-title text-sm font-bold uppercase tracking-[0.25em] text-foreground group-hover:text-accent">
                    {React.string(social.name)}
                  </span>
                  <span className="mt-1 block font-mono text-xs text-muted-foreground md:text-[13px]">
                    {React.string(social.handle)}
                  </span>
                </span>
                <span ariaHidden=true className="text-xl text-accent">
                  {React.string(`↗`)}
                </span>
              </a>
            </li>
          )
          ->React.array}
        </ul>
      </div>
    </div>
  </section>
