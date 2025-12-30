//
//  SGSubject.m
//  SGModule
//
//  Created by 张奇 on 12/20/2025.
//

#import "SGSubject.h"
#import "SGDisposable.h"
#import "SGDisposableBag.h"
#import "SGBlockSubscriber.h"

@interface SGSubject ()

@property (nonatomic, strong) NSMutableArray<id<SGSubscriberProtocol>> *subscribers;

@property (nonatomic, strong) id value;

@property (nonatomic, strong) SGDisposableBag *disposable;


@end


@implementation SGSubject

- (instancetype)init {
    if (self = [super init]) {
        self.disposable = [[SGDisposableBag alloc] init];
        self.subscribers = [NSMutableArray array];
    }
    return self;
}

- (void)sendNext:(id)value {
    if ([value isKindOfClass:[NSError class]]) {
        [self sendError:(NSError *)value];
    } else {
        _value = value;
        [self enumerateSubscribersUsingBlock:^(id<SGSubscriberProtocol> subscriber) {
            [subscriber sendNext:value];
        }];
    }
}

- (id<SGDisposableProtocol>)subscribeWithBlock:(SGSubscriberBlock)subscription {
    NSCParameterAssert(subscription != nil);
    SGBlockSubscriber *subscriber = [[SGBlockSubscriber alloc] initWithObserver:subscription error:nil completion:nil];
    return [self subscribe:subscriber];
}

- (id<SGDisposableProtocol>)subscribe:(id<SGSubscriberProtocol>)subscriber {
    NSCParameterAssert(subscriber != nil);

    NSMutableArray *subscribers = self.subscribers;
    @synchronized (subscribers) {
        [subscribers addObject:subscriber];
    }
    
    SGDisposable *disposable = [[SGDisposable alloc] initWithWork:^{
        @synchronized (subscribers) {
            NSUInteger index = [subscribers indexOfObjectWithOptions:NSEnumerationReverse passingTest:^ BOOL (id<SGSubscriberProtocol> obj, NSUInteger index, BOOL *stop) {
                return obj == subscriber;
            }];

            if (index != NSNotFound) {
                [subscribers removeObjectAtIndex:index];
            }
        }
    }];
    [self.disposable add:disposable];
    return disposable;
}

- (void)enumerateSubscribersUsingBlock:(void (^)(id<SGSubscriberProtocol> subscriber))block {
    NSArray *subscribers;
    @synchronized (self.subscribers) {
        subscribers = [self.subscribers copy];
    }

    for (id<SGSubscriberProtocol> subscriber in subscribers) {
        block(subscriber);
    }
}


- (void)sendError:(NSError *)error {
    _value = error;
    [self enumerateSubscribersUsingBlock:^(id<SGSubscriberProtocol> subscriber) {
        [subscriber sendError:error];
    }];
}

- (void)sendCompleted {
    [self enumerateSubscribersUsingBlock:^(id<SGSubscriberProtocol> subscriber) {
        [subscriber sendCompleted];
    }];
}


@end
