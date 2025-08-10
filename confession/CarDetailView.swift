import SwiftUI
import MapKit

struct CarDetailView: View {
    let car: Car
    @State private var selectedImageIndex = 0
    @State private var showingBookingFlow = false
    @State private var showingFullScreenImages = false
    @State private var startDate = Date()
    @State private var endDate = Calendar.current.date(byAdding: .day, value: 3, to: Date()) ?? Date()
    @Environment(\.dismiss) private var dismiss
    
    var tripDays: Int {
        Calendar.current.dateComponents([.day], from: startDate, to: endDate).day ?? 1
    }
    
    var totalPrice: Int {
        tripDays * car.pricePerDay
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                // Image gallery
                ImageGalleryView(
                    images: car.imageGallery,
                    selectedIndex: $selectedImageIndex,
                    showingFullScreen: $showingFullScreenImages
                )
                
                VStack(spacing: 20) {
                    // Car header info
                    CarHeaderView(car: car)
                    
                    // Host info
                    HostInfoView(car: car)
                    
                    // Car details and features
                    CarDetailsSection(car: car)
                    
                    // Location and pickup
                    LocationSection(car: car)
                    
                    // Pricing breakdown
                    PricingSection(car: car, tripDays: tripDays, totalPrice: totalPrice)
                    
                    // Reviews section
                    ReviewsSection(car: car)
                    
                    Spacer(minLength: 100) // Space for floating booking bar
                }
                .padding()
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: {
                    // Add to favorites
                }) {
                    Image(systemName: "heart")
                        .foregroundColor(.primary)
                }
            }
        }
        .overlay(alignment: .bottom) {
            BookingBarView(
                pricePerDay: car.pricePerDay,
                totalPrice: totalPrice,
                tripDays: tripDays,
                isInstantBook: car.isInstantBook
            ) {
                showingBookingFlow = true
            }
        }
        .sheet(isPresented: $showingBookingFlow) {
            BookingFlowView(car: car, startDate: $startDate, endDate: $endDate)
        }
        .fullScreenCover(isPresented: $showingFullScreenImages) {
            FullScreenImageGallery(images: car.imageGallery, selectedIndex: $selectedImageIndex)
        }
    }
}

struct ImageGalleryView: View {
    let images: [String]
    @Binding var selectedIndex: Int
    @Binding var showingFullScreen: Bool
    
    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            TabView(selection: $selectedIndex) {
                ForEach(0..<images.count, id: \.self) { index in
                    AsyncImage(url: URL(string: images[index])) { image in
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
                    .tag(index)
                }
            }
            .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
            .frame(height: 280)
            .onTapGesture {
                showingFullScreen = true
            }
            
            // Custom page indicator and view all button
            HStack {
                Spacer()
                
                VStack(spacing: 8) {
                    Button("View All") {
                        showingFullScreen = true
                    }
                    .font(.caption)
                    .fontWeight(.medium)
                    .foregroundColor(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(Color.black.opacity(0.6))
                    .cornerRadius(15)
                    
                    HStack(spacing: 4) {
                        ForEach(0..<images.count, id: \.self) { index in
                            Circle()
                                .fill(index == selectedIndex ? Color.white : Color.white.opacity(0.5))
                                .frame(width: 6, height: 6)
                        }
                    }
                }
            }
            .padding()
        }
    }
}

struct CarHeaderView: View {
    let car: Car
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(car.name)
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text("\(car.year) • \(car.category)")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
                
                Spacer()
                
                VStack(alignment: .trailing, spacing: 4) {
                    HStack(spacing: 4) {
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                        Text(String(format: "%.1f", car.rating))
                            .fontWeight(.medium)
                    }
                    .font(.subheadline)
                    
                    Text("(\(car.reviewCount) reviews)")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
            }
            
            HStack(spacing: 16) {
                Label(car.location, systemImage: "location.fill")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                
                if car.isInstantBook {
                    Label("Instant Book", systemImage: "bolt.fill")
                        .font(.subheadline)
                        .foregroundColor(.green)
                }
            }
        }
    }
}

struct HostInfoView: View {
    let car: Car
    
    var body: some View {
        VStack(spacing: 16) {
            Divider()
            
            HStack(spacing: 12) {
                Circle()
                    .fill(Color.blue.opacity(0.2))
                    .frame(width: 50, height: 50)
                    .overlay(
                        Text(car.hostName.prefix(1))
                            .font(.title3)
                            .fontWeight(.medium)
                            .foregroundColor(.blue)
                    )
                
                VStack(alignment: .leading, spacing: 4) {
                    Text("Hosted by \(car.hostName)")
                        .font(.headline)
                        .fontWeight(.medium)
                    
                    HStack(spacing: 16) {
                        HStack(spacing: 4) {
                            Image(systemName: "star.fill")
                                .foregroundColor(.yellow)
                            Text("4.9")
                                .fontWeight(.medium)
                        }
                        .font(.caption)
                        
                        Text("All-Star Host")
                            .font(.caption)
                            .foregroundColor(.green)
                            .fontWeight(.medium)
                        
                        Text("127 trips")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                }
                
                Spacer()
                
                Button("Message") {
                    // Navigate to chat
                }
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundColor(.blue)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.blue, lineWidth: 1)
                )
            }
        }
    }
}

struct CarDetailsSection: View {
    let car: Car
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Divider()
            
            Text("Car Details")
                .font(.headline)
                .fontWeight(.semibold)
            
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2), spacing: 16) {
                DetailItemView(icon: "speedometer", title: "Odometer", value: "\(car.odometer) km")
                DetailItemView(icon: "fuelpump.fill", title: "Fuel", value: car.fuelType)
                DetailItemView(icon: "gear.circle", title: "Transmission", value: car.transmission)
                DetailItemView(icon: "person.2.fill", title: "Seats", value: "\(car.seats)")
            }
            
            if !car.features.isEmpty {
                Text("Features")
                    .font(.headline)
                    .fontWeight(.semibold)
                    .padding(.top, 8)
                
                LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2), spacing: 12) {
                    ForEach(car.features, id: \.self) { feature in
                        HStack(spacing: 8) {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundColor(.green)
                                .font(.caption)
                            
                            Text(feature)
                                .font(.subheadline)
                            
                            Spacer()
                        }
                    }
                }
            }
        }
    }
}

struct DetailItemView: View {
    let icon: String
    let title: String
    let value: String
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .foregroundColor(.blue)
                .font(.title3)
            
            VStack(spacing: 2) {
                Text(value)
                    .font(.subheadline)
                    .fontWeight(.medium)
                
                Text(title)
                    .font(.caption)
                    .foregroundColor(.gray)
            }
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.systemGray6))
        )
    }
}

struct LocationSection: View {
    let car: Car
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Divider()
            
            Text("Pickup & Return")
                .font(.headline)
                .fontWeight(.semibold)
            
            HStack(spacing: 12) {
                Image(systemName: "location.circle.fill")
                    .foregroundColor(.blue)
                    .font(.title2)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(car.pickupLocation)
                        .font(.subheadline)
                        .fontWeight(.medium)
                    
                    Text("Meet at location • Free pickup")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                
                Spacer()
                
                Button("View Map") {
                    // Show map view
                }
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundColor(.blue)
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(.systemGray6))
            )
        }
    }
}

struct PricingSection: View {
    let car: Car
    let tripDays: Int
    let totalPrice: Int
    
    var serviceFee: Int {
        Int(Double(totalPrice) * 0.15) // 15% service fee
    }
    
    var taxes: Int {
        Int(Double(totalPrice + serviceFee) * 0.11) // 11% Saskatchewan taxes
    }
    
    var grandTotal: Int {
        totalPrice + serviceFee + taxes
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Divider()
            
            Text("Pricing")
                .font(.headline)
                .fontWeight(.semibold)
            
            VStack(spacing: 12) {
                PriceRowView(title: "$\(car.pricePerDay)/day × \(tripDays) days", amount: totalPrice)
                PriceRowView(title: "Service fee", amount: serviceFee)
                PriceRowView(title: "Taxes (SK)", amount: taxes)
                
                Divider()
                
                HStack {
                    Text("Total")
                        .font(.headline)
                        .fontWeight(.semibold)
                    
                    Spacer()
                    
                    Text("$\(grandTotal)")
                        .font(.headline)
                        .fontWeight(.semibold)
                        .foregroundColor(.blue)
                }
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(.systemGray6))
            )
        }
    }
}

struct PriceRowView: View {
    let title: String
    let amount: Int
    
    var body: some View {
        HStack {
            Text(title)
                .font(.subheadline)
            
            Spacer()
            
            Text("$\(amount)")
                .font(.subheadline)
                .fontWeight(.medium)
        }
    }
}

struct ReviewsSection: View {
    let car: Car
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Divider()
            
            HStack {
                Text("Reviews")
                    .font(.headline)
                    .fontWeight(.semibold)
                
                Spacer()
                
                Button("See All") {
                    // Navigate to all reviews
                }
                .font(.subheadline)
                .foregroundColor(.blue)
            }
            
            // Sample reviews
            VStack(spacing: 16) {
                ReviewRowView(
                    reviewerName: "Jessica K.",
                    rating: 5,
                    date: "2 weeks ago",
                    comment: "Perfect car for our Saskatchewan road trip! Clean, reliable, and great communication from the host."
                )
                
                ReviewRowView(
                    reviewerName: "Mark R.",
                    rating: 5,
                    date: "1 month ago",
                    comment: "Excellent experience. The car was exactly as described and pickup was smooth."
                )
            }
        }
    }
}

struct ReviewRowView: View {
    let reviewerName: String
    let rating: Int
    let date: String
    let comment: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Circle()
                    .fill(Color.gray.opacity(0.3))
                    .frame(width: 32, height: 32)
                    .overlay(
                        Text(reviewerName.prefix(1))
                            .font(.caption)
                            .fontWeight(.medium)
                    )
                
                VStack(alignment: .leading, spacing: 2) {
                    Text(reviewerName)
                        .font(.subheadline)
                        .fontWeight(.medium)
                    
                    HStack(spacing: 4) {
                        ForEach(0..<rating, id: \.self) { _ in
                            Image(systemName: "star.fill")
                                .foregroundColor(.yellow)
                                .font(.caption)
                        }
                        
                        Text(date)
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                }
                
                Spacer()
            }
            
            Text(comment)
                .font(.subheadline)
                .foregroundColor(.primary)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.systemGray6))
        )
    }
}

struct BookingBarView: View {
    let pricePerDay: Int
    let totalPrice: Int
    let tripDays: Int
    let isInstantBook: Bool
    let onBookTapped: () -> Void
    
    var body: some View {
        VStack(spacing: 0) {
            Rectangle()
                .fill(Color.clear)
                .frame(height: 20)
                .background(
                    LinearGradient(
                        colors: [Color.clear, Color(.systemBackground)],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
            
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("$\(totalPrice) total")
                        .font(.headline)
                        .fontWeight(.semibold)
                    
                    Text("$\(pricePerDay)/day • \(tripDays) days")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                
                Spacer()
                
                Button(action: onBookTapped) {
                    HStack {
                        if isInstantBook {
                            Image(systemName: "bolt.fill")
                        }
                        Text(isInstantBook ? "Instant Book" : "Request to Book")
                            .fontWeight(.semibold)
                    }
                    .foregroundColor(.white)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 12)
                    .background(Color.blue)
                    .cornerRadius(25)
                }
            }
            .padding()
            .background(Color(.systemBackground))
        }
    }
}

struct FullScreenImageGallery: View {
    let images: [String]
    @Binding var selectedIndex: Int
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            TabView(selection: $selectedIndex) {
                ForEach(0..<images.count, id: \.self) { index in
                    AsyncImage(url: URL(string: images[index])) { image in
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                    } placeholder: {
                        ProgressView()
                            .tint(.white)
                    }
                    .tag(index)
                }
            }
            .tabViewStyle(PageTabViewStyle())
            
            VStack {
                HStack {
                    Button("Done") {
                        dismiss()
                    }
                    .foregroundColor(.white)
                    .fontWeight(.medium)
                    
                    Spacer()
                    
                    Text("\(selectedIndex + 1) of \(images.count)")
                        .foregroundColor(.white)
                        .font(.subheadline)
                }
                .padding()
                
                Spacer()
            }
        }
    }
}

// MARK: - Extended Car Model
extension Car {
    var imageGallery: [String] {
        [
            "https://via.placeholder.com/400x300/0066CC/FFFFFF?text=Front+View",
            "https://via.placeholder.com/400x300/0066CC/FFFFFF?text=Interior",
            "https://via.placeholder.com/400x300/0066CC/FFFFFF?text=Side+View",
            "https://via.placeholder.com/400x300/0066CC/FFFFFF?text=Back+View"
        ]
    }
    
    var reviewCount: Int { 47 }
    var odometer: Int { 82500 }
    var fuelType: String { "Regular Gas" }
    var transmission: String { "Automatic" }
    var seats: Int { 5 }
    var pickupLocation: String { "Downtown \(location.components(separatedBy: ",").first ?? location)" }
}

#Preview {
    NavigationView {
        CarDetailView(car: Car(
            name: "Honda Civic",
            year: 2022,
            category: "Compact",
            imageURL: "https://via.placeholder.com/300x200",
            pricePerDay: 45,
            rating: 4.8,
            location: "Saskatoon, SK",
            isInstantBook: true,
            hostName: "Sarah M.",
            features: ["Fuel Efficient", "Bluetooth", "Backup Camera", "Heated Seats"]
        ))
    }
} 