//
//  PlateCount.swift
//  GoodLift
//
//  Created by Việt Anh Trần on 28/4/25.
//


import Foundation

struct PlateCount {
    let weight: Double
    let countPerSide: Int
}

class PlateCalculator {
    // Các loại bánh tạ đang hỗ trợ, từ lớn đến bé
    private let availablePlates: [Double] = [25.0, 20.0, 15.0, 10.0, 5.0, 2.5, 1.0, 0.5]
    
    func calculatePlates(totalWeight: Double, barWeight: Double = 20.0) -> [PlateCount] {
        var weightPerSide = (totalWeight - barWeight) / 2
        
        guard weightPerSide > 0 else {
            print("Tổng khối lượng nhỏ hơn hoặc bằng trọng lượng thanh đòn. Không cần tạ.")
            return []
        }
        
        var result: [PlateCount] = []
        
        for plate in availablePlates {
            let count = Int(weightPerSide / plate)
            if count > 0 {
                result.append(PlateCount(weight: plate, countPerSide: count))
                weightPerSide -= Double(count) * plate
            }
        }
        
        if weightPerSide > 0 {
            print("Không thể load chính xác còn dư \(weightPerSide * 2) kg.")
        }
        
        return result
    }
}