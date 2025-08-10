import SwiftUI

struct TripsView: View {
    @State private var selectedSegment = 0
    
    var body: some View {
        NavigationView {
            VStack {
                // Segmented control
                Picker("Trip Type", selection: $selectedSegment) {
                    Text("Upcoming").tag(0)
                    Text("Past").tag(1)
                }
                .pickerStyle(.segmented)
                .padding()
                
                if selectedSegment == 0 {
                    UpcomingTripsView()
                } else {
                    PastTripsView()
                }
                
                Spacer()
            }
            .navigationTitle("My Trips")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

struct UpcomingTripsView: View {
    let upcomingTrips: [Trip] = [
        Trip(
            id: "1",
            carName: "Honda Civic 2022",
            hostName: "Sarah M.",
            location: "Saskatoon, SK",
            startDate: Calendar.current.date(byAdding: .day, value: 2, to: Date()) ?? Date(),
            endDate: Calendar.current.date(byAdding: .day, value: 5, to: Date()) ?? Date(),
            totalPrice: 135,
            status: .confirmed,
            imageURL: "https://via.placeholder.com/120x80"
        )
    ]
    
    var body: some View {
        if upcomingTrips.isEmpty {
            VStack(spacing: 16) {
                Image(systemName: "car.circle")
                    .font(.system(size: 60))
                    .foregroundColor(.gray)
                
                Text("No upcoming trips")
                    .font(.title2)
                    .fontWeight(.medium)
                
                Text("Start exploring cars in Saskatchewan!")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.center)
            }
            .padding()
        } else {
            ScrollView {
                LazyVStack(spacing: 16) {
                    ForEach(upcomingTrips) { trip in
                        TripCardView(trip: trip)
                    }
                }
                .padding()
            }
        }
    }
}

struct PastTripsView: View {
    let pastTrips: [Trip] = [
        Trip(
            id: "2",
            carName: "Toyota RAV4 2023",
            hostName: "Mike T.",
            location: "Regina, SK",
            startDate: Calendar.current.date(byAdding: .day, value: -14, to: Date()) ?? Date(),
            endDate: Calendar.current.date(byAdding: .day, value: -11, to: Date()) ?? Date(),
            totalPrice: 225,
            status: .completed,
            imageURL: "https://via.placeholder.com/120x80"
        ),
        Trip(
            id: "3",
            carName: "Ford F-150 2021",
            hostName: "Dave L.",
            location: "Prince Albert, SK",
            startDate: Calendar.current.date(byAdding: .day, value: -30, to: Date()) ?? Date(),
            endDate: Calendar.current.date(byAdding: .day, value: -28, to: Date()) ?? Date(),
            totalPrice: 190,
            status: .completed,
            imageURL: "https://via.placeholder.com/120x80"
        )
    ]
    
    var body: some View {
        if pastTrips.isEmpty {
            VStack(spacing: 16) {
                Image(systemName: "clock.circle")
                    .font(.system(size: 60))
                    .foregroundColor(.gray)
                
                Text("No past trips")
                    .font(.title2)
                    .fontWeight(.medium)
                
                Text("Your completed trips will appear here")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.center)
            }
            .padding()
        } else {
            ScrollView {
                LazyVStack(spacing: 16) {
                    ForEach(pastTrips) { trip in
                        TripCardView(trip: trip)
                    }
                }
                .padding()
            }
        }
    }
}

struct TripCardView: View {
    let trip: Trip
    
    var body: some View {
        VStack(spacing: 12) {
            HStack(spacing: 12) {
                // Car image
                AsyncImage(url: URL(string: trip.imageURL)) { image in
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                } placeholder: {
                    Rectangle()
                        .fill(Color(.systemGray5))
                        .overlay(
                            Image(systemName: "car.fill")
                                .foregroundColor(.gray)
                        )
                }
                .frame(width: 80, height: 60)
                .clipped()
                .cornerRadius(8)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(trip.carName)
                        .font(.headline)
                        .fontWeight(.medium)
                    
                    Text("Host: \(trip.hostName)")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                    
                    Label(trip.location, systemImage: "location.fill")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                
                Spacer()
                
                VStack(alignment: .trailing, spacing: 4) {
                    StatusBadgeView(status: trip.status)
                    
                    Text("$\(trip.totalPrice)")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundColor(.blue)
                }
            }
            
            Divider()
            
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Start")
                        .font(.caption)
                        .foregroundColor(.gray)
                    Text(trip.startDate.formatted(date: .abbreviated, time: .shortened))
                        .font(.caption)
                        .fontWeight(.medium)
                }
                
                Spacer()
                
                Image(systemName: "arrow.right")
                    .font(.caption)
                    .foregroundColor(.gray)
                
                Spacer()
                
                VStack(alignment: .trailing, spacing: 2) {
                    Text("End")
                        .font(.caption)
                        .foregroundColor(.gray)
                    Text(trip.endDate.formatted(date: .abbreviated, time: .shortened))
                        .font(.caption)
                        .fontWeight(.medium)
                }
            }
            
            if trip.status == .confirmed {
                HStack(spacing: 12) {
                    Button("Message Host") {
                        // Navigate to chat
                    }
                    .foregroundColor(.blue)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    
                    Spacer()
                    
                    Button("View Details") {
                        // Navigate to trip details
                    }
                    .foregroundColor(.blue)
                    .font(.subheadline)
                    .fontWeight(.medium)
                }
                .padding(.top, 4)
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.systemBackground))
                .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)
        )
    }
}

struct StatusBadgeView: View {
    let status: TripStatus
    
    var body: some View {
        Text(status.displayName)
            .font(.caption)
            .fontWeight(.medium)
            .foregroundColor(status.textColor)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(
                Capsule()
                    .fill(status.backgroundColor)
            )
    }
}

// MARK: - Data Models
struct Trip: Identifiable {
    let id: String
    let carName: String
    let hostName: String
    let location: String
    let startDate: Date
    let endDate: Date
    let totalPrice: Int
    let status: TripStatus
    let imageURL: String
}

enum TripStatus {
    case confirmed
    case completed
    case cancelled
    
    var displayName: String {
        switch self {
        case .confirmed: return "Confirmed"
        case .completed: return "Completed"
        case .cancelled: return "Cancelled"
        }
    }
    
    var textColor: Color {
        switch self {
        case .confirmed: return .blue
        case .completed: return .green
        case .cancelled: return .red
        }
    }
    
    var backgroundColor: Color {
        switch self {
        case .confirmed: return .blue.opacity(0.1)
        case .completed: return .green.opacity(0.1)
        case .cancelled: return .red.opacity(0.1)
        }
    }
}

#Preview {
    TripsView()
} 