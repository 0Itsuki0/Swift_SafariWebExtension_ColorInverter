//
//  SafariWebExtensionHandler.swift
//  WebExtension
//
//  Created by Itsuki on 2026/03/26.
//

import SafariServices

enum MessageType: String {
    case getEnabled
    case toggleEnabled
}

class SafariWebExtensionHandler: NSObject, NSExtensionRequestHandling {
    func beginRequest(with context: NSExtensionContext) {
        print((context.inputItems.first as? NSExtensionItem)?.userInfo as Any)

        guard let item = context.inputItems.first as? NSExtensionItem,
            // background.js: browser.runtime.sendNativeMessage({type: "getEnabled"}...)
            // -> userInfo: "message": { type = getEnabled }
            let userInfo = item.userInfo as? [String: Any],
            let message = userInfo[SFExtensionMessageKey] as? [String: String],
            let rawType = message["type"],
            let type = MessageType(rawValue: rawType)
        else {
            context.completeRequest(returningItems: nil, completionHandler: nil)
            return
        }

        print(
            "Received message from browser.runtime.sendNativeMessage",
            message
        )

        let response = NSExtensionItem()

        let enabled =
            UserDefaultsKey.colorInvertEnabled.getValue() as? Bool ?? false
        if type == .getEnabled {
            response.userInfo = [SFExtensionMessageKey: ["enabled": enabled]]
        } else {
            UserDefaultsKey.colorInvertEnabled.setValue(value: !enabled)
            response.userInfo = [SFExtensionMessageKey: ["enabled": !enabled]]
        }

        context.completeRequest(
            returningItems: [response],
            completionHandler: nil
        )
    }
}
