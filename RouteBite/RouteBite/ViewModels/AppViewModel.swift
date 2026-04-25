import Foundation
import SwiftUI
import Combine

class AppViewModel: ObservableObject {
    
    @Published var restaurants: [Restaurant] = [
        Restaurant(
            name: "Highway Bites",
            distance: "5 km away",
            rating: 4.5,
            menu: [
                MenuItem(name: "Burger", price: 120),
                MenuItem(name: "Fries", price: 80),
                MenuItem(name: "Coke", price: 40)
            ]
        ),
        Restaurant(
            name: "Spicy Hub",
            distance: "10 km away",
            rating: 4.2,
            menu: [
                MenuItem(name: "Biryani", price: 200),
                MenuItem(name: "Chicken Curry", price: 180),
                MenuItem(name: "Naan", price: 40)
            ]
        )
    ]
    
    @Published var cart: [MenuItem] = []
    @Published var selectedRestaurant: Restaurant?
    @Published var isBookingConfirmed = false
    
    func addToCart(item: MenuItem, restaurant: Restaurant) {
        cart.append(item)
        selectedRestaurant = restaurant
    }
    
    func totalPrice() -> Double {
        cart.reduce(0) { $0 + $1.price }
    }
    
    func confirmBooking() {
        isBookingConfirmed = true
    }
    
    func reset() {
        cart.removeAll()
        isBookingConfirmed = false
        selectedRestaurant = nil
    }
}
