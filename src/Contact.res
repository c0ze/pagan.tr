type card = {
  caption: string,
  title: string,
  href: string,
}

let cards = [
  {caption: "Current Label", title: "Stygian Black Hand", href: "https://www.stygianblackhand.com/"},
  {caption: "Archive", title: "Metal Archives", href: "https://www.metal-archives.com/bands/Pagan/4260"},
]

@react.component
let make = () =>
  <section id="contact" className="border-t border-border bg-card py-20 md:py-24">
    <div className="mx-auto grid w-full max-w-6xl items-center gap-12 px-6 md:grid-cols-[1fr_auto]">
      <div>
        <Ui.SectionLabel numeral="VI" text="Contact" />
        <p className="mt-4 text-lg text-muted-foreground md:text-[21px]">
          {React.string("For bookings and inquiries")}
        </p>
        <a
          href="mailto:contact@pagan.tr"
          className="mt-2 inline-block break-all text-4xl italic text-foreground hover:text-accent md:text-[64px]">
          {React.string("contact@pagan.tr")}
        </a>
      </div>
      <ul className="grid grid-cols-2 gap-3 md:gap-5">
        {cards
        ->Array.map(card =>
          <li key=card.title>
            <a
              href=card.href
              target="_blank"
              rel="noopener noreferrer"
              className="group flex h-full min-h-40 flex-col justify-between border border-border p-4 hover:border-accent md:min-h-50 md:w-60 md:p-6">
              <span
                className="font-title text-[10px] font-bold uppercase tracking-[0.3em] text-muted-foreground md:text-xs">
                {React.string(card.caption)}
              </span>
              <span
                className="my-4 font-display text-[26px] font-semibold leading-[1.05] text-foreground md:text-[38px]">
                {React.string(card.title)}
              </span>
              <span
                className="font-title text-[10px] font-bold uppercase tracking-[0.2em] text-accent md:text-xs">
                {React.string("Visit" ++ Ui.externalArrow)}
              </span>
            </a>
          </li>
        )
        ->React.array}
      </ul>
    </div>
  </section>
