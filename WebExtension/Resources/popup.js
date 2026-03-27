
function toggleInvert() {
  browser.runtime.sendMessage({ type: "toggleEnabled" });
}

document.getElementById("toggle").addEventListener("click", toggleInvert);
