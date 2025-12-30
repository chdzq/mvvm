//
//  SGBlockSubscriber.h
//  SGModule
//
//  Created by 张奇 on 12/20/2025.
//

#import <Foundation/Foundation.h>
#import "SGSubscriberProtocol.h"
NS_ASSUME_NONNULL_BEGIN

@interface SGBlockSubscriber : NSObject <SGSubscriberProtocol>

- (instancetype)initWithObserver:(void (^)(id value))observer error:(void(^)(NSError *error))error completion:(void(^)(void))completion;

@end

NS_ASSUME_NONNULL_END
