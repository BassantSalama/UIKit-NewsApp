

import UIKit
struct TabBarFactory {

    static func createTabBarController() -> UITabBarController {

        let tabBarController = UITabBarController()

        // Shared Favorites ViewModel
        let favoritesViewModel = FavoritesViewModel()

        // ----- News Tab -----
        let newsStoryboard = UIStoryboard(name: "NewsList", bundle: nil)
        let newsVC = newsStoryboard.instantiateViewController(
            withIdentifier: "NewsListViewController"
        ) as! NewsListViewController

        // inject shared VM
        newsVC.favoritesViewModel = favoritesViewModel

        let newsNav = UINavigationController(rootViewController: newsVC)
        newsNav.tabBarItem = UITabBarItem(
            title: "News",
            image: UIImage(systemName: "newspaper"),
            selectedImage: UIImage(systemName: "newspaper.fill")
        )

        // ----- Favorites Tab -----
        let favoritesStoryboard = UIStoryboard(name: "Favorites", bundle: nil)
        let favoritesVC = favoritesStoryboard.instantiateViewController(
            withIdentifier: "FavoritesViewController"
        ) as! FavoritesViewController

        // inject same VM
        favoritesVC.viewModel = favoritesViewModel

        let favoritesNav = UINavigationController(rootViewController: favoritesVC)
        favoritesNav.tabBarItem = UITabBarItem(
            title: "Favorites",
            image: UIImage(systemName: "star"),
            selectedImage: UIImage(systemName: "star.fill")
        )

        tabBarController.tabBar.tintColor = UIColor(named: "PrimaryColor")
        tabBarController.tabBar.unselectedItemTintColor = .gray

        tabBarController.viewControllers = [newsNav, favoritesNav]
        return tabBarController
    }
}
