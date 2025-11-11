import Foundation
import HealthKit

@MainActor
final class MacrosStore: ObservableObject {
    static let shared = MacrosStore(); private init() {}
    private let health = HKHealthStore()

    func requestAuthorization() async throws {
        guard HKHealthStore.isHealthDataAvailable() else { return }
        let write: Set = [
            HKObjectType.quantityType(forIdentifier: .dietaryEnergyConsumed)!,
            HKObjectType.quantityType(forIdentifier: .dietaryProtein)!,
            HKObjectType.quantityType(forIdentifier: .dietaryFatTotal)!,
            HKObjectType.quantityType(forIdentifier: .dietaryCarbohydrates)!]
        let read = write
        try await health.requestAuthorization(toShare: write, read: read)
    }

    func log(energyKcal: Double, proteinG: Double, carbsG: Double, fatG: Double, at date: Date = .now) async throws {
        let kcal = HKQuantity(unit: .kilocalorie(), doubleValue: energyKcal)
        let p = HKQuantity(unit: .gram(), doubleValue: proteinG)
        let c = HKQuantity(unit: .gram(), doubleValue: carbsG)
        let f = HKQuantity(unit: .gram(), doubleValue: fatG)
        let samples: [HKQuantitySample] = [
            .init(type: .quantityType(forIdentifier: .dietaryEnergyConsumed)!, quantity: kcal, start: date, end: date),
            .init(type: .quantityType(forIdentifier: .dietaryProtein)!, quantity: p, start: date, end: date),
            .init(type: .quantityType(forIdentifier: .dietaryCarbohydrates)!, quantity: c, start: date, end: date),
            .init(type: .quantityType(forIdentifier: .dietaryFatTotal)!, quantity: f, start: date, end: date)
        ]
        try await health.save(samples)
    }
}
