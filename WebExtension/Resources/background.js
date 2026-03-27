// extension -> app
browser.runtime.onMessage.addListener((request, sender, sendResponse) => {
  console.log("Received request: ", request);

  // message from content.js
  if (request.type === "getEnabled") {
    // send message to iOS App Side
    browser.runtime.sendNativeMessage(
      { type: "getEnabled" },
      function (response) {
        console.log("Received sendNativeMessage response: \n", response);
        // send message to content.js
        sendResponse({
          "enabled": response.enabled,
        });
      },
    );
  }

  // message from popup.js
  if (request.type === "toggleEnabled") {
    const message = {
      type: "toggleEnabled",
    };
    // send message to iOS App Side
    browser.runtime.sendNativeMessage(message);

    // send message to content js for the active tab
    // browser.runtime.sendMessage(message);
    browser.tabs.query({ active: true, currentWindow: true }, (tabs) => {
      if (tabs[0]) {
        browser.tabs.sendMessage(tabs[0].id, message);
      }
    });
  }

  return true;
});
