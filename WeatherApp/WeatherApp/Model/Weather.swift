import Foundation

struct Weather: Codable {
    let name: String
    let main: MainWeatherData
    let weather: [WeatherDetail]
    let wind : Wind
}

struct MainWeatherData: Codable {
    let temp: Double
    let feels_like: Double
    let humidity: Int
}
struct WeatherDetail: Codable {
    let main: String
    let description: String
    let icon: String
}
struct Wind: Codable {
    let speed: Double
}
