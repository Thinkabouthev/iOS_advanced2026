import SwiftUI

class WeatherService{
    private let apiKey = "2ecb72d5da56573615f7f2eba81128c9"
    
    func fetchWeather(city: String) async throws -> Weather {
        let urlString = "https://api.openweathermap.org/data/2.5/weather?q=\(city.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "")&appid=\(apiKey)"
        
        
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)}
        
        let(data, _) = try await URLSession.shared.data(from: url)
        let weather = try JSONDecoder().decode(Weather.self, from: data)
        
        print("Request URL: \(urlString)")
        return weather
    }
}

