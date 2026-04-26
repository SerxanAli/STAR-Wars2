
    
    import SpriteKit
    import GameplayKit
    import AVFoundation

    class JupiterWarScene: SKScene, SKPhysicsContactDelegate {
        
        var pauseButton: SKSpriteNode!
        
        
        var player = SKSpriteNode() // Rocket
        var scoreLabel = SKLabelNode()
        var winLabel = SKLabelNode()
        
        
        var score = 0 {
            didSet{
                scoreLabel.text = "Score: \(score)"
                
                if score >= 30  {
                  
                    marsButtonaTapped()
                    
                    UserDefaults.standard.set("VenusQapiAcildi", forKey: "VenusAcarSoz")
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
        var possibleAliens = ["meteorit2.png","meteorit3.png","meteorit4.png"]
        
        
        var photonTorpedoCategory:UInt32 = 0x1 << 0
        var alienCategory:UInt32 = 0x1 << 1
        
        var audioPlayer = AVAudioPlayer()
        
        // ****************************************************
        
        override func didMove(to view: SKView) {
            setupPauseButton()
            // winLabel
            winLabel.text = "YOU ARE WIN!"
            winLabel.position = CGPoint(x: 0, y: 0)
            winLabel.fontName = "bold"
            winLabel.isHidden = true
            addChild(winLabel)
            
            // screen
            self.size = CGSize(width: view.frame.size.width, height: view.frame.size.height)
            backgroundColor = .quaternarySystemFill
            self.anchorPoint = CGPoint(x: 0.5, y: 0.5)
            self.physicsWorld.gravity = CGVector(dx: 0, dy: 0)
            self.physicsWorld.contactDelegate = self
            let screenSize = view.frame.size
            
            // Music
            //self.run(SKAction.playSoundFileNamed("ugli.mp3", waitForCompletion: false))
            setupAudioPlayer()
            audioPlayer.play()
            
            
            //Player - Rocket
            player = SKSpriteNode(imageNamed: "c-01.png")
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
            //genisdenBaxisUcunCameraAktivEtmek()
            
        
          }
        
        // ****************************************************
        
        // Timer
        func startTimer() {
              
            gameTimer1 = Timer.scheduledTimer(timeInterval: 0.55, target: self, selector: #selector(addAlien), userInfo: nil, repeats: true)
            gameTimer2 = Timer.scheduledTimer(timeInterval: 0.35, target: self, selector: #selector(fireTorpedo), userInfo: nil, repeats: true)
            
           }
        
       // Music
          func setupAudioPlayer() {
              guard let path = Bundle.main.path(forResource: "Constellation", ofType: "mp3") else {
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
        
        func setupPauseButton() {
            pauseButton = SKSpriteNode(imageNamed: "pause.png") // Duraklat butonunun resmini ekleyin
            pauseButton.size = CGSize(width: 40, height: 40) // İhtiyaca göre boyutları ayarlayın
            pauseButton.position = CGPoint(x: Double(self.size.width) * 0.40, y: Double(self.size.height) * 0.45)
            pauseButton.zPosition = 3
            addChild(pauseButton)
        }
        
        
        @objc func addAlien(){
            
            possibleAliens = GKRandomSource.sharedRandom().arrayByShufflingObjects(in: possibleAliens) as! [String]
            let alien = SKSpriteNode(imageNamed: possibleAliens[0])
            let randomAlienPosition = GKRandomDistribution(lowestValue: -Int(self.frame.size.width / 2) + 20, highestValue: Int(self.frame.size.width / 2) - 20)
            let position = CGFloat(randomAlienPosition.nextInt())
            alien.size = CGSize(width: self.frame.size.width * 0.15, height: self.frame.size.width * 0.15)
            
            alien.position = CGPoint(x: position, y: self.frame.size.height / 2)
            alien.physicsBody = SKPhysicsBody(rectangleOf: alien.size)
            alien.physicsBody?.isDynamic = true
            
            // print(position, self.frame.size.height / 2)
            
            alien.physicsBody?.categoryBitMask = alienCategory
            alien.physicsBody?.contactTestBitMask = photonTorpedoCategory   // <--
            alien.physicsBody?.collisionBitMask = 0
            
            addChild(alien)
            
            let animationDuration:TimeInterval = 6
            var actionArray = [SKAction]()
            actionArray.append(SKAction.move(to: CGPoint(x: position,y: -self.frame.size.height), duration: animationDuration))
            actionArray.append(SKAction.removeFromParent())
            alien.run(SKAction.sequence(actionArray))
            
            //print("yeni alien doguldu")
        }
        
        @objc func fireTorpedo(){
            // ses effekti lazim olsa
            // self.run(SKAction.playSoundFileNamed("torpedo.mp3", waitForCompletion: false))
            
            // Torpedo
            let torpedo = SKSpriteNode(imageNamed: "spark")
            torpedo.size = CGSize(width: torpedo.size.height / 3, height: torpedo.size.width / 3)
            torpedo.position = player.position
            torpedo.position.y += 3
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
            
            
           // print("torpido atesi")
            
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
            
            //        if (firstBody.categoryBitMask & photonTorpedoCategory) != 0 && (secondBody.categoryBitMask & alienCategory) != 0 {
            //            torpedoDidCollideWithAlien(torpedoNode: firstBody.node as! SKSpriteNode, alienNode: secondBody.node as! SKSpriteNode )
            //        }
            //
            guard let firstNode = firstBody.node as? SKSpriteNode else {
                
                return
                
            }
            
            guard let secondNode = secondBody.node as? SKSpriteNode else {
                
                return
                
            }
            
            
            torpedoDidCollideWithAlien(torpedoNode: firstBody.node as! SKSpriteNode, alienNode: secondBody.node as! SKSpriteNode )
            
            
            
        }
        
        func torpedoDidCollideWithAlien (torpedoNode:SKSpriteNode, alienNode:SKSpriteNode) {
            
            let explosion = SKEmitterNode(fileNamed: "explosion.sks")
            explosion?.particleSize = CGSize(width: torpedoNode.size.width * 0.1, height: torpedoNode.size.height * 0.1)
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
       
        
        
        override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
            
            for touch in touches {
                let location = touch.location(in: self)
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
        
        // helelik silinecek -- didMove nin icinde ekrana tiklananda ne bas verecek yazmaq olar
        // let tapGesture = UITapGestureRecognizer(target: self, action: #selector(marsButtonaTapped))
        // view.addGestureRecognizer(tapGesture)
        
        @objc func marsButtonaTapped(){
            // Create a transition
            let transition = SKTransition.crossFade(withDuration: 0.5)
            // Create the new scene
            let GameScene = WarScene(size: self.size)
            // Transition to the new scene --> across to 2 GameScreen
            
            self.run(SKAction.wait(forDuration: 0.8)){
                self.view?.presentScene(GameScene, transition: transition)
            }
            
            gameTimer1.invalidate()
            gameTimer2.invalidate()
            
        }
        
        
        
    }


    // Sprite Kit Particle




    
//    override func didMove(to view: SKView) {
//        print("JupiterWarScene")
//        geriGet()
//
//    }
//
//
//    func geriGet(){
//
//
//        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(marsButtonaTapped))
//        view?.addGestureRecognizer(tapGesture)
//    }
//
//    @objc func marsButtonaTapped(){
//        // Create a transition
//        let transition = SKTransition.crossFade(withDuration: 0.5)
//        // Create the new scene
//        let GameScene = WarScene(size: self.size)
//        // Transition to the new scene --> across to 2 GameScreen
//
//        self.run(SKAction.wait(forDuration: 0.8)){
//            self.view?.presentScene(GameScene, transition: transition)
//        }
//    }
    

