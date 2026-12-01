#import "TSRootViewController.h"
#import "TSAppTableViewController.h"
#import "TSSettingsListController.h"
#import <TSPresentationDelegate.h>

@implementation TSRootViewController

- (void)loadView {
	[super loadView];

	UIColor *gold = [UIColor colorWithRed:1.0 green:170.0/255.0 blue:0.0 alpha:1.0];
	UIColor *darkBg = [UIColor colorWithRed:13.0/255.0 green:13.0/255.0 blue:13.0/255.0 alpha:1.0];
	if (@available(iOS 13.0, *)) {
		self.overrideUserInterfaceStyle = UIUserInterfaceStyleDark;
	}
	self.view.backgroundColor = darkBg;
	self.tabBar.tintColor = gold;
	self.tabBar.barTintColor = darkBg;

	TSAppTableViewController* appTableVC = [[TSAppTableViewController alloc] init];
	appTableVC.title = @"ME ManageApp";

	TSSettingsListController* settingsListVC = [[TSSettingsListController alloc] init];
	settingsListVC.title = @"Settings";

	UINavigationController* appNavigationController = [[UINavigationController alloc] initWithRootViewController:appTableVC];
	UINavigationController* settingsNavigationController = [[UINavigationController alloc] initWithRootViewController:settingsListVC];
	appNavigationController.navigationBar.tintColor = gold;
	settingsNavigationController.navigationBar.tintColor = gold;
	
	appNavigationController.tabBarItem.title = @"Apps";
	appNavigationController.tabBarItem.image = [UIImage systemImageNamed:@"square.stack.3d.up.fill"];
	settingsNavigationController.tabBarItem.image = [UIImage systemImageNamed:@"gear"];

	self.title = @"ME ManageApp";
	self.viewControllers = @[appNavigationController, settingsNavigationController];
}

- (void)viewDidLoad
{
	[super viewDidLoad];

	TSPresentationDelegate.presentationViewController = self;
}

@end
