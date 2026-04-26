//
//  MarsWarScene.swift
//  STAR-WARS
//
//  Created by serhan on 24.12.23.
//

import SpriteKit
import GameplayKit
import AVFAudio

class MarsWarScene: SKScene, SKPhysicsContactDelegate {
    
    var Rayn = SKEmitterNode()  // StarRayn
    var Rayn2 = SKEmitterNode()
    var player = SKSpriteNode() // Rocket
    var scoreLabel = SKLabelNode()
    var pauseButton: SKSpriteNode!
   
    var audioPlayer = AVAudioPlayer()
    
    var winLabel = SKLabelNode()
    // winLabel
    
  
    
    var score = 0 {
        didSet{
            scoreLabel.text = "Score: \(score)"
            
            if score >= 5 {
                
                marsButtonaTapped()
                
                UserDefaults.standard.set("QapiAcildi", forKey: "acarSoz")
                winLabel.isHidden = false
                
                var higeScore = 0
                
                higeScore = UserDefaults.standard.object(forKey: "HigeScore") as! Int
                
                if score > higeScore {
                    
                    higeScore = score
                    
                    UserDefaults.standard.set(score, forKey: "HigeScore")
                    
                    
                } 
                
                
            }
            
        }
    }
    
    
    
    
    var gameTimer1 = Timer()
    var gameTimer2 = Timer()
    var possibleAliens = ["ufo1.png","ufo2.png","alienRed.png"]
    
    
    var photonTorpedoCategory:UInt32 = 0x1 << 0
    var alienCategory:UInt32 = 0x1 << 1
    
    
    
    // ****************************************************
    
    override func didMove(to view: SKView) {
        
        // winLabel
        
        winLabel.text = "YOU ARE WIN!"
        winLabel.position = CGPoint(x: 0, y: 0)
        winLabel.fontName = "bold"
        winLabel.isHidden = true
        addChild(winLabel)
        
        // Music
        setupAudioPlayer()
        audioPlayer.play()
        
        // screen
        
        self.size = CGSize(width: view.frame.size.width, height: view.frame.size.height)
        backgroundColor = .darkText
        self.anchorPoint = CGPoint(x: 0.5, y: 0.5)
        self.physicsWorld.gravity = CGVector(dx: 0, dy: 0)
        self.physicsWorld.contactDelegate = self
        let screenSize = view.frame.size
        
        // bg
        Rayn = SKEmitterNode(fileNamed: "Rayn")!
        Rayn.position = CGPoint(x: screenSize.width / 6, y:screenSize.height)
        Rayn.particleSize = CGSize(width: screenSize.width / 15 , height: screenSize.height / 15 )
        Rayn.advanceSimulationTime(10)
        Rayn.zPosition = -1
        addChild(Rayn)
        
        Rayn2 = SKEmitterNode(fileNamed: "Rayn")!
        Rayn2.position = CGPoint(x: screenSize.width , y:screenSize.height)
        Rayn2.particleSize = CGSize(width: screenSize.width / 15 , height: screenSize.height / 15 )
        Rayn2.advanceSimulationTime(10)
        Rayn2.zPosition = -1
        addChild(Rayn2)
        
        //Player - Rocket
        
        player = SKSpriteNode(imageNamed: "Rocket")
        player.position = CGPoint(x: 0 , y: -(screenSize.height / 2) + player.size.height / 2 )
        player.size = CGSize(width: screenSize.width * 0.17, height: screenSize.height * 0.10)
        player.zPosition = 0
        self.addChild(player)
        
        // scoreLabel
        scoreLabel = SKLabelNode(text: "Score: 0")
        scoreLabel.position = CGPoint(x: -(Double(self.size.width) * 0.35), y: Double(self.size.height) * 0.45)
        scoreLabel.fontName = "Arial Rounded MT Bold" // NOT -- sriftler makin oz yazi siriftlerinin icinden goturmek olar
        scoreLabel.fontSize = 20
        scoreLabel.fontColor = UIColor.white
        scoreLabel.zPosition = 3
        addChild(scoreLabel)
        score = 0
        
        
        
        startTimer()
        
        // genisdenBaxisUcunCameraAktivEtmek()
        
        // borderi elave et
        setupPauseButton()
    }
    
    // ****************************************************
    
    // Timer
   func startTimer(){
       
       gameTimer1 = Timer.scheduledTimer(timeInterval: 0.55, target: self, selector: #selector(addAlien), userInfo: nil, repeats: true)
       gameTimer2 = Timer.scheduledTimer(timeInterval: 0.4, target: self, selector: #selector(fireTorpedo), userInfo: nil, repeats: true)
    }
    
    // Music
       func setupAudioPlayer() {
           guard let path = Bundle.main.path(forResource: "Stage 1", ofType: "wav") else {
               print("MP3 dosyası bulunamadı.")
               return
           }

           let url = URL(fileURLWithPath: path)

           do {
               audioPlayer = try AVAudioPlayer(contentsOf: url)
               audioPlayer.prepareToPlay()
           } catch {
               print("Hata: \(error.localizedDescription)")
           }
       }
    
    // PauseButton
    func setupPauseButton(){
        pauseButton = SKSpriteNode(imageNamed: "pause.png") // Duraklat butonunun resmini ekleyin
        pauseButton.size = CGSize(width: 40, height: 40) // İhtiyaca göre boyutları ayarlayın
        pauseButton.position = CGPoint(x: Double(self.size.width) * 0.40, y: Double(self.size.height) * 0.45)
        pauseButton.zPosition = 3
        addChild(pauseButton)
    }
    
    
    
    func pauseButtonTapped() {
        // Oyunu duraklatma veya devam ettirme işlemleri buraya eklenecek
        if self.isPaused {
            self.isPaused = false
            // Ek olarak, duraklat butonunun görüntüsünü değiştirmek istiyorsanız:
            pauseButton.texture = SKTexture(imageNamed: "pause.png")
             audioPlayer.play()
            
              gameTimer1 = Timer.scheduledTimer(timeInterval: 0.55, target: self, selector: #selector(addAlien), userInfo: nil, repeats: true)
               gameTimer2 = Timer.scheduledTimer(timeInterval: 0.35, target: self, selector: #selector(fireTorpedo), userInfo: nil, repeats: true)
            print("DURDU")
            
        } else {
            self.isPaused = true
            // Ek olarak, duraklat butonunun görüntüsünü değiştirmek istiyorsanız:
            pauseButton.texture = SKTexture(imageNamed: "play.png")
            audioPlayer.stop()
            stopTimer()
           
            
            print("oyun davam edir")
          
        }
    }
    

    
    
    @objc func addAlien(){
        
        possibleAliens = GKRandomSource.sharedRandom().arrayByShufflingObjects(in: possibleAliens) as! [String]
        let alien = SKSpriteNode(imageNamed: possibleAliens[0])
        let randomAlienPosition = GKRandomDistribution(lowestValue: -Int(self.frame.size.width / 2) + 20, highestValue: Int(self.frame.size.width / 2) - 20)
        let position = CGFloat(randomAlienPosition.nextInt())
        alien.size = CGSize(width: self.frame.size.width * 0.15, height: self.frame.size.width * 0.15)
        
        alien.position = CGPoint(x: position, y: self.frame.size.height / 2 )
        alien.physicsBody = SKPhysicsBody(rectangleOf: alien.size)
        alien.physicsBody?.isDynamic = true
        
        alien.physicsBody?.categoryBitMask = alienCategory
        alien.physicsBody?.contactTestBitMask = photonTorpedoCategory   // <--
        alien.physicsBody?.collisionBitMask = 0
        
        addChild(alien)
        
        let animationDuration:TimeInterval = 6
        var actionArray = [SKAction]()
        actionArray.append(SKAction.move(to: CGPoint(x: position,y: -self.frame.size.height), duration: animationDuration))
        actionArray.append(SKAction.removeFromParent())
        alien.run(SKAction.sequence(actionArray))
    }
    
    @objc func fireTorpedo(){
        // ses effekti lazim olsa
        // self.run(SKAction.playSoundFileNamed("torpedo.mp3", waitForCompletion: false))
        
        // Torpedo
        let torpedo = SKSpriteNode(imageNamed: "spark")
        torpedo.size = CGSize(width: torpedo.size.height / 3, height: torpedo.size.width / 3)
        torpedo.position = player.position
        torpedo.position.y += 5
        torpedo.physicsBody = SKPhysicsBody(circleOfRadius: torpedo.frame.size.height / 2 )
        torpedo.physicsBody?.isDynamic = true
        torpedo.physicsBody?.categoryBitMask = photonTorpedoCategory
        torpedo.physicsBody?.contactTestBitMask = alienCategory   // <--
        torpedo.physicsBody?.collisionBitMask = 0
        torpedo.physicsBody?.usesPreciseCollisionDetection = true
        addChild(torpedo)
        
        let animationDuration:TimeInterval = 0.35
        
        var AksinArrey = [SKAction]()
        AksinArrey.append(SKAction.move(to: CGPoint(x: player.position.x, y: self.frame.size.height), duration: animationDuration))
        AksinArrey.append(SKAction.removeFromParent())
        torpedo.run(SKAction.sequence(AksinArrey))
    }
    
    
    func didBegin(_ contact: SKPhysicsContact) {
        
        var firstBody:SKPhysicsBody
        var secondBody:SKPhysicsBody
        
        
        if contact.bodyA.collisionBitMask < contact.bodyB.collisionBitMask {
            firstBody = contact.bodyA
            secondBody = contact.bodyB
        } else {
            firstBody = contact.bodyB
            secondBody = contact.bodyA
        }
        
        if (firstBody.categoryBitMask & photonTorpedoCategory) != 0 && (secondBody.categoryBitMask & alienCategory) != 0 {
            torpedoDidCollideWithAlien(torpedoNode: firstBody.node as! SKSpriteNode, alienNode: secondBody.node as! SKSpriteNode )
        }
        
        
        
        
    }
    
    func torpedoDidCollideWithAlien (torpedoNode:SKSpriteNode, alienNode:SKSpriteNode) {
        
        let explosion = SKEmitterNode(fileNamed: "explosion.sks")
        explosion?.particleSize = CGSize(width: torpedoNode.size.width, height: torpedoNode.size.height)
        explosion?.position = alienNode.position
        
        self.addChild(explosion!)
        
          self.run(SKAction.playSoundFileNamed("explosion.mp3", waitForCompletion: false))
        
        
        
        
        alienNode.removeFromParent()
        torpedoNode.removeFromParent()
        
        self.run(SKAction.wait(forDuration: 2)){
            explosion?.removeFromParent()
        }
        
        score += 1
    }
    
    
    
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        
        for touch in touches {
            let location = touch.location(in: self)
            
            if pauseButton.contains(location) {
                // Buraya duraklat butonuna tıklandığında yapılacak işlemleri ekleyin
                // Örneğin: Oyunu duraklat, menüyü göster, vs.
               
                pauseButtonTapped()
            }
        }
        
        
        
    }
    
    func stopTimer() {
        
        gameTimer1.invalidate()
        gameTimer2.invalidate()
        audioPlayer.stop()
        
     }
    
    override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
        
        for touch in touches {
            //let location = touch.location(in: self)
            player.position = touch.location(in: self)
            
        }
        
        
    }
    
    
    // **************
    
    func genisdenBaxisUcunCameraAktivEtmek(){
        
        let camera = SKCameraNode()
        camera.setScale(2)
        addChild(camera)
        scene?.camera = camera
        // birde GameViewControllerde -> bunu etmek lazimdi  view.showsPhysics = true
    }
    
    
    
    @objc func marsButtonaTapped(){
        // Create a transition
        let transition = SKTransition.crossFade(withDuration: 0.5)
        // Create the new scene
        let GameScene = WarScene(size: self.size)
        // Transition to the new scene --> across to 2 GameScreen
        
        self.run(SKAction.wait(forDuration: 2)){
            self.view?.presentScene(GameScene, transition: transition)
        }
        
        gameTimer1.invalidate()
        gameTimer2.invalidate()
        
    }
    
    
    
    
    
    
}
//=========

// helelik silinecek -- didMove nin icinde ekrana tiklananda ne bas verecek yazmaq olar
// let tapGesture = UITapGestureRecognizer(target: self, action: #selector(marsButtonaTapped))
// view.addGestureRecognizer(tapGesture)

//=========

// Sprite Kit Particle

//    var newValue = 0
//    var warSceneReference: WarScene?
//
//      // Diğer metotlar burada...
//
//      func someFunction() {
//          // WarScene sınıfından umumiXal değişkenine erişmek için
//          let umumiXalValue = warSceneReference?.getUmumiXal()
//       print(umumiXalValue!)
//          // WarScene sınıfındaki umumiXal değişkenini güncellemek için
//          warSceneReference?.updateUmumiXal(newUmumiXal: newValue)
//      }


