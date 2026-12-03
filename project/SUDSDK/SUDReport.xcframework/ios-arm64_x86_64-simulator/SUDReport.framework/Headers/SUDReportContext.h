#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface SUDReportContext : NSObject <NSCopying>

- (instancetype)init NS_UNAVAILABLE;
+ (instancetype)new NS_UNAVAILABLE;

@property (nonatomic, copy, readonly, nullable) NSString *appId;
@property (nonatomic, copy, readonly, nullable) NSString *gameId;
@property (nonatomic, copy, readonly, nullable) NSString *gameVersion;
@property (nonatomic, copy, readonly, nullable) NSString *sessionId;
@property (nonatomic, copy, readonly, nullable) NSString *runId;
@property (nonatomic, copy, readonly, nullable) NSString *opSdkVersion;
@property (nonatomic, copy, readonly, nullable) NSString *userId;
@property (nonatomic, copy, readonly, nullable) NSString *bundleKey;
@property (nonatomic, copy, readonly, nullable) NSString *testEnv;
@property (nonatomic, copy, readonly, nullable) NSString *envType;

- (instancetype)initWithAppId:(nullable NSString *)appId
                       gameId:(nullable NSString *)gameId
                  gameVersion:(nullable NSString *)gameVersion
                    sessionId:(nullable NSString *)sessionId
                        runId:(nullable NSString *)runId
                 opSdkVersion:(nullable NSString *)opSdkVersion;

- (instancetype)initWithAppId:(nullable NSString *)appId
                       gameId:(nullable NSString *)gameId
                  gameVersion:(nullable NSString *)gameVersion
                    sessionId:(nullable NSString *)sessionId
                        runId:(nullable NSString *)runId
                 opSdkVersion:(nullable NSString *)opSdkVersion
                       userId:(nullable NSString *)userId
                    bundleKey:(nullable NSString *)bundleKey
                      testEnv:(nullable NSString *)testEnv
                      envType:(nullable NSString *)envType;

@property(nonatomic, copy, readonly, nullable) NSString *lastJoinId;

- (instancetype)initWithAppId:(nullable NSString *)appId
                       gameId:(nullable NSString *)gameId
                  gameVersion:(nullable NSString *)gameVersion
                    sessionId:(nullable NSString *)sessionId
                        runId:(nullable NSString *)runId
                 opSdkVersion:(nullable NSString *)opSdkVersion
                       userId:(nullable NSString *)userId
                    bundleKey:(nullable NSString *)bundleKey
                      testEnv:(nullable NSString *)testEnv
                      envType:(nullable NSString *)envType
                   lastJoinId:(nullable NSString *)lastJoinId;

@end

NS_ASSUME_NONNULL_END
