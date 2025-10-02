//
//  GenericsView.swift
//  Learn
//
//  Created by natautsu on 30.09.2025.
//

import SwiftUI

struct GenericsView: View {
    @StateObject private var vm = GenericsViewModel()
    var body: some View {
        VStack {
            
            GenericView(title: "New View!") {
                Text("")
            }
            
            Text(vm.stringModel.info ?? "No data")
            
            Text(vm.boolModel.info?.description ?? "No data")
            
            Text(vm.genericStringModel.info ?? "No data")
            
            Text(vm.genericBoolModel.info?.description ?? "No data")
                
        }.onTapGesture {
            vm.removeData()
        }
    }
}

struct GenericView<T:View>: View {
    let title: String
    var content: () -> T
    var body: some View {
        Text(title)
        content()
    }
}

#Preview {
    GenericsView()
}

class GenericsViewModel: ObservableObject {
    @Published var stringModel = StringModel(info: "Hello world")
    @Published var boolModel = BoolModel(info: true)
    
    @Published var genericStringModel = GenericModel(info: "Hello world")
    @Published var genericBoolModel = GenericModel(info: true)
    
    let porche911 = Porche(motor: Motor(), wheels: 4)
    let honda = Moto(motor: Motor(), wheels: 2)
    
    func driveHome<T: Drivable>(vehicle: T) {
//        print("I drove home by \(T)")
    }
    
    func removeData() {
        driveHome(vehicle: porche911)
        driveHome(vehicle: honda)
        stringModel = stringModel.removeInfo()
        boolModel = boolModel.removeInfo()
        genericBoolModel = genericBoolModel.removeInfo()
        genericStringModel = genericStringModel.removeInfo()
    }
}

struct StringModel {
    let info: String?
    
    func removeInfo() -> StringModel {
        StringModel(info: nil)
    }
    
}

struct BoolModel {
    let info: Bool?
    
    func removeInfo() -> BoolModel {
        BoolModel(info: nil)
    }
    
}

struct GenericModel<T> {
    let info: T?
    func removeInfo() -> GenericModel {
        GenericModel(info: nil)
    }
}

protocol Drivable {
    var motor: Motor {get}
    var wheels: Int {get}
}

struct Motor {
    
}

struct Porche: Drivable {
    var motor: Motor
    var wheels: Int
}

struct Moto: Drivable {
    var motor: Motor
    var wheels: Int
}
