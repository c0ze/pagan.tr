@send external hasChildNodes: Dom.element => bool = "hasChildNodes"

// The phone menu is a native popover; load the polyfill only where it's missing.
%%raw(`
if (!Object.hasOwn(HTMLElement.prototype, "popover")) {
  import("@oddbird/popover-polyfill");
}
`)

switch ReactDOM.querySelector("#root") {
| Some(rootElement) =>
  // Built pages arrive prerendered (scripts/prerender.js); the dev server's don't.
  if rootElement->hasChildNodes {
    ReactDOM.Client.hydrateRoot(rootElement, <App />)->ignore
  } else {
    let root = ReactDOM.Client.createRoot(rootElement)
    ReactDOM.Client.Root.render(root, <App />)
  }
| None => ()
}
