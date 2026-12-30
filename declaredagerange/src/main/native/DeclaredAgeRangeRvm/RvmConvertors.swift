import Foundation
import DeclaredAgeRange

@available(iOS 26.0, macOS 26.0, *)
@available(visionOS, unavailable)
extension AgeRangeService {
    func toRvm() -> RvmAgeRangeService { RvmAgeRangeService(raw: self) }
}


@available(iOS 26.0, macOS 26.0, *)
extension AgeRangeService.ParentalControls {
    func toRvm() -> RvmAgeRangeService.ParentalControls { RvmAgeRangeService.ParentalControls(raw: self) }
}

@available(iOS 26.0, macOS 26.0, *)
extension AgeRangeService.AgeRangeDeclaration {
    func toRvm() -> RvmAgeRangeService.AgeRangeDeclaration {
        switch self {
        case .selfDeclared: return RvmAgeRangeService.AgeRangeDeclaration.selfDeclared
        case .guardianDeclared: return RvmAgeRangeService.AgeRangeDeclaration.guardianDeclared
        default:
            if #available(iOS 26.5, *) {
                if case .confirmed = self {
                    return RvmAgeRangeService.AgeRangeDeclaration.confirmed
                }
            }
            return RvmAgeRangeService.AgeRangeDeclaration.unknown
        }
    }
}

@available(iOS 26.0, macOS 26.0, *)
extension AgeRangeService.AgeRange {
    func toRvm() -> RvmAgeRangeService.AgeRange { RvmAgeRangeService.AgeRange(raw: self) }
}

@available(iOS 26.0, macOS 26.0, *)
extension AgeRangeService.Response {
    func toRvm() -> RvmAgeRangeService.Response {
        return switch self {
        case .declinedSharing: RvmAgeRangeService.Response.declinedSharing
        case .sharing(let range): RvmAgeRangeService.Response.sharing(range: range.toRvm())
        @unknown default: RvmAgeRangeService.Response.unknown
        }
    }
}

@available(iOS 26.0, macOS 26.0, *)
extension AgeRangeService.Error {
    func toRvmCode() -> Int {
        switch self {
        case .notAvailable: return RvmAgeRangeService.ErrorCode.notAvailable.rawValue
        case .invalidRequest: return RvmAgeRangeService.ErrorCode.invalidRequest.rawValue
        default:
            if #available(iOS 27.0, *) {
                if case .invalidAccount = self {
                    return RvmAgeRangeService.ErrorCode.invalidAccount.rawValue
                }
                if case .declinedOnboarding = self {
                    return RvmAgeRangeService.ErrorCode.declinedOnboarding.rawValue
                }
                if case .network = self {
                    return RvmAgeRangeService.ErrorCode.network.rawValue
                }
            }
            return RvmAgeRangeService.ErrorCode.unknown.rawValue
        }
    }
    
    func toRvm() -> NSError {
        return NSError(domain: RvmAgeRangeService.ErrorDomain, code: toRvmCode(), userInfo: (self as NSError).userInfo)
    }
}

@available(iOS 26.4, macOS 26.4, *)
extension AgeRangeService.RegulatoryFeature {
    func toRvmCode() -> Int {
        return switch self {
        case .significantAppChangeRequiresAdultNotification: RvmAgeRangeService.RegulatoryFeature.significantAppChangeRequiresAdultNotification.rawValue
        case .significantAppChangeRequiresParentalConsent: RvmAgeRangeService.RegulatoryFeature.significantAppChangeRequiresParentalConsent.rawValue
        case .declaredAgeRangeRequired: RvmAgeRangeService.RegulatoryFeature.declaredAgeRangeRequired.rawValue
        @unknown default: RvmAgeRangeService.RegulatoryFeature.unknown.rawValue
        }
    }
    
    func toRvm() -> RvmAgeRangeService.RegulatoryFeature {
        return RvmAgeRangeService.RegulatoryFeature(rawValue: toRvmCode()) ?? RvmAgeRangeService.RegulatoryFeature.unknown
    }
}


//
// Generic Error to possible NSError
//
@available(iOS 26.0, macOS 26.0, *)
extension Error {
    func toRvmError() -> Error {
        return switch self {
        case let e as AgeRangeService.Error : e.toRvm()
        default: self
        }
    }
}
