

protocol PaymentMethod {
    var paymentMethodName: String {get}
    func pay()
    
}

class Restaurant {
    let restaurantName: String
    let menu: String
    
    init(restaurantName: String, menu: String) {
        self.restaurantName = restaurantName
        self.menu = menu
    }
    
    func getMenu() {
        print(menu)
    }
    
    
}

class AmericanExpress: PaymentMethod {
    let paymentMethodName = "American Express"
    
    func pay() {
        print("\(paymentMethodName) has processed the payment")
    }
    
}

class FoodDeliveryApp {
    let restaurant: Restaurant
    
    init(restaurant: Restaurant) {
        self.restaurant = restaurant
    }
    
    func addToCart() {
        print("Food Added to Cart")
    }
    
    func showMenu() {
        restaurant.getMenu()
    }
    
    func pay(paymentMethod: PaymentMethod) {
        paymentMethod.pay()
    }
    
    
}

let fogoDeChao = Restaurant(restaurantName: "Fogo De Chao", menu: "Some Menu")
let foodDeliveryApp = FoodDeliveryApp(restaurant: fogoDeChao)
foodDeliveryApp.showMenu()
foodDeliveryApp.addToCart()
let paymentMethod = AmericanExpress()
foodDeliveryApp.pay(paymentMethod: paymentMethod)
