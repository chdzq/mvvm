//
//  SGBaseViewModel.h
//  mvvm
//
//  Created by 张奇 on 2025/12/30.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface SGBaseViewModel : NSObject

- (instancetype)initWithRepository:(SGRepository *)repository;

@end

NS_ASSUME_NONNULL_END
