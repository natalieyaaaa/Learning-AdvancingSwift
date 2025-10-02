import UIKit
import PlaygroundSupport

PlaygroundPage.current.needsIndefiniteExecution = true

//let url = URL(string: "https://www.apple.com")!
let url = URL(string: "https://api.thecatapi.com/v1/breeds?limit=1")!

let task = URLSession.shared.dataTask(with: url) { data, response, error in
    
    if let data = data,
        let file = String(data: data, encoding: .utf8) {
        print(file)
    }
    
    PlaygroundPage.current.finishExecution()
}

task.resume()
