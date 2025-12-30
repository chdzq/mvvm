//
//  SGSubject.h
//  MLModule
//
//  Created by 张奇 on 12/20/2025.
//

#import <Foundation/Foundation.h>
#import "SGDisposableProtocol.h"
#import "SGSubscriberProtocol.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^SGSubscriberBlock)(_Nullable id value);

@interface SGSubject : NSObject

- (void)sendNext:(id)value;

- (id<SGDisposableProtocol>)subscribeWithNext:(void(^)(_Nullable id value))next;

- (id<SGDisposableProtocol>)subscribeWithNext:(void(^)(_Nullable id value))next error:(void(^)(NSError *error)) completion:(void(^)(void))completion;


- (id<SGDisposableProtocol>)subscribe:(id<SGSubscriberProtocol>)subscriber;

@end

NS_ASSUME_NONNULL_END
