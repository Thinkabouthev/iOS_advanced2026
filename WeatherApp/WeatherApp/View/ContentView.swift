import SwiftUI
import Combine

struct ContentView: View {
    @StateObject private var viewModel = WeatherViewModel()
    @State private var city: String = ""
    var body: some View {
        ZStack{
            Image("Background")
                .resizable()
                .scaledToFill()
                .edgesIgnoringSafeArea(.all)
                .blur(radius:4)
            VStack {
                TextField("Enter city", text: $city)
                    .padding()
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                Button(action: {
                    viewModel.fetchWeather(city: city.isEmpty ? "Almaty" : city)
                }){
                    Text("Get Weather")
                        .fontWeight(.bold)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10.0)
                }
                .padding()
                
                if let weather = viewModel.weather {
                    AsyncImage(url: URL(string: "https://openweathermap.org/img/wn/\(weather.weather.first?.icon ?? "01d").png")) { image in
                        image.resizable()
                            .scaledToFit()
                            .frame(width: 100, height: 100)
                    } placeholder: {
                        ProgressView()}
                    
                    Text(weather.name)
                        .font(.largeTitle)
                        .padding()
                    
                    let tempCelcius = weather.main.temp - 273.15
                    let feelsLikeCelcius = weather.main.feels_like - 273.15
                    HStack {
                        Image(systemName: "thermometer")
                            .foregroundColor(.blue)
                        Text("Temperature: \(String(format: "%.2f", tempCelcius))°C")
                    }
                    ProgressView( value: tempCelcius, total: 50)
                        .tint(Color.blue)
                        .progressViewStyle(LinearProgressViewStyle())
                        .frame(width: 200)
                        .padding()
                    
                    HStack {
                        Image(systemName: "thermometer.sun")
                            .foregroundColor(.blue)
                        Text("Feels like: \(String(format: "%.2f", feelsLikeCelcius))°C")
                    }
                    HStack{
                        Image(systemName: "humidity")
                            .foregroundColor(.blue)
                        Text("Humidity: \(weather.main.humidity)%")
                    }
                    HStack{
                        Image(systemName: "wind")
                            .foregroundColor(.blue)
                        Text("Wind: \(String(format: "%.1f", weather.wind.speed))m/s")
                    }
                    HStack{
                        Image(systemName: "cloud.sun")
                            .foregroundColor(.blue)
                        Text("Weather: \(weather.weather.first?.description ?? "N/A")")
                    }
                }
                
                if viewModel.isLoading {
                    ProgressView("Loading...")
                        .progressViewStyle(CircularProgressViewStyle(tint: .blue))
                        .padding()
                }
                
                if let errorMessage = viewModel.errorMessage {
                    Text(errorMessage)
                        .foregroundColor(.red)
                }
            }
            .padding()
            .background(.regularMaterial)
              .overlay(
                  RoundedRectangle(cornerRadius: 20)
                      .strokeBorder(.white.opacity(0.04), lineWidth: 1)
              )
              .shadow(color: .black.opacity(0.2), radius: 10, x: 0, y: 6)
            .cornerRadius(20)
            .padding()
        }
    }
}

