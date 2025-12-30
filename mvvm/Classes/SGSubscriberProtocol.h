//
//  SGSubscriberProtocol.h
//  SGModule
//
//  Created by 张奇 on 12/20/2025.
//

#ifndef SGSubscriberProtocol_h
#define SGSubscriberProtocol_h
#import <Foundation/Foundation.h>

@protocol SGSubscriberProtocol <NSObject>

- (void)sendNext:(nullable id)value;

- (void)sendError:(nullable NSError *)error;

- (void)sendCompleted;

@end

#endif /* SGSubscriberProtocol_h */
