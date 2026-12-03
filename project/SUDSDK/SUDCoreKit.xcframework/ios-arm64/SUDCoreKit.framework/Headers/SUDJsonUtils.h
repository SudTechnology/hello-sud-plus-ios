//
// Created by guanghui on 2021/10/28.
//

#import <Foundation/Foundation.h>

@interface SUDJsonUtils : NSObject

+ (NSString *)dict2JSON:(NSDictionary *)dict;

+ (NSString *)array2JSON:(NSArray *)array;

+ (NSDictionary *)json2Dict:(NSString *)json;

/// NSDictionary 转 NSData
+ (NSData *)dict2Data:(NSDictionary *)dict;

/// NSData 转 NSDictionary
+ (NSDictionary *)data2Dict:(NSData *)data;

@end
