let getIsDark: unit => bool = %raw(`
  function() {
    return document.documentElement.classList.contains("dark");
  }
`)

let setThemeClass: bool => unit = %raw(`
  function(isDark) {
    var theme = isDark ? "dark" : "light";
    document.documentElement.className = theme;
    try {
      localStorage.setItem("theme", theme);
    } catch (e) {}
  }
`)

module SkullIcon = {
  @react.component
  let make = (~className="") => {
    <svg
      xmlns="http://www.w3.org/2000/svg"
      viewBox="0 0 24 24"
      fill="none"
      stroke="currentColor"
      strokeWidth="1.5"
      strokeLinecap="round"
      strokeLinejoin="round"
      className>
      <circle cx="9" cy="12" r="1" fill="currentColor" />
      <circle cx="15" cy="12" r="1" fill="currentColor" />
      <path d="M8 20v2h8v-2" />
      <path d="M12.5 17l-.5 3" />
      <path d="M11.5 17l.5 3" />
      <path
        d="M20 12.5c0-4.694-3.5-8.5-8-8.5s-8 3.806-8 8.5c0 2.12.845 4.108 2.322 5.593A3.5 3.5 0 0 0 9 21h6a3.5 3.5 0 0 0 2.678-2.907A8.46 8.46 0 0 0 20 12.5z"
      />
    </svg>
  }
}

@react.component
let make = () => {
  // Start as the prerendered HTML did (dark) so hydration matches, then read
  // the real theme. The icon's rotation follows the html class via CSS, so
  // light-theme visitors don't see it turn on load.
  let (isDark, setIsDark) = React.useState(() => true)
  React.useEffect0(() => {
    setIsDark(_ => getIsDark())
    None
  })

  let toggleTheme = _ => {
    let newIsDark = !isDark
    setIsDark(_ => newIsDark)
    setThemeClass(newIsDark)
  }

  let buttonClass =
    // Lives in the header over the always-dark hero, so fixed colors.
    "flex items-center justify-center size-10 rounded-full border transition-colors duration-300 border-bone/30 text-bone hover:border-ember hover:text-ember"

  let iconClass =
    "w-5 h-5 transition-transform duration-300 rotate-180 dark:rotate-0"

  <button
    onClick=toggleTheme
    className=buttonClass
    ariaLabel={isDark ? "Switch to light mode" : "Switch to dark mode"}
    title={isDark ? "Switch to light mode" : "Switch to dark mode"}>
    <SkullIcon className=iconClass />
  </button>
}
