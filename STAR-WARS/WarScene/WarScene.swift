//
//  WarScene.swift
//  STAR-WARS
//
//  Created by serhan on 23.12.23.
//

import SpriteKit
import GameplayKit

class WarScene: SKScene {

    var Mars = SKSpriteNode()
    var Saturn = SKSpriteNode()
    var Neptune = SKSpriteNode()
    var Uranus = SKSpriteNode()
    var Mercury = SKSpriteNode()
    var Jupiter = SKSpriteNode()
    var Venus = SKSpriteNode()
    var Sun = SKSpriteNode()
    
    

    var labelMars = SKLabelNode()
    var labelSaturn = SKLabelNode()
    var labelNeptune = SKLabelNode()
    var labelUranus = SKLabelNode()
    var labelMercury = SKLabelNode()
    var labelJupiter = SKLabelNode()
    var labelVenus = SKLabelNode()
    var labelSun = SKLabelNode()
    
    
    
    var scoreLabel = SKLabelNode()
    
    
    
    
    
    var SaturnLock = SKSpriteNode(imageNamed: "lock.png")
    var NeptuneLock = SKSpriteNode(imageNamed: "lock.png")
    var UranusLock = SKSpriteNode(imageNamed: "lock.png")
    var MercuryLock = SKSpriteNode(imageNamed: "lock.png")
    var JupiterLock = SKSpriteNode(imageNamed: "lock.png")
    var VenusLock = SKSpriteNode(imageNamed: "lock.png")
    var SunLock = SKSpriteNode(imageNamed: "lock.png")
    
    
    var Score = 0 {
        
        didSet{
            
            scoreLabel.text = "Score: \(Score)"
           
        }
        
    }
    
    var acarSoz = ""
    var NeptuneAcarSoz = ""
    var UranusAcarSoz = ""
    var MercuryAcarSoz = ""
    var JupiterAcarSoz = ""
    var VenusAcarSoz = ""
    var SunAcarSoz = ""
    
    
    var back = SKLabelNode()
    
    override func didMove(to view: SKView) {
        
        back = SKLabelNode(text: "⏎")
        back.fontName = "bold"
        back.position = CGPoint(x: -(self.frame.size.width / 2) + back.frame.size.width, y: self.frame.size.height / 2 - (back.frame.size.height * 1.3))
        addChild(back)
        
        Score = UserDefaults.standard.object(forKey: "HigeScore") as! Int

        
         acarSoz = UserDefaults.standard.object(forKey: "acarSoz") as! String
        
        
        if acarSoz == "QapiAcildi" {
            
            SaturnLock.isHidden = true
           
        } 
       
        
         NeptuneAcarSoz = UserDefaults.standard.object(forKey: "NeptuneAcarSoz") as! String

        if NeptuneAcarSoz == "NeptuneQapiAcildi" {

            NeptuneLock.isHidden = true

        }
        
        UranusAcarSoz = UserDefaults.standard.object(forKey: "UranusAcarSoz") as! String

       if UranusAcarSoz == "UranusQapiAcildi" {

           UranusLock.isHidden = true

       }
        
        
        MercuryAcarSoz = UserDefaults.standard.object(forKey: "MercuryAcarSoz") as! String

       if MercuryAcarSoz == "MercuryQapiAcildi" {

           MercuryLock.isHidden = true

       }
        
        
        
        JupiterAcarSoz = UserDefaults.standard.object(forKey: "JupiterAcarSoz") as! String

       if JupiterAcarSoz == "JupiterQapiAcildi" {

           JupiterLock.isHidden = true

       }
        
        
        
        VenusAcarSoz = UserDefaults.standard.object(forKey: "VenusAcarSoz") as! String

       if VenusAcarSoz == "VenusQapiAcildi" {

           VenusLock.isHidden = true

       }
       
        
        
        SunAcarSoz = UserDefaults.standard.object(forKey: "SunAcarSoz") as! String

       if SunAcarSoz == "SunQapiAcildi" {

           SunLock.isHidden = true

       }
        
        //*********************************************************
        
         scoreLabel.fontName = "bold"
         scoreLabel.position = CGPoint(x: 0, y: (self.size.height / 2) - 30 )
         addChild(scoreLabel)
        
        
        
        //*********************************************************
        // Screen
        self.size = CGSize(width: view.frame.size.width, height: view.frame.size.height)
        backgroundColor = .black
        self.anchorPoint = CGPoint(x: 0.5, y: 0.5)
        let screenSize = view.frame.size
        // ****************************************************

        
        // Mars
        Mars = SKSpriteNode(imageNamed: "Mars.png")
        Mars.position = CGPoint(x: -(screenSize.width / 4), y: screenSize.height / 3)
        Mars.size = CGSize(width: screenSize.width * 0.25, height: screenSize.height * 0.15)
        addChild(Mars)
        
        // labelMars
        labelMars.text = "Mars"
        labelMars.fontName = "bold"
        labelMars.position = CGPoint(x: Mars.position.x, y: (Mars.position.y) - 70 )
        addChild(labelMars)
        
        // ****************************************************

        // Saturn
        Saturn = SKSpriteNode(imageNamed: "Saturn.png")
        Saturn.position = CGPoint(x: screenSize.width / 4, y: screenSize.height / 3)
        Saturn.size = CGSize(width: screenSize.width * 0.30, height: screenSize.height * 0.16)
        addChild(Saturn)
        
        // labelSaturn
        labelSaturn.text = "Saturn"
        labelSaturn.fontName = "bold"
        labelSaturn.position = CGPoint(x: Saturn.position.x, y: (Saturn.position.y) - 70 )
        addChild(labelSaturn)
        
        // SaturnLock
        SaturnLock.size = CGSize(width: screenSize.width * 0.15, height: screenSize.height * 0.09)
        SaturnLock.position = CGPoint(x: Saturn.position.x + 20, y: Saturn.position.y - 15)
        SaturnLock.zPosition = 2
        addChild(SaturnLock)
        
      
        // ****************************************************

        
        
        // Neptune
        Neptune = SKSpriteNode(imageNamed: "Neptune.png")
        Neptune.position = CGPoint(x: -(screenSize.width / 4), y: screenSize.height / 9)
        Neptune.size = CGSize(width: screenSize.width * 0.27, height: screenSize.height * 0.16)
        addChild(Neptune)
        
        // labelNeptune
        labelNeptune.text = "Neptune"
        labelNeptune.fontName = "bold"
        labelNeptune.position = CGPoint(x: Neptune.position.x, y: (Neptune.position.y) - 70 )
        addChild(labelNeptune)
        
        // NeptuneLock
        NeptuneLock.size = CGSize(width: screenSize.width * 0.15, height: screenSize.height * 0.09)
        NeptuneLock.position = CGPoint(x: Neptune.position.x + 20, y: Neptune.position.y - 15)
        NeptuneLock.zPosition = 2
        addChild(NeptuneLock)
        
        // ****************************************************

        // Uranus
        Uranus = SKSpriteNode(imageNamed: "Uranus.png")
        Uranus.position = CGPoint(x: screenSize.width / 4, y: screenSize.height / 9)
        Uranus.size = CGSize(width: screenSize.width * 0.30, height: screenSize.height * 0.16)
        addChild(Uranus)
        
        // labelUranus
        labelUranus.text = "Uranus"
        labelUranus.fontName = "bold"
        labelUranus.position = CGPoint(x: Uranus.position.x, y: (Uranus.position.y) - 70 )
        addChild(labelUranus)
        
        // UranusLock
        UranusLock.size = CGSize(width: screenSize.width * 0.15, height: screenSize.height * 0.09)
        UranusLock.position = CGPoint(x: Uranus.position.x + 20, y: Uranus.position.y - 15)
        UranusLock.zPosition = 2
        addChild(UranusLock)
        
        // ****************************************************

        // Mercury
        Mercury = SKSpriteNode(imageNamed: "Mercury.png")
        Mercury.position = CGPoint(x: -(screenSize.width / 4), y: -(screenSize.height / 9))
        Mercury.size = CGSize(width: screenSize.width * 0.23, height: screenSize.height * 0.13)
        addChild(Mercury)
        
        // labelMercury
        labelMercury.text = "Mercury"
        labelMercury.fontName = "bold"
        labelMercury.position = CGPoint(x: Mercury.position.x, y: (Mercury.position.y) - 70 )
        addChild(labelMercury)
        
        // MercuryLock
        MercuryLock.size = CGSize(width: screenSize.width * 0.15, height: screenSize.height * 0.09)
        MercuryLock.position = CGPoint(x: Mercury.position.x + 20, y: Mercury.position.y - 15)
        MercuryLock.zPosition = 2
        addChild(MercuryLock)
        // ****************************************************

        
        // Jupiter
        Jupiter = SKSpriteNode(imageNamed: "Jupiter.png")
        Jupiter.position = CGPoint(x: screenSize.width / 4, y: -(screenSize.height / 9))
        Jupiter.size = CGSize(width: screenSize.width * 0.33, height: screenSize.height * 0.19)
        addChild(Jupiter)
        
        // labelJupiter
        labelJupiter.text = "Jupiter"
        labelJupiter.fontName = "bold"
        labelJupiter.position = CGPoint(x: Jupiter.position.x, y: (Jupiter.position.y) - 70 )
        addChild(labelJupiter)
        
        // JupiterLock
        JupiterLock.size = CGSize(width: screenSize.width * 0.15, height: screenSize.height * 0.09)
        JupiterLock.position = CGPoint(x: Jupiter.position.x + 20, y: Jupiter.position.y - 15)
        JupiterLock.zPosition = 2
        addChild(JupiterLock)
        
        // ****************************************************

        // Venus
        Venus = SKSpriteNode(imageNamed: "Venus.png")
        Venus.position = CGPoint(x: -(screenSize.width / 4), y: -(screenSize.height / 3))
        Venus.size = CGSize(width: screenSize.width * 0.25, height: screenSize.height * 0.15)
        addChild(Venus)
        
      
        // labelVenus
        labelVenus.text = "Venus"
        labelVenus.fontName = "bold"
        labelVenus.position = CGPoint(x: Venus.position.x, y: (Venus.position.y) - 70 )
        addChild(labelVenus)
        
        // VenusLock
        VenusLock.size = CGSize(width: screenSize.width * 0.15, height: screenSize.height * 0.09)
        VenusLock.position = CGPoint(x: Venus.position.x + 20, y: Venus.position.y - 15)
        VenusLock.zPosition = 2
        addChild(VenusLock)
        
        // ****************************************************

        // Sun
        Sun = SKSpriteNode(imageNamed: "Sun.png")
        Sun.position = CGPoint(x: screenSize.width / 4, y: -(screenSize.height / 3))
        Sun.size = CGSize(width: screenSize.width * 0.46, height: screenSize.height * 0.23)
        addChild(Sun)
        
        // labelSun
        labelSun.text = "Sun"
        labelSun.fontName = "bold"
        labelSun.position = CGPoint(x: Sun.position.x, y: (Sun.position.y) - 70 )
        addChild(labelSun)
        
        // SunLock
        SunLock.size = CGSize(width: screenSize.width * 0.15, height: screenSize.height * 0.09)
        SunLock.position = CGPoint(x: Sun.position.x + 20, y: Sun.position.y - 15)
        SunLock.zPosition = 2
        addChild(SunLock)
        
        // ****************************************************

        // bg
        
        
        let backgroundTexture = SKTexture(imageNamed: "Space Master.png")
        let background = SKSpriteNode(texture: backgroundTexture)

        // Arka planın konumunu ayarla
        background.position = CGPoint(x: 0, y: 0 )

        // Arka plan animasyonunu etkinleştir
        let animateBackground = SKAction.animate(with: [backgroundTexture], timePerFrame: 0.1)
        background.run(SKAction.repeatForever(animateBackground))
        background.zPosition = -5
        // Arka planı ekleyin
        addChild(background)
        
    
    
    }

 
   
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        
        for touch in touches {
            let location = touch.location(in: self)
            if Mars.contains(location) {
                
                let transition = SKTransition.crossFade(withDuration: 0.5)
                let CrossWarScene = MarsWarScene(size: self.size)
                self.view?.presentScene(CrossWarScene, transition: transition)
                
            } else if (Saturn.contains(location) && (acarSoz == "QapiAcildi"))  {
                
               
                let transition = SKTransition.crossFade(withDuration: 0.5)
                //               // Create the new scene
                let CrossWarScene = SaturnWarScene(size: self.size)
                //               // Transition to the new scene
                self.view?.presentScene(CrossWarScene, transition: transition)
                
            } else if (Neptune.contains(location) && (NeptuneAcarSoz == "NeptuneQapiAcildi") ) {
                
                 let transition = SKTransition.crossFade(withDuration: 0.5)
                 let CrossWarScene = NeptuneWarScene(size: self.size)
                 self.view?.presentScene(CrossWarScene, transition: transition)
                 // Uranus
             } else if (Uranus.contains(location) && (UranusAcarSoz == "UranusQapiAcildi") ) {
                 
                 let transition = SKTransition.crossFade(withDuration: 0.5)
                 let CrossWarScene = UranusWarScene(size: self.size)
                 self.view?.presentScene(CrossWarScene, transition: transition)
                 
             } else if (Mercury.contains(location) && (MercuryAcarSoz == "MercuryQapiAcildi")) {
                 
                 let transition = SKTransition.crossFade(withDuration: 0.5)
                 let CrossWarScene = MercuryWarScene(size: self.size)
                 self.view?.presentScene(CrossWarScene, transition: transition)
                 
                 
                 
             } else if (Jupiter.contains(location) && (JupiterAcarSoz == "JupiterQapiAcildi") ) {
                 
                 let transition = SKTransition.crossFade(withDuration: 0.5)
                 let CrossWarScene = JupiterWarScene(size: self.size)
                 self.view?.presentScene(CrossWarScene, transition: transition)
                 
             } else if (Venus.contains(location) && (VenusAcarSoz == "VenusQapiAcildi")) {
                 
                 let transition = SKTransition.crossFade(withDuration: 0.5)
                 let CrossWarScene = VenusWarScene(size: self.size)
                 self.view?.presentScene(CrossWarScene, transition: transition)
                 
             } else if (Sun.contains(location) && (SunAcarSoz == "SunQapiAcildi")) {
                 
                 let transition = SKTransition.crossFade(withDuration: 0.5)
                 let CrossWarScene = SunWarScene(size: self.size)
                 self.view?.presentScene(CrossWarScene, transition: transition)
                 
             } else if back.contains(location) {
                 
                 self.view?.presentScene(GameScene(size: self.size))
                 
             }
            
            
        }
        
    }
    
    
}

//=====
//    var umumiXal = 0 {
//        didSet{
//            if umumiXal >= 10 {
//                SaturnLock.isHidden = true
//                printContent(umumiXal)
//            } else {
//                printContent(umumiXal)
//                SaturnLock.isHidden = false
//            }
//        }
//    }
//
//    func getUmumiXal() -> Int {
//          return umumiXal
//      }
//==========

// marsButtonaTapped(Deyer: SaturnWarScene)
 //marsButtonaTapped(Deyer: MarsWarScene)

//    @objc func marsButtonaTapped(Deyer:SKScene){
//
//        print("across to 2 mars game")
//
//        var className = Deyer
//
//        // Create a transition
//               let transition = SKTransition.crossFade(withDuration: 0.5)
//               // Create the new scene
//               let CrossWarScene = MarsWarScene(size: self.size)
//               // Transition to the new scene
//               self.view?.presentScene(CrossWarScene, transition: transition)
//
//    }

//=========
//      func updateUmumiXal(newUmumiXal: Int) {
//          umumiXal = newUmumiXal
//      }
