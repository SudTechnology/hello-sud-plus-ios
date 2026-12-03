//
//  SUDOPCommon.h
//  SUDGI
//
//  Created by kaniel on 10/18/25.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
@protocol SUDRTGameHandle;
@protocol SUDOPGameHandleProvider;
@class SUDOPGameInfo;
@class SUDOPPrivacyConfig;
@class SUDOPCategoryListItem;
#pragma mark - Common Types

typedef NS_ENUM(NSInteger, SUDOPFIDType) {
    /// MD5
    SUDOPFIDTypeMD5 = 0,
    /// CRC32
    SUDOPFIDTypeCRC32 = 1,
    /// SHA1
    SUDOPFIDTypeSHA1 = 2,
    /// SHA256
    SUDOPFIDTypeSHA256 = 3,
};

/**
 * Completion block for general asynchronous operations.
 * @param error An error object if the operation failed, or nil if it succeeded.
 */
typedef void(^SUDOPCompletionBlock)(NSError *_Nullable error);

typedef void(^SUDOPDidGameHandleCreatedBlock)(id<SUDRTGameHandle>gameHandle, SUDOPGameInfo *gameInfo);
typedef void(^SUDOPDidGameViewCreatedBlock)(UIView *gameView);
/**
 * Completion block for game-related operations (download, load, start).
 * @param gameHandleProvider Provides the game handle upon success.
 * @param error An error object if the operation failed, or nil if it succeeded.
 */
typedef void(^SUDOPGameOperationCompletionBlock)(id<SUDOPGameHandleProvider> _Nullable gameHandleProvider, NSError *_Nullable error);

typedef void(^SUDOPProgressBlock)(NSInteger progress);

#pragma mark - Protocols

/**
 * Protocol providing access to the game handle.
 */
@protocol SUDOPGameHandleProvider <NSObject>

/**
 * Returns the game handle associated with the current operation.
 * @return An instance of SUDRTGameHandle.
 */
- (id<SUDRTGameHandle>)gameHandle;

@end

/**
 * SUDOPStateHandle
 * A protocol used by the host app to acknowledge the completion of an asynchronous request
 * initiated by the SDK.
 */
@protocol SUDOPStateHandle <NSObject>

/**
 * Notifies the SDK that the operation succeeded.
 * * @param dataJson A JSON-formatted string containing the requested data or business result.
 * If no payload is required, pass an empty JSON object "{}" instead of nil.
 */
- (void)success:(nullable NSString *)dataJson;

/**
 * Notifies the SDK that the operation failed.
 * * @param error error details.
 */
- (void)failure:(nonnull NSError *)error;

@end

#pragma mark - Models


/// Initialization parameters
@interface SUDOPSDKConfiguration : NSObject

/// App ID
@property(nonatomic, strong) NSString *appId;
/// App Key
@property(nonatomic, strong) NSString *appKey;

/**
* Privacy configuration (optional). The privacy status confirmed by the host app,
* which takes effect along with the ad SDK during initialization.
* Pass nil when the host has no confirmed privacy status.
*/
@property(nonatomic, strong, nullable) SUDOPPrivacyConfig *privacyConfig;

@end

/// Base options describing a game package.
///
/// This object contains metadata used to identify and verify a game package.
/// It is typically used together with path or URL based game loading APIs.
@interface SUDOPGamePackageOptions : NSObject

/// Version of the game package.
@property (nonatomic, copy) NSString *version;

/// File identifier used to verify the package integrity.
@property (nonatomic, copy) NSString *fid;

/// Hash algorithm used for the file identifier.
@property (nonatomic, assign) SUDOPFIDType fidType;

/// Game identifier provided by the application.
@property (nonatomic, copy) NSString *appGameID;

/// Content provider identifier.
@property (nonatomic, copy) NSString *appCPID;

/// Group identifier used to categorize games.
@property (nonatomic, copy) NSString *appGroupID;

@end


extern NSString * const kSUDOPGameDeviceOrientationAuto;
extern NSString * const kSUDOPGameDeviceOrientationPortrait;
extern NSString * const kSUDOPGameDeviceOrientationLanscape;

@interface SUDOPGameInfo : NSObject
@property(nonatomic, strong)NSString *deviceOrientation;
@end


/**
 Game information model containing metadata about a game.
 */
@interface SUDOPGameInformation : NSObject

/// Unique identifier of the game
@property (nonatomic, strong) NSString *gameID;

/// Game name (localized dictionary)
@property (nonatomic, strong) NSDictionary<NSString *, NSString *> *gameName;

/// URL of the game icon
@property (nonatomic, strong) NSString *gameIcon;

/// Localized game icon URLs keyed by language identifier
@property (nonatomic, strong) NSDictionary<NSString *, NSString *> *icon;

/// Game introduction (localized dictionary)
@property (nonatomic, strong) NSDictionary<NSString *, NSString *> *gameIntroduction;

/// Game detailed description (localized dictionary)
@property (nonatomic, strong) NSDictionary<NSString *, NSString *> *gameDescription;

/// Game category:
/// 1 - RPG
/// 2 - Strategy & Management
/// 3 - Casual & Puzzle
/// 4 - Action & Adventure
/// 5 - Shooter
/// 6 - Sports & Racing
/// 7 - Card & Board
/// 8 - Music & Dance
@property (nonatomic, assign) NSInteger category;

/// Customer service phone number
@property (nonatomic, strong) NSString *servicePhone;

/// Customer service email address
@property (nonatomic, strong) NSString *serviceEmail;

/// Subject type: 0 - Individual, 1 - Enterprise
@property (nonatomic, assign) NSInteger subjectType;

/// Subject name (full enterprise name or individual name)
@property (nonatomic, strong) NSString *subjectName;

/// Privacy policy URL
@property (nonatomic, strong) NSString *privacyPolicyUrl;

/// Localized privacy policy URLs keyed by language identifier
@property (nonatomic, strong) NSDictionary<NSString *, NSString *> *privacyPolicy;

/// MD5 checksum of the game package
@property (nonatomic, strong) NSString *packageMd5;

/// Game version string
@property (nonatomic, strong) NSString *version;

/// Last update timestamp (in milliseconds)
@property (nonatomic, assign) long long updateTime;

@end

/** Options for requesting a page of games. */
@interface SUDOPGameListOptions : NSObject
/// Page number, starting from 0. Defaults to 0.
@property (nonatomic, assign) NSInteger pageNo;
/// Number of records per page. Defaults to 10.
@property (nonatomic, assign) NSInteger pageSize;
/// Language identifier, for example, `zh-CN`. Nil or empty uses the server default.
@property (nonatomic, copy, nullable) NSString *language;
@end

/** Options for requesting a page of games by category. */
@interface SUDOPGameListByCategoryOptions : SUDOPGameListOptions
/// Primary category code.
@property (nonatomic, copy, nullable) NSString *primaryCategoryId;
/// Secondary category code. Requires primaryCategoryId when set.
@property (nonatomic, copy, nullable) NSString *secondaryCategoryId;
@end

/** A game returned by the game list API. */
@interface SUDOPGameListItem : NSObject
/// Unique identifier of the game.
@property (nonatomic, copy) NSString *gameId;
/// Localized game names keyed by language identifier.
@property (nonatomic, copy) NSDictionary<NSString *, NSString *> *gameName;
/// URL of the game icon.
@property (nonatomic, copy) NSString *gameIcon;
/// Localized game icon URLs keyed by language identifier.
@property (nonatomic, copy, nullable) NSDictionary<NSString *, NSString *> *icon;
/// Game version.
@property (nonatomic, copy) NSString *version;
/// Localized game introduction keyed by language identifier.
@property(nonatomic, copy, nullable) NSDictionary<NSString *, NSString *> *gameIntroduction;
/// Game category metadata, including localized names.
@property(nonatomic, strong, nullable) SUDOPCategoryListItem *categoryInfo;
@end

/** A page returned by the game list API. */
@interface SUDOPGameListResult : NSObject
@property (nonatomic, assign) NSInteger pageNo;
@property (nonatomic, assign) NSInteger pageSize;
@property (nonatomic, assign) NSInteger total;
@property (nonatomic, copy) NSArray<SUDOPGameListItem *> *records;
@end

/** Options for requesting the available game rankings. */
@interface SUDOPRankingsListOptions : NSObject
/// Nil or empty uses the server default language.
@property(nonatomic, copy, nullable) NSString *language;
@end

/** A ranking returned by the rankings API. */
@interface SUDOPRankingsListItem : NSObject
/// Ranking identifier, preserved as a string.
@property(nonatomic, copy) NSString *rankId;
/// Localized ranking names.
@property(nonatomic, copy) NSDictionary<NSString *, NSString *> *name;
/// Localized ranking titles.
@property(nonatomic, copy) NSDictionary<NSString *, NSString *> *title;
/// Localized ranking descriptions.
@property(nonatomic, copy) NSDictionary<NSString *, NSString *> *rankingDescription;
@end

@interface SUDOPRankingsListResult : NSObject
@property(nonatomic, copy) NSArray<SUDOPRankingsListItem *> *records;
@end

/** Options for requesting a page of games in a ranking. */
@interface SUDOPGameListByRankIdOptions : NSObject
/// Ranking identifier, preserved as a string.
@property(nonatomic, copy, nullable) NSString *rankId;
/// Page number, starting from 0. Defaults to 0.
@property(nonatomic, assign) NSInteger pageNo;
/// Number of records per page. Defaults to 10.
@property(nonatomic, assign) NSInteger pageSize;
/// Nil or empty uses the server default language.
@property(nonatomic, copy, nullable) NSString *language;
@end

@interface SUDOPGameListByRankIdResult : NSObject
@property(nonatomic, assign) NSInteger pageNo;
@property(nonatomic, assign) NSInteger pageSize;
@property(nonatomic, assign) NSInteger total;
@property(nonatomic, copy) NSArray<SUDOPGameListItem *> *records;
@end

/** Options for searching games by keyword. */
@interface SUDOPGameSearchOptions : NSObject
/// Non-empty search keyword.
@property(nonatomic, copy, nullable) NSString *keyword;
/// Language identifier, for example, `zh-CN`. Nil or empty uses the server
/// default.
@property(nonatomic, copy, nullable) NSString *language;
/// Cursor returned by the previous request. Nil starts from the first page.
@property(nonatomic, copy, nullable) NSString *cursor;
/// Number of records per page. Defaults to 10.
@property(nonatomic, assign) NSInteger pageSize;
@end

/** A game returned by the search API. */
@interface SUDOPGameSearchItem : NSObject
@property(nonatomic, copy) NSString *gameId;
@property(nonatomic, copy) NSDictionary<NSString *, NSString *> *gameName;
@property(nonatomic, copy) NSDictionary<NSString *, NSString *> *icon;
@end

/** Pagination information returned by the search API. */
@interface SUDOPGameSearchPagination : NSObject
@property(nonatomic, assign) NSInteger total;
@property(nonatomic, assign) BOOL hasMore;
@property(nonatomic, copy, nullable) NSString *nextCursor;
@end

/** A cursor-based page returned by the search API. */
@interface SUDOPGameSearchResult : NSObject
@property(nonatomic, copy) NSArray<SUDOPGameSearchItem *> *list;
@property(nonatomic, strong) SUDOPGameSearchPagination *pagination;
@end

/** Options for requesting a page of game selections. */
@interface SUDOPSelectionListOptions : NSObject
/// Page number, starting from 0. Defaults to 0.
@property (nonatomic, assign) NSInteger pageNo;
/// Number of records per page. Defaults to 10.
@property (nonatomic, assign) NSInteger pageSize;
/// Nil or empty uses the server default.
@property (nonatomic, copy, nullable) NSString *language;
@end

@interface SUDOPSelectionListItem : NSObject
/// Server field "id", preserved as a string without precision loss.
@property (nonatomic, copy) NSString *selectionId;
/// Localized names keyed by language identifier, including "default".
@property (nonatomic, copy) NSDictionary<NSString *, NSString *> *name;
@end

@interface SUDOPSelectionListResult : NSObject
@property (nonatomic, assign) NSInteger pageNo;
@property (nonatomic, assign) NSInteger pageSize;
@property (nonatomic, assign) NSInteger total;
@property (nonatomic, copy) NSArray<SUDOPSelectionListItem *> *records;
@end

/** Options for requesting a page of game categories. */
@interface SUDOPCategoryListOptions : NSObject
/// Page number, starting from 0. Defaults to 0.
@property (nonatomic, assign) NSInteger pageNo;
/// Number of records per page. Defaults to 10.
@property (nonatomic, assign) NSInteger pageSize;
/// Nil or empty uses the server default.
@property (nonatomic, copy, nullable) NSString *language;
@end

@interface SUDOPCategoryListItem : NSObject
/// Category code.
@property (nonatomic, copy) NSString *code;
/// Localized category names keyed by language identifier, including "default".
@property (nonatomic, copy) NSDictionary<NSString *, NSString *> *name;
/// Parent category code.
@property (nonatomic, copy) NSString *parentCode;
/// 1 - primary category, 2 - secondary category.
@property (nonatomic, assign) NSInteger level;
@end

@interface SUDOPCategoryListResult : NSObject
@property (nonatomic, assign) NSInteger pageNo;
@property (nonatomic, assign) NSInteger pageSize;
@property (nonatomic, assign) NSInteger total;
@property (nonatomic, copy) NSArray<SUDOPCategoryListItem *> *records;
@end

NS_ASSUME_NONNULL_END
