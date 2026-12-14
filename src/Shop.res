// An illustration of the shop's first screen. The command itself is real.
module Terminal = {
  @react.component
  let make = () =>
    <figure
      ariaLabel="Example SSH shop session"
      className="border border-[hsl(27_11%_16%)] bg-void text-[hsl(38_15%_69%)] shadow-[0_30px_60px_rgba(0,0,0,0.5)]">
      <div className="relative flex h-10 items-center gap-2 bg-[hsl(24_12%_11%)] px-4">
        <span ariaHidden=true className="size-2.5 rounded-full bg-rust" />
        <span ariaHidden=true className="size-2.5 rounded-full bg-[hsl(27_11%_20%)]" />
        <span ariaHidden=true className="size-2.5 rounded-full bg-[hsl(27_11%_20%)]" />
        <figcaption
          className="absolute inset-x-0 text-center font-mono text-xs text-ash">
          {React.string(`shop.pagan.tr — ssh`)}
        </figcaption>
      </div>
      <pre className="overflow-x-auto px-6 py-6 font-mono text-sm leading-relaxed md:px-8 md:text-[17px]">
        <code>
          <span className="text-ember"> {React.string("$ ")} </span>
          <span className="text-bone"> {React.string("ssh shop.pagan.tr")} </span>
          {React.string("\n\n")}
          <span className="text-bone">
            {React.string(`╔══ PAGAN · SHOP ══╗`)}
          </span>
          {React.string("\n\n[1] CDs\n[2] Merchandise\n[3] Cart\n[q] Quit\n\n")}
          <span className="text-ember"> {React.string(`› `)} </span>
          <span ariaHidden=true className="text-bone"> {React.string(`█`)} </span>
        </code>
      </pre>
    </figure>
}

@react.component
let make = () =>
  <section id="shop" className="relative isolate overflow-hidden bg-card py-20 md:py-28">
    <div
      ariaHidden=true
      className="absolute inset-y-0 right-0 -z-10 w-full bg-[radial-gradient(ellipse_at_75%_50%,hsl(8_71%_32%/0.2),transparent_60%)]"
    />
    <div className="mx-auto grid w-full max-w-6xl items-center gap-12 px-6 md:grid-cols-2 md:gap-20">
      <div>
        <Ui.SectionLabel numeral="IV" text="Shop" />
        <Ui.SectionHeading text="Physical artifacts" />
        <p className="mt-6 max-w-md text-lg leading-relaxed text-prose md:text-[21px]">
          {React.string("Connect to our terminal shop to browse and order available CDs and merchandise.")}
        </p>
        <p className="mt-8 font-mono text-xs text-muted-foreground md:text-[13px]">
          {React.string("* Requires an SSH client. Keys not stored.")}
        </p>
      </div>
      <Terminal />
    </div>
  </section>
