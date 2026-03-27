// listener to receive message from background.js
// for handling toggle button in popup.js
browser.runtime.onMessage.addListener(
  (request, _sender, _sendResponse) => {
    console.log("Received request: ", request);
    if (request.type === "toggleEnabled") {
      toggleInvert();
    }
  },
);

function enableColorInvert() {
  document.documentElement.style.filter = "invert(1) hue-rotate(180deg)";
}

function disableColorInvert() {
  document.documentElement.style.filter = "";
}

function toggleInvert() {
  const enabled = document.documentElement.style.filter.includes("invert");
  if (enabled === true) {
    disableColorInvert();
  } else {
    enableColorInvert();
  }
}

function checkColorInvertSetting() {
  browser.runtime.sendMessage({ type: "getEnabled" }).then((response) => {
    console.log("Received response: ", response);
    response.enabled === true ? enableColorInvert() : disableColorInvert();
  });
}

// check invert enabled on page enter foreground
// for iOS (different from macOS), there isn't an API to send message from app to extension
// However, we also won't need it because there won't be multiple apps opened (in foreground) simultaneously
document.addEventListener("visibilitychange", () => {
  console.log("visibilitychange: ", document.visibilityState);
  if (document.visibilityState === "visible") {
    checkColorInvertSetting();
  }
});

// check invert enabled on page load
checkColorInvertSetting();
