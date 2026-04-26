//
//  GameScene.swift
//  STAR-WARS
//
//  Created by serhan on 23.12.23.
//

import SpriteKit
import GameplayKit

class GameScene: SKScene {
    
    var gameName = SKLabelNode()
    var startButton = SKLabelNode()
    var starField = SKEmitterNode()
    var informationButon = SKLabelNode()
    
    
    
    var backgroundImage = SKSpriteNode()
    
    override func didMove(to view: SKView) {
        
        
        // screen
        self.size = CGSize(width: view.frame.size.width, height: view.frame.size.height)
        backgroundColor = .darkText
        self.anchorPoint = CGPoint(x: 0.5, y: 0.5)
        let screenSize = view.frame.size
        
        //backgroundImage
        
        backgroundImage = SKSpriteNode(imageNamed: "Background-1.png")
        backgroundImage.position = CGPoint(x: 0, y: 0)
        backgroundImage.zPosition = -6
        addChild(backgroundImage)
        
        
        // gameName
        
        // oz oxu etrafinda firlatmagi ekranda 45 derecede dursun onu oyreb cgpt
        
        gameName.text = "STAR WARS"
        gameName.position = CGPoint(x: 0, y: 40)
        gameName.fontName = "bold"
        self.addChild(gameName)
        
        // startButton
        startButton.text = "start"
        startButton.position = CGPoint(x: 0, y: gameName.position.y - 85)
        startButton.fontName = "bold"
        startButton.zPosition = 5
        self.addChild(startButton)
        

       
        // informationButon
        informationButon.text = "info"
        //informationButon.fontName = "Zapfino"
        informationButon.position = CGPoint(x: 0, y: startButton.position.y - 40)
        informationButon.fontName = "bold"
        informationButon.zPosition = 5
        addChild(informationButon)
       
        
        // Starfield
        starField = SKEmitterNode(fileNamed: "Starfield")!
        starField.position = CGPoint(x: screenSize.width / 2, y:screenSize.height)
        starField.advanceSimulationTime(5)
        starField.zPosition = -1
        
        addChild(starField)
        
       
        
       // genisdenBaxisUcunCameraAktivEtmek()
       //animateLabel()
    }
    
    func animateLabel() {
           // Etiketin yavaşça aşağı kaymasını sağlayan animasyon
           
           let moveAction = SKAction.moveTo(y: size.height / 2, duration: 2.0) // Hedef konuma animasyon
           let fadeInAction = SKAction.fadeIn(withDuration: 1.0) // Yavaşça görünür hale gelmesi için animasyon
           let moveAndFade = SKAction.group([moveAction, fadeInAction]) // Hareket ve görünürlük animasyonlarını birleştir
           
              gameName.run(moveAndFade) // Animasyonu çalıştır
       }
    
    func genisdenBaxisUcunCameraAktivEtmek(){
        
        let camera = SKCameraNode()
        camera.setScale(2)
        addChild(camera)
        scene?.camera = camera
        
        // birde GameViewControllerde -> bunu etmek lazimdi  view.showsPhysics = true
        
    }
    
    
    func touchDown(atPoint pos : CGPoint) {
        
    }
    
    func touchMoved(toPoint pos : CGPoint) {
        
    }
    
    func touchUp(atPoint pos : CGPoint) {
        
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        
        for touch in touches {
            
            let location = touch.location(in: self)
            
            if startButton.contains(location) {
                startButtonaTapped()
            } else if informationButon.contains(location) {
                
                infoButtonTapped()
                
            }
            
        }
        
    }
    
    // objc yazmasaqda kecid edir yazsaqda kecid edir
    func startButtonaTapped(){
        
        // Create a transition
        let transition = SKTransition.crossFade(withDuration: 0.5)
        // Create the new scene
        let warScene = WarScene(size: self.size)
        // Transition to the new scene
        self.view?.presentScene(warScene, transition: transition)
        
    }
    
    func infoButtonTapped(){
        
        
        let transition = SKTransition.crossFade(withDuration: 0.2)
        let infoScene = InfoScene(size: self.size)
        
        self.view?.presentScene(infoScene, transition: transition)
                
        
    }
    
    // 
    override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
        
    }
    
    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        
    }
    
    override func touchesCancelled(_ touches: Set<UITouch>, with event: UIEvent?) {
        
        
    }
    
    
    override func update(_ currentTime: TimeInterval) {
        
        
        // Called before each frame is rendered
    }
}

// startButton - addGestureRecognizer
//  startButton.isUserInteractionEnabled = true
//  let tapGesture = UITapGestureRecognizer(target: self, action: #selector(startButtonaTapped))
//        view.addGestureRecognizer(tapGesture)



// cixanda mahni dayasin +

// oyun basdiyanda mp3 oxumur +

// ekranda alienlerin biraz asagidan yaranmagi+


// butun planetlere tetbiq olunmasi +

// informasya seifesi oyun hakkinda melumat +


// ana ekranda adin animasya kimi gelmeyi asagdan yuxari ya eksine ----

// 100 xal yigannan sora oyunun uzerinde win yazsin diger oyyun ocilsin ----

// planetderin kifilli olmasi 100 xal yiganda novbeti oyun acilir + ama acar sozu deyis her planetin oz adini yaz +

// scoru umumi bir yere yazmaq +

// planetlerin icindeki alienleri ferqli et hamisi eynidir
