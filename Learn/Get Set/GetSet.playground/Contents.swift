import UIKit

var width = 7.0 {
    willSet {
        print("Will set to \(newValue)")
    }
    didSet {
        if width > 100{
            width = 100
            print("impossible")
        }
        }
}

width = 120
var height = 3.0

var litresPerSQM = 1.5

var amountOfPaint: Double {
    get {
        return (width * height) / litresPerSQM
    }
    set {
        let area = newValue * litresPerSQM
        print("New \(area)")
    }
}

print(amountOfPaint)

amountOfPaint = 7
