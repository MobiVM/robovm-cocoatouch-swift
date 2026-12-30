
import Foundation
import DeclaredAgeRange
import UIKit
import SwiftUI

/// A request for the age range of a person
/// logged onto the current device.
///
/// Use `AgeRangeService` to request a person's age range and manage their access to content on your app. This service enables
/// you to create age-appropriate experiences while respecting people's privacy and meeting regulatory requirements.
/// The system presents an interface that describes the data you're requesting and asks people to grant permission to share their age range with your app.
///
/// The following code demonstrates how to request a person's age range and determine what content to display
/// on your app's landing page based on their age group:
///
/// @TabNavigator {
/// @Tab("SwiftUI") {
/// ```swift
/// import SwiftUI
/// import DeclaredAgeRange
///
/// @Environment(\.requestAgeRange) var requestAgeRange
///
/// func checkAgeRange() async {
///     guard let response = try? await requestAgeRange(ageGates: 13, 15, 18),
///     case let .sharing(ageRange) = response else {
///         return // Person declined sharing, or other error.
///     }
///
///     guard let lowerBound = ageRange.lowerBound else {
///         // Person is under 13; enable age-appropriate experience.
///         return
///     }
///
///     if lowerBound >= 18 {
///         // Enable features for age 18 and older.
///     } else if lowerBound >= 15 {
///         // Enable features for ages 15-17.
///     } else {
///         // Enable features for ages 13-14.
///     }
/// }
/// ```
/// }
/// @Tab("UIKit and AppKit") {
/// ```swift
/// // import UIKit for iOS and iPadOS.
/// // import AppKit for macOS.
/// import DeclaredAgeRange
///
/// func checkAgeRange() async {
///     guard let response = try? await requestAgeRange(
///         ageGates: 13, 15, 18,
///         in: viewControllerOrWindow // Use UIViewController in UIKit or NSWindow in AppKit.
///     ),
///     case let .sharing(ageRange) = response else {
///         return // Person declined sharing, or other error.
///     }
///
///     guard let lowerBound = ageRange.lowerBound else {
///         // Person is under 13; enable age-appropriate experience.
///         return
///     }
///
///     if lowerBound >= 18 {
///         // Enable features for age 18 and older.
///     } else if lowerBound >= 15 {
///         // Enable features for ages 15-17.
///     } else {
///         // Enable features for ages 13-14.
///     }
/// }
/// ```
/// }
/// }
///
/// The system may override your age gates based on the local regulations of the person's geographic location.
/// Age ranges provide the minimum information necessary for content decisions while protecting privacy.
/// Parental controls and family sharing settings may affect the availability and accuracy of age information.
@available(iOS 26.0, macOS 26.0, *)
@available(visionOS, unavailable)
@objc(RvmAgeRangeService)
public class RvmAgeRangeService: NSObject {
    let raw: AgeRangeService
    init(raw: AgeRangeService) {
        self.raw = raw
    }

    /// The singleton app instance.
    ///
    /// Use `shared` to access the ``AgeRangeService`` instance in your app.
    @objc public static var shared: RvmAgeRangeService { AgeRangeService.shared.toRvm()  }

    /// An error that occurs when an age range request fails.
    @objc(RvmAgeRangeService_Error)
    public enum ErrorCode : Int {
        case unknown = -1

        /// Indicates the system was unable to share the person's age range.
        ///
        /// You receive this error when the system prompts a
        /// person and they decide not to share their age range with your app.
        case notAvailable

        /// Indicates your request contains invalid parameters or configuration.
        case invalidRequest

        /// Indicates the current Apple Account isn't eligible for age range sharing.
        ///
        /// You receive this error when no Apple Account is signed in on the device, or when the
        /// signed-in account, such as a managed or enterprise account, isn't eligible to share an
        /// age range.
        @available(iOS 27.0, macOS 27.0, *)
        case invalidAccount

        /// Indicates the person declined the age range onboarding flow.
        ///
        /// You receive this error when the person dismisses or opts out of the system onboarding interface
        /// required to set up age range sharing.
        @available(iOS 27.0, macOS 27.0, *)
        case declinedOnboarding

        /// Indicates a network or server issue prevented completing the age range request.
        ///
        /// You receive this error when the system can't reach the server to fetch or update the age range
        /// or related parental controls information. Retry the request when network conditions improve.
        @available(iOS 27.0, macOS 27.0, *)
        case network
    }

    /// Constants that describe how an adult, parent, or guardian set the age range.
    ///
    /// The system provides this information to help you understand the reliability and source of the age range data.
    /// Different declaration types may be appropriate for different types of content experiences in your app.
    @objc(RvmAgeRangeService_AgeRangeDeclaration)
    public enum AgeRangeDeclaration: Int {
        case unknown = -1

        /// Indicates the person signed in to iCloud to set their own age range.
        case selfDeclared

        /// Indicates a parent, guardian, or Family Organizer in a Family Sharing group set the age range.
        case guardianDeclared

        /// Indicates a user's age range was set using a scrutinized method, like a credit card or government ID.
        @available(iOS 26.5, macOS 26.5, *)
        case confirmed
    }

    /// An option set to define parental controls enabled and shared as a part of age range declaration.
    @objc(RvmAgeRangeService_ParentalControls)
    public class ParentalControls : NSObject {
        let raw: AgeRangeService.ParentalControls
        init(raw: AgeRangeService.ParentalControls) {
            self.raw = raw
        }

        /// Indicates that the system limits communication features for the minor.
        ///
        /// When this option is present, the parent or guardian has enabled communication restrictions in Screen Time
        /// on behalf of their child or teen.
        @objc public static var communicationLimits: RvmAgeRangeService.ParentalControls { AgeRangeService.ParentalControls.communicationLimits.toRvm() }

        /// A list of active parental controls, for debugging purposes.
        ///
        /// Returns a comma separated list of the parental control options currently enabled.
        @objc public override var description: String { raw.description }
        
        @objc public func contains(other: ParentalControls) -> Bool { raw.contains(other.raw) }
    }

    /// Information about a person's age range based on their response to your age range request.
    ///
    /// This provides the minimum information necessary for you to make content decisions
    /// while protecting the person's privacy. Rather than receiving an exact age, you receive age range bounds
    /// that correspond to your specified age gates.
    ///
    /// For more information about requesting age ranges, refer to ``requestAgeRange(ageGates:_:_:in:)``.
    @objc(RvmAgeRangeService_AgeRange)
    public class AgeRange: NSObject {
        let raw: AgeRangeService.AgeRange
        init(raw: AgeRangeService.AgeRange) {
            self.raw = raw
        }

        /// The minimum age in the person's declared age range.
        ///
        /// When this value is `nil`, the person's age range is below your lowest specified age, indicating
        /// they are under your minimum age requirement. When the value is present, it represents the lowest
        /// age that the person meets or exceeds.
        ///
        /// For example, if you specify ``ageGates`` of `13`, `16`, and `18`, and receive a `lowerBound` of `16`,
        /// the person is at least `16` years old, but may or may not be `18` or older.
        @objc public var lowerBound: NSNumber? { raw.lowerBound.map(NSNumber.init) }

        /// The maximum age in the person's declared age range.
        ///
        /// When this value is `nil`, there's no upper bound to the person's age range, indicating they
        /// meet or exceed your highest ``ageGate``. When present, this value represents the highest ``ageGate``
        /// the person is confirmed to be under.
        ///
        /// Use with `lowerBound` to provide age range boundaries
        /// for content decision making.
        @objc public var upperBound: NSNumber? { raw.upperBound.map(NSNumber.init) }

        /// Information about how the person set their age range.
        ///
        /// This property provides context about the reliability and source of the age information.
        /// Use this information to determine the appropriate level of content restriction
        /// required for your app's features.
        ///
        /// For more information about declaration types, refer to ``AgeRangeService/AgeRangeDeclaration``.
        @objc public var ageRangeDeclaration: RvmAgeRangeService.AgeRangeDeclaration { raw.ageRangeDeclaration?.toRvm() ?? RvmAgeRangeService.AgeRangeDeclaration.unknown }

        /// The parental controls that are active on the device.
        ///
        /// It's important to note that the minimum age of legal adulthood varies depending on the region associated
        /// with someone's Apple account.  If ``activeParentalControls`` is empty, either the device
        /// doesn't have parental controls enabled as part of the response or a person's age doesn't fall into the
        /// reporting range for the specific region.
        @objc public var activeParentalControls: RvmAgeRangeService.ParentalControls { raw.activeParentalControls.toRvm() }
    }

    /// A response indicating whether a person shared their age range or declined to share it.
    @objc(RvmAgeRangeService_Response)
    public class Response: NSObject {
        @objc public static let unknown = Response()

        /// Indicates the person declined to share their age range with your app.
        @objc public static let declinedSharing = Response()

        /// Contains the person's shared age range information.
        ///
        /// When you receive this response, the person successfully shared their age information.
        /// Use the associated `AgeRange` value to make appropriate content decisions for your app.
        ///
        /// - Parameter range: The age range information provided by the person.
        @objc(RvmAgeRangeService_Response_sharing)
        public class sharing: Response {
            @objc public let range: RvmAgeRangeService.AgeRange
            init(range: RvmAgeRangeService.AgeRange) {
                self.range = range
            }
        }
    }
    
    /// Defines the regulatory features that your app may need to support.
    @available(iOS 26.4, macOS 26.4, *)
    @objc(RvmAgeRangeService_RegulatoryFeature)
    public enum RegulatoryFeature: Int {
        case unknown = -1
        
        /// Indicates that adult users must acknowledge your app's significant change.
        case significantAppChangeRequiresAdultNotification
        
        /// Indicates a parent or guardian is required to acknowledge and consent to a significant app change.
        case significantAppChangeRequiresParentalConsent
        
        /// Indicates the person is required to share their age range with your app.
        case declaredAgeRangeRequired
    }

    /// Requests an age range for the person signed in to iCloud on the device.
    ///
    /// Use ``requestAgeRange(ageGates:_:_:in:)`` to implement age-appropriate experiences in your app.
    /// People who meet the minimum age requirements that you specify can access age-appropriate features and content.
    ///
    /// This method presents a system-provided interface that explains what information a person shares with your app
    /// and allows people to make an informed decision about providing their age range information to your app.
    ///
    /// The system may return age ranges that override the age gates you specify based on the
    /// person's location and applicable regulations. When local regulations require specific age gates, the returned
    /// age range reflects regulatory requirements rather than the bounds of your age gates.
    /// - Parameters:
    ///   - threshold1: The primary age threshold for your app.
    ///   - threshold2: An optional second age threshold that creates an additional age range.
    ///   - threshold3: An optional third age threshold that creates a final age range.
    ///   - viewController: The view controller that anchors the system UI presentation. The system UI
    ///     appears modally over this view controller.
    /// - Returns: An ``AgeRangeService/Response`` value containing either the person's age range or an
    /// indication that the person declined to share their age range.
    /// - Throws: An ``AgeRangeService/Error`` when the request fails.
    @objc @MainActor
    public func requestAgeRange(ageGates threshold1: Int, _ threshold2: NSNumber? = nil, _ threshold3: NSNumber? = nil,
                                in viewController: UIViewController,
                                completionHandler: @escaping (RvmAgeRangeService.Response?, Error?) -> Void
    ) {
        Task.detached {
            do {
                let response = try await self.raw.requestAgeRange(ageGates: threshold1, threshold2?.intValue, threshold3?.intValue, in: viewController)
                completionHandler(response.toRvm(), nil)
            } catch let e {
                completionHandler(nil, e.toRvmError())
            }
        }
    }
    
    /// A Boolean value that indicates whether an adult, teen, or child is eligible for age-gated features.
    ///
    /// Before implementing age-gated features in your app, check whether the person using your app is in a region that requires Age Assurance. For more information, refer to [Next steps for apps distributed in Texas](https://developer.apple.com/news/?id=2ezb6jhj).
    /// Use <doc://com.apple.documentation/documentation/DeclaredAgeRange/AgeRangeService/isEligibleForAgeFeatures> to
    /// determine whether associated laws or regulations may apply to your app based on the person's location and account settings. This
    /// property returns `true` when your app needs to support Age Assurance for the current user.
    /// In macOS, <doc://com.apple.documentation/documentation/DeclaredAgeRange/AgeRangeService/isEligibleForAgeFeatures> returns `false` because the system doesn't require Age Assurance for the person or device. However, you can still call `requestAgeRange` in macOS to get the declared age range.
    ///
    /// - Returns: `true` if your app is eligible for age-gated features; otherwise, `false`.
    /// - Throws: ``Error/notAvailable`` if it's unavailable.
    @available(iOS 26.2, macOS 26.2, *)
    @objc
    public func isEligibleForAgeFeatures(completionHandler: @escaping (Bool, Error?) -> Void
    ) {
        Task.detached {
            do {
                let response = try await self.raw.isEligibleForAgeFeatures
                completionHandler(response, nil)
            } catch let e {
                completionHandler(false, e.toRvmError())
            }
        }
    }

    /// A set of regulatory features that are required for the person.
    ///
    /// Use this property to determine which regulatory features apply to a person using your app based on their region and account settings. This helps you comply with regional requirements when distributing apps on the App Store. For more information, refer to [Next steps for apps distributed in Texas](https://developer.apple.com/news/?id=2ezb6jhj).
    ///
    /// - Returns: A set of ``RegulatoryFeature`` values indicating which regulatory requirements apply to the person.
    /// - Throws: ``Error/notAvailable`` if the regulatory feature's service is unavailable.
    @available(iOS 26.4, macOS 26.4, *)
    @objc
    public func getRequiredRegulatoryFeatures(completionHandler: @escaping (NSSet?, Error?) -> Void
    ) {
        Task.detached {
            do {
                // Convert features to NSSet<NSNumber>
                let features = try await self.raw.requiredRegulatoryFeatures
                let set = NSMutableSet()
                
                for f in features {
                    set.add(f.toRvmCode())
                }
                
                completionHandler(set as NSSet, nil)
            } catch let e {
                completionHandler(nil, e.toRvmError())
            }
        }
    }

    /// Displays a system-provided interface for people to acknowledge a significant app update.
    ///
    /// Call this function to inform people that your app has undergone a significant change
    /// that requires their acknowledgment. For more information on what constitutes a significant app change, refer to <doc://com.apple.documentation/documentation/PermissionKit/SignificantAppUpdateTopic>.
    ///
    /// > Important: Before calling this function, check ``AgeRangeService/RegulatoryFeature``
    /// > to determine if a person must acknowledge your significant app change.
    ///
    /// - Parameters:
    ///   - windowScene: A window scene that presents the acknowledgment interface.
    ///   - updateDescription: A clear description of what changed in your app and why acknowledgment is required.
    /// - Throws: An error if the feature isn't available.
    @available(iOS 26.4, *)
    @available(macOS, unavailable)
    @available(visionOS, unavailable)
    @objc @MainActor
    public func showSignificantUpdateAcknowledgment(in windowScene: UIWindowScene, updateDescription: String,
                                                    completionHandler: @escaping (Error?) -> Void
    ) {
        Task.detached {
            do {
                try await self.raw.showSignificantUpdateAcknowledgment(in: windowScene, updateDescription: updateDescription)
                completionHandler(nil)
            } catch let e {
                completionHandler(e.toRvmError())
            }
        }
    }
}


///
/// Rvm extension to keep constants
///
@available(iOS 26.0, macOS 26.0, *)
extension RvmAgeRangeService {
    @objc static public let ErrorDomain: String = "RvmAgeRangeService.ErrorDomain"
}
