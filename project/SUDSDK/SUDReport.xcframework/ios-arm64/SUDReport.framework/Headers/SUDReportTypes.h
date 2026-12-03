#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSInteger, SUDReportPriority) {
    SUDReportPriorityNormal = 0,
    SUDReportPriorityImportant = 1,
};

/// Isolates configuration routes and persistence; unrelated to business payload fields.
typedef NS_ENUM(NSInteger, SUDReportSource) {
    SUDReportSourceAD = 0,
    SUDReportSourceOP = 1,
    SUDReportSourcePink = 2,
    SUDReportSourceWhiteLabel = 3,
    kSUDReportSourceSUDAD = 4,
};

NS_ASSUME_NONNULL_END
