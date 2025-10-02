//
//  LottieView.swift
//  Learn
//
//  Created by natautsu on 28.09.2025.
//

import SwiftUI
import Lottie

struct LottieAnimationView: View {
    
    var fileName: String = "Trophy.lottie"
    
    var body: some View {
        VStack {
            
            LottieView {
              try await DotLottieFile.named(fileName)
            }.playbackMode(.playing(.toProgress(1, loopMode: .playOnce)))
                .animationDidFinish({ completed in
                    
                })
                .configure({ lottieAnimationView in
                    lottieAnimationView.contentMode = .scaleAspectFit
                    lottieAnimationView.shouldRasterizeWhenIdle = true
                })
                .frame(width: 200, height: 200)
        }
    }
    
    
}

#Preview {
    LottieAnimationView()
}
