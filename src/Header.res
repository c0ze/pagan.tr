// Close the phone menu when one of its links is followed.
let closeMenu: ReactEvent.Mouse.t => unit = %raw(`
  function(event) {
    var menu = event.currentTarget.closest("[popover]");
    if (menu && menu.matches(":popover-open")) menu.hidePopover();
  }
`)

let sections = [
  ("biography", "Biography"),
  ("discography", "Discography"),
  ("shop", "Shop"),
  ("media", "Media"),
  ("contact", "Contact"),
]

module MenuIcon = {
  @react.component
  let make = () =>
    <svg
      ariaHidden=true
      viewBox="0 0 24 24"
      fill="none"
      stroke="currentColor"
      strokeWidth="1.5"
      strokeLinecap="round"
      className="size-6">
      <path d="M3 7h18M3 12h18M9 17h12" />
    </svg>
}

// Sits over the hero, which stays dark in both themes, so it uses fixed colors.
@react.component
let make = () =>
  <header className="absolute inset-x-0 top-0 z-30 text-bone">
    <div
      className="mx-auto flex h-20 w-full max-w-[82rem] items-center justify-between gap-6 border-b border-bone/15 px-6 md:px-10 lg:px-16">
      <a
        href="#top"
        className="font-title text-[15px] font-bold uppercase tracking-[0.4em] hover:text-ember">
        {React.string("Pagan")}
      </a>
      <nav ariaLabel="Primary" className="flex items-center gap-4 md:gap-6 lg:gap-9">
        <button
          type_="button"
          popoverTarget="site-menu"
          ariaControls="site-menu"
          className="flex size-11 items-center justify-center hover:text-ember md:hidden">
          <MenuIcon />
          <span className="sr-only"> {React.string("Menu")} </span>
        </button>
        <ul id="site-menu" popover=Auto className="site-menu">
          {sections
          ->Array.map(((id, label)) =>
            <li key=id>
              <a
                href={"#" ++ id}
                onClick=closeMenu
                className="block px-5 py-3 font-title text-sm font-semibold uppercase tracking-[0.2em] hover:text-ember md:p-0">
                {React.string(label)}
              </a>
            </li>
          )
          ->React.array}
        </ul>
        <ThemeToggle />
      </nav>
    </div>
  </header>
