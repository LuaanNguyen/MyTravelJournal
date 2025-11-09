// Luan Nguyen
// CSE355
// Lab 7 - Extra Credit Lab
// Dr. Janaka Balasooriya
// https://canvas.asu.edu/courses/230930/assignments/6716587


import SwiftUI

func imageFromData(_ data: Data?) -> Image {
    guard let data, let ui = UIImage(data: data) else {
        // placeholder when no valid image data is available
        return Image(systemName: "photo")
    }
    
    return Image(uiImage: ui)
}
