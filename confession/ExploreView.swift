import SwiftUI
import MapKit

struct ExploreView: View {
    @State private var searchText = ""
    @State private var selectedLocation = "Saskatoon, SK"
    @State private var startDate = Date()
    @State private var endDate = Calendar.current.date(byAdding: .day, value: 3, to: Date()) ?? Date()
    @State private var showingDatePicker = false
    @StateObject private var carsViewModel = CarsViewModel()
    
    let saskatchewanCities = [
        "Saskatoon, SK", "Regina, SK", "Prince Albert, SK", "Moose Jaw, SK",
        "Yorkton, SK", "Swift Current, SK", "North Battleford, SK", "Estevan, SK",
        "Weyburn, SK", "Lloydminster, SK"
    ]
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Header with logo
                HStack {
                    Text("SaskShare")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.blue)
                    
                    Spacer()
                    
                    Button(action: {}) {
                        Image(systemName: "bell")
                            .font(.title2)
                            .foregroundColor(.primary)
                    }
                }
                .padding(.horizontal)
                .padding(.top, 8)
                
                // Search section
                VStack(spacing: 16) {
                    // Location picker
                    HStack {
                        Image(systemName: "location.fill")
                            .foregroundColor(.blue)
                        
                        Menu {
                            ForEach(saskatchewanCities, id: \.self) { city in
                                Button(city) {
                                    selectedLocation = city
                                }
                            }
                        } label: {
                            HStack {
                                Text(selectedLocation)
                                    .foregroundColor(.primary)
                                Spacer()
                                Image(systemName: "chevron.down")
                                    .foregroundColor(.gray)
                                    .font(.caption)
                            }
                        }
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(.systemGray6))
                    )
                    
                    // Date selection
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Start")
                                .font(.caption)
                                .foregroundColor(.gray)
                            Text(startDate.formatted(date: .abbreviated, time: .omitted))
                                .font(.subheadline)
                                .fontWeight(.medium)
                        }
                        
                        Spacer()
                        
                        Image(systemName: "arrow.right")
                            .foregroundColor(.gray)
                        
                        Spacer()
                        
                        VStack(alignment: .trailing, spacing: 4) {
                            Text("End")
                                .font(.caption)
                                .foregroundColor(.gray)
                            Text(endDate.formatted(date: .abbreviated, time: .omitted))
                                .font(.subheadline)
                                .fontWeight(.medium)
                        }
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(.systemGray6))
                    )
                    .onTapGesture {
                        showingDatePicker = true
                    }
                    
                    // Search button
                    Button(action: {
                        carsViewModel.searchCars(in: selectedLocation, from: startDate, to: endDate)
                    }) {
                        HStack {
                            Image(systemName: "magnifyingglass")
                            Text("Search Cars")
                                .fontWeight(.semibold)
                        }
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(12)
                    }
                }
                .padding()
                .background(Color(.systemBackground))
                
                // Car listings
                if carsViewModel.isLoading {
                    VStack {
                        Spacer()
                        ProgressView("Finding available cars...")
                        Spacer()
                    }
                } else {
                    ScrollView {
                        LazyVStack(spacing: 16) {
                            ForEach(carsViewModel.availableCars) { car in
                                NavigationLink(destination: CarDetailView(car: car)) {
                                    CarCardView(car: car)
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                        }
                        .padding()
                    }
                }
                
                Spacer()
            }
            .navigationBarHidden(true)
        }
        .sheet(isPresented: $showingDatePicker) {
            DatePickerView(startDate: $startDate, endDate: $endDate)
        }
        .onAppear {
            carsViewModel.loadFeaturedCars()
        }
    }
}

struct CarCardView: View {
    let car: Car
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Car image
            AsyncImage(url: URL(string: car.imageURL)) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            } placeholder: {
                Rectangle()
                    .fill(Color(.systemGray5))
                    .overlay(
                        Image(systemName: "car.fill")
                            .font(.title)
                            .foregroundColor(.gray)
                    )
            }
            .frame(height: 180)
            .clipped()
            .cornerRadius(12)
            
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(car.name)
                            .font(.headline)
                            .fontWeight(.semibold)
                        
                        Text("\(car.year) • \(car.category)")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                    
                    Spacer()
                    
                    VStack(alignment: .trailing, spacing: 4) {
                        HStack(spacing: 4) {
                            Image(systemName: "star.fill")
                                .foregroundColor(.yellow)
                                .font(.caption)
                            Text(String(format: "%.1f", car.rating))
                                .font(.caption)
                                .fontWeight(.medium)
                        }
                        
                        Text("$\(car.pricePerDay)/day")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .foregroundColor(.blue)
                    }
                }
                
                HStack(spacing: 16) {
                    Label(car.location, systemImage: "location.fill")
                        .font(.caption)
                        .foregroundColor(.gray)
                    
                    if car.isInstantBook {
                        Label("Instant Book", systemImage: "bolt.fill")
                            .font(.caption)
                            .foregroundColor(.green)
                    }
                    
                    Spacer()
                }
            }
            .padding(.horizontal, 4)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.systemBackground))
                .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
        )
    }
}

struct DatePickerView: View {
    @Binding var startDate: Date
    @Binding var endDate: Date
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                DatePicker("Start Date", selection: $startDate, in: Date()..., displayedComponents: .date)
                    .datePickerStyle(.graphical)
                
                DatePicker("End Date", selection: $endDate, in: startDate..., displayedComponents: .date)
                    .datePickerStyle(.graphical)
                
                Spacer()
            }
            .padding()
            .navigationTitle("Select Dates")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}

// MARK: - Data Models
struct Car: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let year: Int
    let category: String
    let imageURL: String
    let pricePerDay: Int
    let rating: Double
    let location: String
    let isInstantBook: Bool
    let hostName: String
    let features: [String]
}

// MARK: - ViewModel
@MainActor
class CarsViewModel: ObservableObject {
    @Published var availableCars: [Car] = []
    @Published var isLoading = false
    
    func loadFeaturedCars() {
        availableCars = [
            Car(
                name: "Honda Civic",
                year: 2022,
                category: "Compact",
                imageURL: "https://via.placeholder.com/300x200",
                pricePerDay: 45,
                rating: 4.8,
                location: "Saskatoon, SK",
                isInstantBook: true,
                hostName: "Sarah M.",
                features: ["Fuel Efficient", "Bluetooth", "Backup Camera"]
            ),
            Car(
                name: "Toyota RAV4",
                year: 2023,
                category: "SUV",
                imageURL: "https://via.placeholder.com/300x200",
                pricePerDay: 75,
                rating: 4.9,
                location: "Regina, SK",
                isInstantBook: false,
                hostName: "Mike T.",
                features: ["AWD", "Apple CarPlay", "Heated Seats"]
            ),
            Car(
                name: "Ford F-150",
                year: 2021,
                category: "Truck",
                imageURL: "https://via.placeholder.com/300x200",
                pricePerDay: 95,
                rating: 4.7,
                location: "Prince Albert, SK",
                isInstantBook: true,
                hostName: "Dave L.",
                features: ["4WD", "Crew Cab", "Towing Package"]
            )
        ]
    }
    
    func searchCars(in location: String, from startDate: Date, to endDate: Date) {
        isLoading = true
        
        // Simulate API call
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            self.isLoading = false
            // In real app, this would filter based on location and dates
            self.loadFeaturedCars()
        }
    }
}

#Preview {
    ExploreView()
} 