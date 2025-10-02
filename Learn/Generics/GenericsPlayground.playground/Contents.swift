import UIKit

func determineHigherValue<T: Comparable>(value1: T, value2: T) {
    let higherValue = value1 > value2 ? value1 : value2
    print("Higher value is: \(higherValue)")
}

determineHigherValue(value1: 10, value2: 20)
