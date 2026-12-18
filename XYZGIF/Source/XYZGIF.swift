//
//  GIFToVideoObject.swift
//  GifToVideo
//
//  Created by 张子豪 on 2018/10/19.
//  Copyright © 2018 张子豪. All rights reserved.
//

import UIKit
import Foundation
import CoreMedia
import CoreVideo
import CoreGraphics
import AVFoundation
import QuartzCore
import SwiftyGif
import ImageIO
import MobileCoreServices            //picker.mediaTypes的类型
import PhotosUI                      //LivePhoto使用的依赖库
import XYZPathKit
import XYZTimeKit

@MainActor
public class XYZGIF: NSObject {
    public static var CurrentGIFToVideo = XYZGIF()
    
    
    
    public var GIFURL = URL.init(string: "")
    public var ToURL = URL.init(string: "")
    
    override init() {}
    
    init(GIFURL:URL,ToURL:URL) {
        self.GIFURL = GIFURL
        self.ToURL  = ToURL
    }
    
    public func ShowGIF(with imgView:UIImageView,and URLx:URL)  {
        imgView.setGifFromURL(URLx)
    }
    
    public func ShowGIFs(with imgViews:[UIImageView],and URLxs:[URL])  {
        
        for i in 0...imgViews.count-1{
            imgViews[i].setGifFromURL(URLxs[i])
        }
        
        
    }
    
    
    
    //成批量生成
    public func createVideo(DataURL:URL,ToURL:URL? = nil,completion:@escaping @MainActor ()->Void) -> Bool{
        guard let data = try? Data(contentsOf: DataURL),
              let converter = GIFToMP4(data: data) else { return false }
        let destination = ToURL ?? (userDocument + "\(XYZTime.NowString).mp4").url
        return converter.convertAndExport(to: destination, completion: completion)
    }
    
    
    public func 转换每一帧的数组(GIF:UIImage) -> [UIImage]? {
        var 数组 = [UIImage]()
        if let urlx = Bundle.main.url(forResource: "my", withExtension: "gif"){
            if let x = CGImageSourceCreateWithURL(urlx as CFURL, nil){
                let count = CGImageSourceGetCount(x)
                for i in 0...count-1{
                    let imageRef = CGImageSourceCreateImageAtIndex(x, i, nil)
                    let image = UIImage(cgImage: imageRef!)
                    数组.append(image)
                }}}
        if 数组.count == 0{return nil}
        return 数组
    }
    
}

public extension UIImage{
    
    static func saveGIFToAlbum(withURL URLx:URL)  {
        PHPhotoLibrary.shared().performChanges({
            PHAssetChangeRequest.creationRequestForAssetFromImage(atFileURL: URLx)
        }) { (isSuccess: Bool, error: Error?) in
            if isSuccess {print("保存成功")} else{ print("保存失败：", error!.localizedDescription)}
        }
    }
}


public extension URL{
    
    func saveToAlbum()  {
        PHPhotoLibrary.shared().performChanges({
            PHAssetChangeRequest.creationRequestForAssetFromImage(atFileURL: self)
        }) { (isSuccess: Bool, error: Error?) in
            if isSuccess {print("保存成功")} else{ print("保存失败：", error!.localizedDescription)}
        }
    }
}
