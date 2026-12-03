//
//  SUDLanguageHelper.h
//  SUDGI
//
//  Created by kaniel on 5/28/26.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface SUDLanguageHelper : NSObject

/// Returns a localized value from the dictionary using the system's preferred language.
+ (NSString *)localizedStringFromDictionary:(NSDictionary<NSString *, NSString *> *)languageMap;

/// Matches the full tag, language-script, language-region, base language, same-language candidates, then default.
/// Matching ignores case. Candidates are ranked by script match, then region match; ties use ascending key order.
/// Returns an empty string if no match is found. Uses the system's preferred language when language is nil or empty.
+ (NSString *)localizedStringFromDictionary:(NSDictionary<NSString *, NSString *> *)languageMap
                                   language:(nullable NSString *)language;

@end

NS_ASSUME_NONNULL_END
