//
//  RuntimeInspector.h
//  CocoaRuntimeKit
//
//  Created by Alejandro Beltrán on 5/29/26.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface RuntimeInspector : NSObject

+ (NSArray<NSString *> *)methodNamesForClass:(Class)targetClass;
+ (NSArray<NSString *> *)propertyNamesForClass:(Class)targetClass;
+ (NSString *)classNameForClass:(Class)targetClass;
+ (nullable NSString *)superclassNameForClass:(Class)targetClass;

@end

NS_ASSUME_NONNULL_END
