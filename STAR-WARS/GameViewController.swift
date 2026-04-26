//
//  GameViewController.swift
//  STAR-WARS
//
//  Created by serhan on 23.12.23.
//

import UIKit
import SpriteKit
import GameplayKit

class GameViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        
        if let view = self.view as! SKView? {
            // Load the SKScene from 'GameScene.sks'
            // fileNamed - e hansi Scene adini yazsan is birbasa orda acilacaq
            
            if let scene = SKScene(fileNamed: "GameScene") {
                // Set the scale mode to scale to fit the window
                scene.scaleMode = .aspectFill
                
                // Present the scene
                view.presentScene(scene)
            }
            
            view.ignoresSiblingOrder = true
           // view.showsPhysics = true
            view.showsFPS = true
            view.showsNodeCount = true
            
            reset()
        }
    }

    override var shouldAutorotate: Bool {
        return true
    }

    override var supportedInterfaceOrientations: UIInterfaceOrientationMask {
        if UIDevice.current.userInterfaceIdiom == .phone {
            return .allButUpsideDown
        } else {
            return .all
        }
    }

    override var prefersStatusBarHidden: Bool {
        return true
    }
    
    
    func reset(){
        
        UserDefaults.standard.set("serxan1", forKey: "acarSoz")
        UserDefaults.standard.set("serxan2", forKey: "NeptuneAcarSoz")
        UserDefaults.standard.set("serxan3", forKey: "UranusAcarSoz")
        UserDefaults.standard.set("serxan4", forKey: "MercuryAcarSoz")
        UserDefaults.standard.set("serxan5", forKey: "VenusAcarSoz")
        UserDefaults.standard.set("serxan6", forKey: "JupiterAcarSoz")
        UserDefaults.standard.set("serxan7", forKey: "SunAcarSoz")

        UserDefaults.standard.set(0, forKey: "HigeScore")
        
        
    }
    
    
    
}
