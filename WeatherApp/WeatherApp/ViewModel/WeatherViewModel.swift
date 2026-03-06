import Foundation
import Combine

class WeatherViewModel: ObservableObject {
    @Published var weather: Weather? = nil
    @Published var isLoading = false
    @Published var errorMessage: String? = nil
    
    private let weatherService = WeatherService()

    func fetchWeather(city: String) {
        self.isLoading = true
        self.errorMessage = nil
        
        Task {
            do {
                let weatherData = try await self.weatherService.fetchWeather(city: city)
                DispatchQueue.main.async {
                    self.weather = weatherData
                    self.isLoading = false
                }
            } catch {
                DispatchQueue.main.async {
                    self.errorMessage = "Failed to fetch weather."
                    self.isLoading = false
                }
            }
        }
    }
}
