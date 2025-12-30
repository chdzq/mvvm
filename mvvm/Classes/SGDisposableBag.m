//
//  SGDisposableBag.m
//  SGModule
//
//  Created by 张奇 on 12/20/2025.
//

#import "SGDisposableBag.h"

@interface SGDisposableBag ()

@property (nonatomic, strong) NSMutableArray<id<SGDisposableProtocol>> *bag;

@end

@implementation SGDisposableBag

- (instancetype)init {
    if (self = [super init]) {
        self.bag = [NSMutableArray array];
    }
    return self;
}

- (void)add:(id<SGDisposableProtocol>)disposable {
    @synchronized (self.bag) {
        [self.bag addObject:disposable];
    }
}

- (void)dispose {
    NSArray<id<SGDisposableProtocol>> *bag;
    @synchronized (self.bag) {
        bag = [self.bag copy];
        [self.bag removeAllObjects];
    }
    [bag enumerateObjectsUsingBlock:^(id<SGDisposableProtocol> _Nonnull disposable, NSUInteger idx, BOOL * _Nonnull stop) {
        [disposable dispose];
    }];
}

- (void)dealloc {
    if (self.bag.count > 0) {
        [self dispose];
    }
}

@end
