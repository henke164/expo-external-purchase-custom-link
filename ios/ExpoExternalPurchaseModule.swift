import ExpoModulesCore
import Foundation
import StoreKit

public class ExpoExternalPurchaseCustomLinkModule: Module {
  public func definition() -> ModuleDefinition {
    Name("ExpoExternalPurchaseCustomLink")

    Events("onChangeExternalPurchase")

    AsyncFunction("isEligible") { () async throws -> Bool in
      if #available(iOS 18.1, *) {
        do {
          let isEligible = try await ExternalPurchaseCustomLink.isEligible
          return isEligible
        } catch {
          throw NSError(domain: "ERR_IS_ELIGIBLE", code: 0, userInfo: [NSLocalizedDescriptionKey: "An error occurred while checking eligibility: \(error.localizedDescription)"])
        }
      } else {
        throw NSError(domain: "ERR_UNSUPPORTED", code: 0, userInfo: [NSLocalizedDescriptionKey: "iOS 18.1 or higher required."])
      }
    }

    AsyncFunction("showNotice") { () async throws -> String in
      if #available(iOS 18.1, *) {
        do {
          let result = try await ExternalPurchaseCustomLink.showNotice(
            type: .withinApp
          )

          switch result {
          case .continued:
            return "continued"
          case .cancelled:
            return "cancelled"
          @unknown default:
            return "unknown"
          }
        } catch {
          throw NSError(domain: "ERR_PRESENT_NOTICE_SHEET", code: 0, userInfo: [NSLocalizedDescriptionKey: "Failed to present notice sheet: \(error.localizedDescription)"])
        }
      } else {
        throw NSError(domain: "ERR_UNSUPPORTED", code: 0, userInfo: [NSLocalizedDescriptionKey: "iOS 17.4 or higher required."])
      }
    }
  }

  AsyncFunction("getTokens") { () async throws -> [String : String] in
    if #available(iOS 18.1, *) {
      var tokens: [String : String] = [:]
      let tokenTypes = ["ACQUISITION", "SERVICES"]

      for tokenType in tokenTypes {
        do {
          let token = try await ExternalPurchaseCustomLink.token(for: tokenType)
          if let token {
            tokens[tokenType] = token.value
          }
        }
        catch {
          // Failed to get a token of type `tokenType`.
        }
      }

      return tokens;
    } else {
      throw NSError(domain: "ERR_UNSUPPORTED", code: 0, userInfo: [NSLocalizedDescriptionKey: "iOS 17.4 or higher required."])
    }
  }
}