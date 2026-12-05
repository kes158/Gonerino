#import "SettingsAccess.h"
#import <objc/message.h>
#import <objc/runtime.h>

id SettingsObjectValue(id object, NSString *key)
{
    if (!object || key.length == 0)
        return nil;
    // A missing KVC key throws an Objective-C exception. On some sideloaded
    // YouTube binaries the exception unwinder itself crashes, even inside
    // @catch. Only inspect fields that actually exist on the candidate.
    if ([object isKindOfClass:[NSDictionary class]])
        return [(NSDictionary *) object objectForKey:key];

    SEL getter = NSSelectorFromString(key);
    Method method = class_getInstanceMethod(object_getClass(object), getter);
    if (method && method_getNumberOfArguments(method) == 2)
    {
        char returnType[16] = { 0 };
        method_getReturnType(method, returnType, sizeof(returnType));
        switch (returnType[0])
        {
            case '@':
                return ((id (*)(id, SEL)) objc_msgSend)(object, getter);
            case 'q': case 'i': case 's': case 'l': case 'c':
                return @(((long long (*)(id, SEL)) objc_msgSend)(object, getter));
            case 'Q': case 'I': case 'S': case 'L': case 'C': case 'B':
                return @(((unsigned long long (*)(id, SEL)) objc_msgSend)(object, getter));
            default:
                break;
        }
    }

    NSString *ivarName = [@"_" stringByAppendingString:key];
    for (NSString *name in @[ ivarName, key ])
    {
        Ivar ivar = class_getInstanceVariable(object_getClass(object), name.UTF8String);
        if (ivar && ivar_getTypeEncoding(ivar)[0] == '@')
            return object_getIvar(object, ivar);
    }
    return nil;
}

