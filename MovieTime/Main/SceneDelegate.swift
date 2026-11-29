//
//  SceneDelegate.swift
//  MovieTime
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = scene as? UIWindowScene,
              let appDelegate = UIApplication.shared.delegate as? AppDelegateProtocol else {
            // No app delegate when running unit tests (see main.swift).
            return
        }

        let window = UIWindow(windowScene: windowScene)
        window.rootViewController = MovieListRouter.createMovieListModule(appDelegate: appDelegate)
        window.makeKeyAndVisible()
        self.window = window
    }
}
