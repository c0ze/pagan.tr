@module("./assets/pagan-logo.webp") external paganLogo: string = "default"

// The prerendered HTML carries the build year (Vite define, identical in both
// builds, so hydration matches); after mount the visitor's clock takes over.
let buildYear: string = %raw(`__BUILD_YEAR__`)
let currentYear: unit => string = %raw(`() => String(new Date().getFullYear())`)

@react.component
let make = () => {
  let (year, setYear) = React.useState(() => buildYear)
  React.useEffect0(() => {
    setYear(_ => currentYear())
    None
  })

  <footer className="flex flex-col items-center gap-4 px-6 py-14 text-center">
    <img
      src=paganLogo
      alt=""
      width="1344"
      height="768"
      loading=#lazy
      className="h-auto w-40 opacity-55 invert dark:invert-0 md:w-50"
    />
    <Ui.Runes className="text-sm tracking-[0.75em] text-primary md:text-base" />
    <p
      className="flex flex-col gap-1 font-title text-[10px] font-semibold uppercase tracking-[0.3em] text-muted-foreground md:block md:text-xs">
      <span> {React.string(`© ` ++ year ++ ` Pagan · Istanbul`)} </span>
      <span ariaHidden=true className="hidden md:inline"> {React.string(` · `)} </span>
      <a
        href="https://github.com/c0ze/omarchy-pagan-theme"
        target="_blank"
        rel="noopener noreferrer"
        className="hover:text-accent">
        {React.string("Omarchy Theme" ++ Ui.externalArrow)}
      </a>
    </p>
  </footer>
}
