
#import <UIKit/UIKit.h>
#import <objc/runtime.h>

@interface TQTMenuView : UIView
@end

@implementation TQTMenuView

- (instancetype)init {
    self = [super initWithFrame:CGRectMake(35, 120, 310, 430)];

    if (self) {
        self.backgroundColor = [UIColor colorWithRed:0.035
                                               green:0.025
                                                blue:0.09
                                               alpha:0.97];
        self.layer.cornerRadius = 18;
        self.layer.borderWidth = 1.8;
        self.layer.borderColor =
        [UIColor colorWithRed:0.62 green:0.15 blue:1 alpha:1].CGColor;

        UILabel *title = [[UILabel alloc] initWithFrame:
                          CGRectMake(15, 12, 280, 42)];
        title.text = @"TQT MOD";
        title.textColor = [UIColor colorWithRed:0.75
                                          green:0.35
                                           blue:1 alpha:1];
        title.font = [UIFont boldSystemFontOfSize:29];
        title.textAlignment = NSTextAlignmentCenter;
        [self addSubview:title];

        UILabel *subtitle = [[UILabel alloc] initWithFrame:
                             CGRectMake(10, 52, 290, 20)];
        subtitle.text = @"iOS EDITION • VERSION 1.0";
        subtitle.textColor = UIColor.whiteColor;
        subtitle.font = [UIFont systemFontOfSize:10];
        subtitle.textAlignment = NSTextAlignmentCenter;
        [self addSubview:subtitle];

        NSArray *items = @[
            @"ESP Demo",
            @"Radar Demo",
            @"Aim Assist Demo",
            @"FOV Control",
            @"FPS Monitor",
            @"Device Information"
        ];

        for (NSInteger i = 0; i < items.count; i++) {
            CGFloat y = 95 + i * 48;

            UILabel *label = [[UILabel alloc]
                initWithFrame:CGRectMake(18, y, 190, 35)];

            label.text = items[i];
            label.textColor = UIColor.whiteColor;
            label.font = [UIFont boldSystemFontOfSize:14];
            [self addSubview:label];

            UISwitch *toggle = [[UISwitch alloc]
                initWithFrame:CGRectMake(225, y, 50, 30)];

            toggle.onTintColor =
                [UIColor colorWithRed:0.55 green:0.12 blue:1 alpha:1];

            toggle.transform = CGAffineTransformMakeScale(0.8, 0.8);
            [self addSubview:toggle];
        }

        UIButton *close = [UIButton buttonWithType:UIButtonTypeSystem];
        close.frame = CGRectMake(15, 385, 280, 35);
        [close setTitle:@"CLOSE MENU" forState:UIControlStateNormal];
        [close setTitleColor:UIColor.whiteColor
                    forState:UIControlStateNormal];
        close.backgroundColor =
            [UIColor colorWithRed:0.48 green:0.08 blue:0.9 alpha:1];
        close.layer.cornerRadius = 10;
        [close addTarget:self
                  action:@selector(hideMenu)
        forControlEvents:UIControlEventTouchUpInside];

        [self addSubview:close];
    }

    return self;
}

- (void)hideMenu {
    self.hidden = YES;
}

@end

static char kTQTMenuKey;

extern "C" __attribute__((visibility("default")))
void TQTShowMenu(UIViewController *controller) {
    if (!controller) return;

    dispatch_async(dispatch_get_main_queue(), ^{
        UIView *existing = objc_getAssociatedObject(
            controller, &kTQTMenuKey
        );

        if (existing) {
            existing.hidden = !existing.hidden;
            return;
        }

        TQTMenuView *menu = [[TQTMenuView alloc] init];

        UIPanGestureRecognizer *pan =
            [[UIPanGestureRecognizer alloc]
             initWithTarget:controller
             action:@selector(viewDidLayoutSubviews)];

        // Menu được giữ trong view của ứng dụng thử nghiệm.
        [controller.view addSubview:menu];

        objc_setAssociatedObject(
            controller,
            &kTQTMenuKey,
            menu,
            OBJC_ASSOCIATION_RETAIN_NONATOMIC
        );
    });
}
