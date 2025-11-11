import Foundation

struct MealPlanCard: Identifiable { let id = UUID(); let title: String; let summary: String; let kcal: Int; let proteinG: Int; let carbsG: Int; let fatG: Int }

enum SessionType { case run(minutes: Int, intensity: Double), lift(sets: Int, focus: String) }

struct MealRecommendationEngine {
    static func dailyTargets(for sessions: [SessionType], bodyMassKg: Double) -> (kcal: Int, proteinG: Int, carbsG: Int, fatG: Int) {
        let base = Int(28 * bodyMassKg) // simple baseline
        let training = sessions.reduce(0) { acc, s in
            switch s { case .run(let m, let i): return acc + Int(Double(m) * (6.0 * i)); case .lift(let sets, _): return acc + sets * 5 }
        }
        let total = base + training
        let protein = Int(2.2 * bodyMassKg)
        let carbs = Int(Double(total) * 0.45 / 4.0)
        let fat = Int(Double(total) * 0.25 / 9.0)
        return (total, protein, carbs, fat)
    }

    static func mealCards(pre: Bool) -> [MealPlanCard] {
        if pre { return [ .init(title: "Pre‑Run Bowl", summary: "Oats + banana + honey", kcal: 360, proteinG: 10, carbsG: 70, fatG: 6), .init(title: "Pre‑Lift Toast", summary: "Sourdough, jam, whey", kcal: 420, proteinG: 25, carbsG: 55, fatG: 9) ] }
        return [ .init(title: "Post‑Lift Wrap", summary: "Chicken, rice, salsa", kcal: 620, proteinG: 45, carbsG: 80, fatG: 12), .init(title: "Recovery Smoothie", summary: "Milk, banana, whey", kcal: 450, proteinG: 35, carbsG: 55, fatG: 10) ]
    }
}
