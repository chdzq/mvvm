//
//  SGDisposable.m
//  SGModule
//
//  Created by 张奇 on 12/20/2025.
//

#import "SGDisposable.h"

@interface SGDisposable ()

@property (nonatomic, copy) void (^work)(void);

@end

@implementation SGDisposable

- (instancetype)initWithWork:(void (^)(void))work {
    if (self = [super init]) {
        self.work = work;
    }
    return self;
}

- (void)dispose {
    void (^work)(void);
    @synchronized (self) {
        work = self.work;
        self.work = nil;
    }
    if (nil != work) {
        work();
    }
}

@end
