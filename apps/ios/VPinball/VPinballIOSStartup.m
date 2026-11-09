#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>
#import <objc/runtime.h>
#import <stdatomic.h>

#include "../../../lib/src/VPinballLib_iOS.h"

extern void VPinball_IOSStartup(void* window);
extern void VPinball_IOSOpenURL(const char* url);

// Frame rate: SDL's main loop runs from a CADisplayLink (SDLIosMainCallbacksDisplayLink) that asks a 120 Hz screen
// for 80-120 Hz. Its tick is wrapped here so the screen is asked for the rate the player chose instead:
// 60 (60, 60, 60) or 120 (80, 120, 120).
static atomic_int s_wantedFps = 0;
static int s_appliedFps = 0;
static void (*s_sdlAppIteration)(id, SEL, CADisplayLink*) = NULL;

static void vpinball_app_iteration(id self, SEL cmd, CADisplayLink* sender)
{
    const int wanted = atomic_load(&s_wantedFps);
    if (wanted != 0 && wanted != s_appliedFps && sender != nil) {
        s_appliedFps = wanted;
        sender.preferredFrameRateRange = wanted > 60 ? CAFrameRateRangeMake(80, 120, 120) : CAFrameRateRangeMake(60, 60, 60);
        NSLog(@"VPinball: screen asked for %d FPS", wanted);
    }
    s_sdlAppIteration(self, cmd, sender);
}

static void vpinball_set_frame_rate(int fps, int feedback)
{
    atomic_store(&s_wantedFps, fps > 60 ? 120 : 60);
    if (feedback) {
        dispatch_async(dispatch_get_main_queue(), ^{
            UIImpactFeedbackGenerator* haptic = [[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleMedium];
            [haptic impactOccurred];
        });
    }
}

static void vpinball_hook_display_link(void)
{
    Class cls = NSClassFromString(@"SDLIosMainCallbacksDisplayLink");
    Method method = cls ? class_getInstanceMethod(cls, NSSelectorFromString(@"appIteration:")) : NULL;
    if (method == NULL) {
        NSLog(@"VPinball: SDL's display link not found, the screen keeps its own frame rate");
        return;
    }
    s_sdlAppIteration = (void (*)(id, SEL, CADisplayLink*))method_setImplementation(method, (IMP)vpinball_app_iteration);
}

__attribute__((constructor))
static void vpinball_register_ios_handlers(void)
{
    VPinball_SetIOSStartupHandler(VPinball_IOSStartup);
    VPinball_SetIOSOpenURLHandler(VPinball_IOSOpenURL);
    VPinball_SetIOSFrameRateHandler(vpinball_set_frame_rate);
    vpinball_hook_display_link();
}
