/*
 * Copyright (C) 2025 The MobiVM Contributors
 * 
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 * 
 *      http://www.apache.org/licenses/LICENSE-2.0
 * 
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */
package org.robovm.pods.cocoatouch.declared_age_range;

/*<imports>*/
import java.io.*;
import java.nio.*;
import java.util.*;
import org.robovm.objc.*;
import org.robovm.objc.annotation.*;
import org.robovm.objc.block.*;
import org.robovm.rt.*;
import org.robovm.rt.annotation.*;
import org.robovm.rt.bro.*;
import org.robovm.rt.bro.annotation.*;
import org.robovm.rt.bro.ptr.*;
import org.robovm.apple.foundation.*;
import org.robovm.apple.uikit.*;
import org.robovm.apple.coregraphics.*;
import org.robovm.apple.coreanimation.*;
/*</imports>*/

/*<javadoc>*/
/**
 * @since Available in iOS 26.0 and later.
 */
/*</javadoc>*/
/*<annotations>*/@Library(Library.INTERNAL) @NativeClass/*</annotations>*/
/*<visibility>*/public/*</visibility>*/ class /*<name>*/RvmAgeRangeService/*</name>*/ 
    extends /*<extends>*/NSObject/*</extends>*/ 
    /*<implements>*//*</implements>*/ {

    /*<ptr>*/public static class RvmAgeRangeServicePtr extends Ptr<RvmAgeRangeService, RvmAgeRangeServicePtr> {}/*</ptr>*/
    /*<bind>*/static { ObjCRuntime.bind(RvmAgeRangeService.class); }/*</bind>*/
    /*<constants>*//*</constants>*/
    /*<constructors>*/
    protected RvmAgeRangeService() {}
    protected RvmAgeRangeService(Handle h, long handle) { super(h, handle); }
    protected RvmAgeRangeService(SkipInit skipInit) { super(skipInit); }
    /*</constructors>*/
    /*<properties>*/
    
    /*</properties>*/
    /*<members>*//*</members>*/
    /*<methods>*/
    @Method(selector = "requestAgeRangeWithAgeGates:::in:completionHandler:")
    protected native void requestAgeRange(@MachineSizedSInt long threshold1, NSNumber threshold2, NSNumber threshold3, UIViewController viewController, @Block VoidBlock2<RvmAgeRangeService_Response, NSError> completionHandler);
    /**
     * @since Available in iOS 26.2 and later.
     */
    @Method(selector = "isEligibleForAgeFeaturesWithCompletionHandler:")
    public native void isEligibleForAgeFeatures(@Block VoidBlock2<Boolean, NSError> completionHandler);
    /**
     * @since Available in iOS 26.4 and later.
     */
    @Method(selector = "getRequiredRegulatoryFeaturesWithCompletionHandler:")
    protected native void getRequiredRegulatoryFeatures0(@Block VoidBlock2<NSSet<NSNumber>, NSError> completionHandler);
    /**
     * @since Available in iOS 26.4 and later.
     */
    @Method(selector = "showSignificantUpdateAcknowledgmentIn:updateDescription:completionHandler:")
    public native void showSignificantUpdateAcknowledgment(UIWindowScene windowScene, String updateDescription, @Block VoidBlock1<NSError> completionHandler);
    @Method(selector = "shared")
    public static native RvmAgeRangeService shared();
    @Method(selector = "ErrorDomain")
    public static native String ErrorDomain();
    /*</methods>*/
}
