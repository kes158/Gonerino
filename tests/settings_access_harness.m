#import <Foundation/Foundation.h>
#import "SettingsAccess.h"

@interface Probe : NSObject {
@public
    id _content;
}
@property(nonatomic, strong) id model;
@property(nonatomic) NSUInteger category;
@end

@implementation Probe
- (id)valueForKey:(NSString *)key {
    // Missing KVC fields can crash the real app during exception unwinding.
    abort();
}
@end

int main(void) {
    @autoreleasepool {
        Probe *probe = [Probe new];
        probe.model = @"known object";
        probe.category = 73;
        probe->_content = @"known ivar";
        NSCAssert([SettingsObjectValue(probe, @"model") isEqual:@"known object"], @"object getter");
        NSCAssert([SettingsObjectValue(probe, @"category") isEqual:@73], @"numeric getter");
        NSCAssert([SettingsObjectValue(probe, @"content") isEqual:@"known ivar"], @"object ivar");
        NSCAssert(SettingsObjectValue(probe, @"navigationEndpoint") == nil, @"missing key must not invoke KVC");
        NSCAssert([SettingsObjectValue(@{@"category":@23}, @"category") isEqual:@23], @"dictionary key");
        NSCAssert(SettingsObjectValue(@{}, @"missing") == nil, @"missing dictionary key");
        NSCAssert(SettingsObjectValue(nil, @"model") == nil, @"nil object");
    }
    return 0;
}
