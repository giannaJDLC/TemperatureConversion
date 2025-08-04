import SwiftUI

enum TemperatureUnit: CaseIterable {
    case fahrenheit
    case celsius
    case kelvin
}

struct ContentView: View {
    @State private var fahrenheitTemp: Double = 0.0
    @State private var celsiusTemp: Double = 0.0
    @State private var kelvinTemp: Double = 0.0
    
    private let formatter: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.minimumFractionDigits = 2
        formatter.maximumFractionDigits = 2
        return formatter
    }()
    
    var body: some View {
        NavigationStack {
            Form {
                ForEach(TemperatureUnit.allCases, id: \.self) { tempUnit in
                    let tempUnitString = String(describing: tempUnit)
                    Section(tempUnitString.capitalized) {
                        switch tempUnit {
                        case .fahrenheit:
                            TextField("Fahrenheit", text: binding(for: .fahrenheit))
                                .keyboardType(.decimalPad)
                        case .celsius:
                            TextField("Celsius", text: binding(for: .celsius))
                                .keyboardType(.decimalPad)
                        case .kelvin:
                            TextField("Kelvin", text: binding(for: .kelvin))
                                .keyboardType(.decimalPad)
                        }
                    }
                }
            }.navigationTitle("Temperatures FCK")
        }
    }
    
    private func binding(for unit: TemperatureUnit) -> Binding<String> {
        Binding(
            get: {
                switch unit {
                case .fahrenheit:
                    return self.formatter.string(from: NSNumber(value: self.fahrenheitTemp)) ?? ""
                case .celsius:
                    return self.formatter.string(from: NSNumber(value: self.celsiusTemp)) ?? ""
                case .kelvin:
                    return self.formatter.string(from: NSNumber(value: self.kelvinTemp)) ?? ""
                }
            },
            set: { newValue in
                guard let number = self.formatter.number(from: newValue)?.doubleValue else { return }
                
                switch unit {
                case .fahrenheit:
                    self.fahrenheitTemp = number
                    convertTemperature(temp: number, convertFrom: .fahrenheit)
                case .celsius:
                    self.celsiusTemp = number
                    convertTemperature(temp: number, convertFrom: .celsius)
                case .kelvin:
                    self.kelvinTemp = number
                    convertTemperature(temp: number, convertFrom: .kelvin)
                }
            }
        )
    }
    
    private func convertTemperature(temp: Double, convertFrom: TemperatureUnit) {
        let inputMeasurement: Measurement<UnitTemperature>
        
        switch convertFrom {
        case .fahrenheit:
            inputMeasurement = Measurement(value: temp, unit: .fahrenheit)
            self.celsiusTemp = inputMeasurement.converted(to: .celsius).value
            self.kelvinTemp = inputMeasurement.converted(to: .kelvin).value
        case .celsius:
            inputMeasurement = Measurement(value: temp, unit: .celsius)
            self.fahrenheitTemp = inputMeasurement.converted(to: .fahrenheit).value
            self.kelvinTemp = inputMeasurement.converted(to: .kelvin).value
        case .kelvin:
            inputMeasurement = Measurement(value: temp, unit: .kelvin)
            self.fahrenheitTemp = inputMeasurement.converted(to: .fahrenheit).value
            self.celsiusTemp = inputMeasurement.converted(to: .celsius).value
        }
    }
}
