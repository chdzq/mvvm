//
//  SGBlockSubscriber.m
//  SGModule
//
//  Created by 张奇 on 12/20/2025.
//

#import "SGBlockSubscriber.h"

@interface SGBlockSubscriber ()

@property (nonatomic, copy) void (^observer)(id value);
@property (nonatomic, copy) void (^error)(NSError *_Nonnull error);
@property (nonatomic, copy) void (^completion)(void);

@end

@implementation SGBlockSubscriber

- (instancetype)initWithObserver:(void (^)(id value))observer error:(nonnull void (^)(NSError * _Nonnull error))error completion:(nonnull void (^)(void))completion {
    if (self = [super init]) {
        self.observer = observer;
        self.error = error;
        self.completion = completion;
    }
    return self;
}

- (void)sendNext:(id)value {
    if (self.observer) {
        self.observer(value);
    }
}

- (void)sendCompleted {
    if (self.completion) {
        self.completion();
    }
}

- (void)sendError:(NSError *)error {
    if (self.error) {
        self.error(error);
    }
}

@end
