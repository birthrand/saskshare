import SwiftUI

struct BookingConfirmationView: View {
    let car: Car
    let bookingDetails: BookingDetails
    
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Success header
                    VStack(spacing: 16) {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(.green)
                            .font(.system(size: 60))
                        
                        Text(car.isInstantBook ? "Booking Confirmed!" : "Request Sent!")
                            .font(.title)
                            .fontWeight(.bold)
                        
                        Text(car.isInstantBook ? 
                             "Your car is reserved and ready to go!" : 
                             "Your booking request has been sent to the host.")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                    }
                    .padding()
                    
                    // Booking details card
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Booking Details")
                            .font(.headline)
                            .fontWeight(.semibold)
                        
                        HStack(spacing: 12) {
                            AsyncImage(url: URL(string: car.imageURL)) { image in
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
                                Text(car.name)
                                    .font(.headline)
                                    .fontWeight(.medium)
                                
                                Text("\(car.year) • \(car.category)")
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                                
                                Label(car.location, systemImage: "location.fill")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                            
                            Spacer()
                            
                            VStack(alignment: .trailing, spacing: 4) {
                                Text("$\(bookingDetails.cost.total)")
                                    .font(.subheadline)
                                    .fontWeight(.semibold)
                                    .foregroundColor(.blue)
                                
                                Text("Total")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                        }
                        
                        Divider()
                        
                        // Trip dates
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Start")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                                Text(bookingDetails.startDate.formatted(date: .complete, time: .omitted))
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                            }
                            
                            Spacer()
                            
                            VStack(alignment: .trailing, spacing: 4) {
                                Text("End")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                                Text(bookingDetails.endDate.formatted(date: .complete, time: .omitted))
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                            }
                        }
                        
                        Divider()
                        
                        // Booking ID
                        HStack {
                            Text("Booking ID")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                            
                            Spacer()
                            
                            Text(bookingDetails.bookingId)
                                .font(.subheadline)
                                .fontWeight(.medium)
                                .foregroundColor(.blue)
                        }
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(.systemBackground))
                            .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)
                    )
                    .padding(.horizontal)
                    
                    // Host information
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Your Host")
                            .font(.headline)
                            .fontWeight(.semibold)
                        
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
                                Text(car.hostName)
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
                                }
                            }
                            
                            Spacer()
                            
                            Button("Message") {
                                // Navigate to chat
                                dismiss()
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
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(.systemBackground))
                            .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)
                    )
                    .padding(.horizontal)
                    
                    // Next steps
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Next Steps")
                            .font(.headline)
                            .fontWeight(.semibold)
                        
                        if car.isInstantBook {
                            VStack(spacing: 12) {
                                NextStepRow(
                                    icon: "message.fill",
                                    title: "Contact your host",
                                    subtitle: "Coordinate pickup details and location"
                                )
                                
                                NextStepRow(
                                    icon: "location.fill",
                                    title: "Pickup location",
                                    subtitle: car.pickupLocation
                                )
                                
                                NextStepRow(
                                    icon: "key.fill",
                                    title: "Get the keys",
                                    subtitle: "Follow host instructions for key exchange"
                                )
                                
                                NextStepRow(
                                    icon: "car.fill",
                                    title: "Start your trip",
                                    subtitle: "Inspect the car and hit the road!"
                                )
                            }
                        } else {
                            VStack(spacing: 12) {
                                NextStepRow(
                                    icon: "clock.fill",
                                    title: "Wait for approval",
                                    subtitle: "Host typically responds within 6 hours"
                                )
                                
                                NextStepRow(
                                    icon: "bell.fill",
                                    title: "Get notified",
                                    subtitle: "We'll send you updates on your request"
                                )
                                
                                NextStepRow(
                                    icon: "message.fill",
                                    title: "Message available",
                                    subtitle: "You can message the host anytime"
                                )
                            }
                        }
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(.systemGray6))
                    )
                    .padding(.horizontal)
                    
                    // Action buttons
                    VStack(spacing: 12) {
                        Button("View My Trips") {
                            // Navigate to trips tab
                            dismiss()
                        }
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(25)
                        
                        Button("Find More Cars") {
                            // Navigate back to explore
                            dismiss()
                        }
                        .font(.subheadline)
                        .fontWeight(.medium)
                        .foregroundColor(.blue)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 25)
                                .stroke(Color.blue, lineWidth: 1)
                        )
                    }
                    .padding(.horizontal)
                    
                    Spacer(minLength: 50)
                }
            }
            .navigationTitle("Booking Confirmed")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                    .fontWeight(.medium)
                }
            }
        }
    }
}

struct NextStepRow: View {
    let icon: String
    let title: String
    let subtitle: String
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .foregroundColor(.blue)
                .font(.title3)
                .frame(width: 24)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.subheadline)
                    .fontWeight(.medium)
                
                Text(subtitle)
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            
            Spacer()
        }
    }
}

#Preview {
    BookingConfirmationView(
        car: Car(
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
        bookingDetails: BookingDetails(
            car: Car(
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
            startDate: Date(),
            endDate: Calendar.current.date(byAdding: .day, value: 3, to: Date()) ?? Date(),
            cost: BookingCost(basePrice: 135, serviceFee: 20, taxes: 17, total: 172),
            paymentMethod: .creditCard,
            bookingId: "SK-12345678"
        )
    )
} 