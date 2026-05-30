//
//  RuntimeInspector.m
//  CocoaRuntimeKit
//
//  Created by Alejandro Beltrán on 5/29/26.
//

#import "RuntimeInspector.h"
#import <objc/runtime.h>

@implementation RuntimeInspector

+ (NSArray<NSString *> *)methodNamesForClass:(Class)targetClass {
    if (targetClass == Nil) {
        return @[];
    }

    unsigned int count = 0;
    Method *methods = class_copyMethodList(targetClass, &count);

    NSMutableArray<NSString *> *names = [NSMutableArray arrayWithCapacity:count];

    for (unsigned int index = 0; index < count; index++) {
        SEL selector = method_getName(methods[index]);
        NSString *name = NSStringFromSelector(selector);

        if (name.length > 0) {
            [names addObject:name];
        }
    }

    free(methods);

    return [names copy];
}

+ (NSArray<NSString *> *)propertyNamesForClass:(Class)targetClass {
    if (targetClass == Nil) {
        return @[];
    }

    unsigned int count = 0;
    objc_property_t *properties = class_copyPropertyList(targetClass, &count);

    NSMutableArray<NSString *> *names = [NSMutableArray arrayWithCapacity:count];

    for (unsigned int index = 0; index < count; index++) {
        const char *propertyName = property_getName(properties[index]);

        if (propertyName != NULL) {
            NSString *name = [NSString stringWithUTF8String:propertyName];
            [names addObject:name];
        }
    }

    free(properties);

    return [names copy];
}

+ (NSString *)classNameForClass:(Class)targetClass {
    if (targetClass == Nil) {
        return @"Unknown";
    }

    return NSStringFromClass(targetClass);
}

+ (nullable NSString *)superclassNameForClass:(Class)targetClass {
    if (targetClass == Nil) {
        return nil;
    }

    Class superclass = class_getSuperclass(targetClass);

    if (superclass == Nil) {
        return nil;
    }

    return NSStringFromClass(superclass);
}

@end
