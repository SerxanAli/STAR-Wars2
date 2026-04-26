//
//  InfoScene.swift
//  STAR-WARS
//
//  Created by serhan on 05.01.24.
//

import SpriteKit
import GameplayKit

import UIKit

import PDFKit

class InfoScene: SKScene {

    
    var myImage = SKSpriteNode()
    var back = SKLabelNode()
    
    var myCV = SKSpriteNode()
    
    
    override func didMove(to view: SKView) {
        
        // screen
        self.size = CGSize(width: view.frame.size.width, height: view.frame.size.height)
        backgroundColor = .darkText
        self.anchorPoint = CGPoint(x: 0.5, y: 0.5)
        let screenSize = view.frame.size
        
        
        // myImage
        myImage = SKSpriteNode(imageNamed: "xan.JPG")
        myImage.size = CGSize(width: screenSize.width * 0.45, height: screenSize.height * 0.32)

        myImage.position = CGPoint(x: -(screenSize.width / 2) + (myImage.size.width / 2)  , y: (screenSize.height / 2) - (myImage.size.height / 2) )

        addChild(myImage)
        
        let labelNode = SKLabelNode(text: "Əliyev Sərxan \nIOS developer \n github.com/SerxanAli \n suggestion: aliyev.s.v1990@gmail.com")
        labelNode.fontName = "bold"
        labelNode.fontSize = 20
        labelNode.numberOfLines = 5 // İki satıra izin ver
        labelNode.position = CGPoint(x: 25, y: 0)
        
        
                // Açıyı 45 derece olarak ayarla
                labelNode.zRotation = CGFloat.pi / 4.0
                
                addChild(labelNode)

        back = SKLabelNode(text: "⏎")
        back.fontName = "bold"
        back.position = CGPoint(x: self.frame.size.width / 2 - back.frame.size.width, y: self.frame.size.height / 2 + -(back.frame.size.height * 1.3))
        addChild(back)
 
        // pdf
        
//        if let pdfPath = Bundle.main.path(forResource: "cv 2023", ofType: "pdf"),
//                let pdfDocument = PDFDocument(url: URL(fileURLWithPath: pdfPath)),
//                let pdfPage = pdfDocument.page(at: 0) {
//
//                 // Yüksek çözünürlüklü küçük resim oluştur
//                 let highResolution = UIScreen.main.scale * 220 // İstediğiniz çözünürlüğü belirleyin
//                 let thumbnailSize = CGSize(width: highResolution, height: highResolution)
//
//                 let pdfThumbnail = pdfPage.thumbnail(of: thumbnailSize, for: .mediaBox)
//                     // Küçük resmi SpriteKit sahnesine ekle
//                     let texture = SKTexture(cgImage: pdfThumbnail.cgImage!)
//                     let sprite = SKSpriteNode(texture: texture)
//                     sprite.position = CGPoint(x: 0, y: 0)
//
//                     addChild(sprite)
//
//             }
    
    
    }
    
    
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        
        for touch in touches {
            
            let location = touch.location(in: self)
            
            if back.contains(location) {
               
                self.view?.presentScene(GameScene(size: self.size))
                
            }
            
        }
        
    }
    
    
}
