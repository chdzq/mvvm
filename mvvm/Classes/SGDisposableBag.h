//
//  SGDisposableBag.h
//  SGModule
//
//  Created by 张奇 on 12/20/2025.
//

#import <Foundation/Foundation.h>
#import "SGDisposableProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface SGDisposableBag : NSObject <SGDisposableProtocol>

- (void)add:(id<SGDisposableProtocol>)disposable;

@end

NS_ASSUME_NONNULL_END
