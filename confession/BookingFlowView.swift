import SwiftUI

struct BookingFlowView: View {
    let car: Car
    @Binding var startDate: Date
    @Binding var endDate: Date
    
    @State private var currentStep = BookingStep.dates
    @State private var selectedPaymentMethod: PaymentMethod = .creditCard
    @State private var isProcessing = false
    @State private var showingConfirmation = false
    
    @Environment(\.dismiss) private var dismiss
    
    var tripDays: Int {
        Calendar.current.dateComponents([.day], from: startDate, to: endDate).day ?? 1
    }
    
    var totalCost: BookingCost {
        let basePrice = tripDays * car.pricePerDay
        let serviceFee = Int(Double(basePrice) * 0.15)
        let taxes = Int(Double(basePrice + serviceFee) * 0.11)
        return BookingCost(
            basePrice: basePrice,
            serviceFee: serviceFee,
            taxes: taxes,
            total: basePrice + serviceFee + taxes
        )
    }
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Progress indicator
                BookingProgressView(currentStep: currentStep)
                
                // Content based on current step
                ScrollView {
                    switch currentStep {
                    case .dates:
                        DateSelectionView(startDate: $startDate, endDate: $endDate)
                    case .payment:
                        PaymentSelectionView(selectedMethod: $selectedPaymentMethod)
                    case .verification:
                        DriverVerificationView()
                    case .review:
                        BookingReviewView(car: car, startDate: startDate, endDate: endDate, cost: totalCost)
                    }
                }
                
                // Bottom action button
                VStack(spacing: 0) {
                    Divider()
                    
                    HStack {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("$\(totalCost.total) total")
                                .font(.headline)
                                .fontWeight(.semibold)
                            
                            Text("\(tripDays) days")
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                        
                        Spacer()
                        
                        Button(action: handleNextStep) {
                            Group {
                                if isProcessing {
                                    HStack {
                                        ProgressView()
                                            .scaleEffect(0.8)
                                            .tint(.white)
                                        Text("Processing...")
                                    }
                                } else {
                                    Text(nextButtonTitle)
                                        .fontWeight(.semibold)
                                }
                            }
                            .foregroundColor(.white)
                            .frame(minWidth: 120)
                            .padding(.horizontal, 24)
                            .padding(.vertical, 12)
                            .background(Color.blue)
                            .cornerRadius(25)
                        }
                        .disabled(isProcessing || !canProceed)
                    }
                    .padding()
                }
                .background(Color(.systemBackground))
            }
            .navigationTitle(currentStep.title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                
                if currentStep != .dates {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button("Back") {
                            withAnimation {
                                currentStep = currentStep.previous
                            }
                        }
                    }
                }
            }
        }
        .sheet(isPresented: $showingConfirmation) {
            BookingConfirmationView(car: car, bookingDetails: createBookingDetails())
        }
    }
    
    private var nextButtonTitle: String {
        switch currentStep {
        case .dates: return "Continue"
        case .payment: return "Continue"
        case .verification: return "Continue"
        case .review: return car.isInstantBook ? "Book Instantly" : "Request Booking"
        }
    }
    
    private var canProceed: Bool {
        switch currentStep {
        case .dates:
            return startDate < endDate && startDate >= Date()
        case .payment:
            return true // Payment method validation would go here
        case .verification:
            return true // License verification would go here
        case .review:
            return true
        }
    }
    
    private func handleNextStep() {
        if currentStep == .review {
            // Process booking
            isProcessing = true
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                isProcessing = false
                showingConfirmation = true
            }
        } else {
            withAnimation {
                currentStep = currentStep.next
            }
        }
    }
    
    private func createBookingDetails() -> BookingDetails {
        BookingDetails(
            car: car,
            startDate: startDate,
            endDate: endDate,
            cost: totalCost,
            paymentMethod: selectedPaymentMethod,
            bookingId: "SK-\(UUID().uuidString.prefix(8))"
        )
    }
}

struct BookingProgressView: View {
    let currentStep: BookingStep
    
    var body: some View {
        HStack {
            ForEach(BookingStep.allCases, id: \.self) { step in
                HStack {
                    Circle()
                        .fill(step.rawValue <= currentStep.rawValue ? Color.blue : Color.gray.opacity(0.3))
                        .frame(width: 20, height: 20)
                        .overlay(
                            Text("\(step.rawValue)")
                                .font(.caption)
                                .fontWeight(.medium)
                                .foregroundColor(step.rawValue <= currentStep.rawValue ? .white : .gray)
                        )
                    
                    if step != BookingStep.allCases.last {
                        Rectangle()
                            .fill(step.rawValue < currentStep.rawValue ? Color.blue : Color.gray.opacity(0.3))
                            .frame(height: 2)
                            .frame(maxWidth: .infinity)
                    }
                }
            }
        }
        .padding()
        .background(Color(.systemGray6))
    }
}

struct DateSelectionView: View {
    @Binding var startDate: Date
    @Binding var endDate: Date
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("When do you need the car?")
                .font(.title2)
                .fontWeight(.semibold)
                .padding(.horizontal)
            
            VStack(spacing: 16) {
                DatePicker("Start Date", selection: $startDate, in: Date()..., displayedComponents: .date)
                    .datePickerStyle(.graphical)
                
                DatePicker("End Date", selection: $endDate, in: startDate..., displayedComponents: .date)
                    .datePickerStyle(.graphical)
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(.systemBackground))
            )
            .padding(.horizontal)
            
            // Trip summary
            VStack(alignment: .leading, spacing: 12) {
                Text("Trip Summary")
                    .font(.headline)
                    .fontWeight(.semibold)
                
                HStack {
                    VStack(alignment: .leading) {
                        Text("Start")
                            .font(.caption)
                            .foregroundColor(.gray)
                        Text(startDate.formatted(date: .complete, time: .omitted))
                            .font(.subheadline)
                            .fontWeight(.medium)
                    }
                    
                    Spacer()
                    
                    VStack(alignment: .trailing) {
                        Text("End")
                            .font(.caption)
                            .foregroundColor(.gray)
                        Text(endDate.formatted(date: .complete, time: .omitted))
                            .font(.subheadline)
                            .fontWeight(.medium)
                    }
                }
                
                let days = Calendar.current.dateComponents([.day], from: startDate, to: endDate).day ?? 0
                Text("\(days) days")
                    .font(.subheadline)
                    .foregroundColor(.blue)
                    .fontWeight(.medium)
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(.systemGray6))
            )
            .padding(.horizontal)
        }
    }
}

struct PaymentSelectionView: View {
    @Binding var selectedMethod: PaymentMethod
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("How would you like to pay?")
                .font(.title2)
                .fontWeight(.semibold)
                .padding(.horizontal)
            
            VStack(spacing: 12) {
                PaymentMethodRow(
                    method: .creditCard,
                    isSelected: selectedMethod == .creditCard
                ) {
                    selectedMethod = .creditCard
                }
                
                PaymentMethodRow(
                    method: .debitCard,
                    isSelected: selectedMethod == .debitCard
                ) {
                    selectedMethod = .debitCard
                }
                
                PaymentMethodRow(
                    method: .paypal,
                    isSelected: selectedMethod == .paypal
                ) {
                    selectedMethod = .paypal
                }
            }
            .padding(.horizontal)
            
            // Payment info
            VStack(alignment: .leading, spacing: 12) {
                Text("Payment Information")
                    .font(.headline)
                    .fontWeight(.semibold)
                
                VStack(alignment: .leading, spacing: 8) {
                    Text("• No payment until your trip is confirmed")
                    Text("• Free cancellation up to 24 hours before")
                    Text("• All payments processed securely in Canada")
                    Text("• Saskatchewan taxes included")
                }
                .font(.subheadline)
                .foregroundColor(.gray)
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(.systemGray6))
            )
            .padding(.horizontal)
        }
    }
}

struct PaymentMethodRow: View {
    let method: PaymentMethod
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 16) {
                Image(systemName: method.icon)
                    .foregroundColor(.blue)
                    .font(.title2)
                    .frame(width: 30)
                
                VStack(alignment: .leading, spacing: 2) {
                    Text(method.title)
                        .font(.subheadline)
                        .fontWeight(.medium)
                        .foregroundColor(.primary)
                    
                    Text(method.subtitle)
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                
                Spacer()
                
                Circle()
                    .stroke(Color.blue, lineWidth: 2)
                    .frame(width: 20, height: 20)
                    .overlay(
                        Circle()
                            .fill(isSelected ? Color.blue : Color.clear)
                            .frame(width: 12, height: 12)
                    )
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(.systemBackground))
                    .stroke(isSelected ? Color.blue : Color.clear, lineWidth: 2)
            )
        }
    }
}

struct DriverVerificationView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Driver Verification")
                .font(.title2)
                .fontWeight(.semibold)
                .padding(.horizontal)
            
            VStack(spacing: 16) {
                VerificationItemView(
                    icon: "doc.text.fill",
                    title: "Saskatchewan Driver's License",
                    subtitle: "Required for all drivers",
                    status: .verified
                )
                
                VerificationItemView(
                    icon: "person.circle.fill",
                    title: "Identity Verification",
                    subtitle: "Confirm your identity",
                    status: .verified
                )
                
                VerificationItemView(
                    icon: "calendar",
                    title: "Minimum Age (21)",
                    subtitle: "Saskatchewan requirement",
                    status: .verified
                )
            }
            .padding(.horizontal)
            
            // Info section
            VStack(alignment: .leading, spacing: 12) {
                Text("Saskatchewan Requirements")
                    .font(.headline)
                    .fontWeight(.semibold)
                
                VStack(alignment: .leading, spacing: 8) {
                    Text("• Must be 21+ years old")
                    Text("• Valid Saskatchewan driver's license")
                    Text("• Clean driving record")
                    Text("• No suspended licenses")
                }
                .font(.subheadline)
                .foregroundColor(.gray)
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(.systemGray6))
            )
            .padding(.horizontal)
        }
    }
}

struct VerificationItemView: View {
    let icon: String
    let title: String
    let subtitle: String
    let status: VerificationStatus
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .foregroundColor(.blue)
                .font(.title2)
                .frame(width: 30)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.subheadline)
                    .fontWeight(.medium)
                
                Text(subtitle)
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            HStack(spacing: 4) {
                Image(systemName: status.icon)
                    .foregroundColor(status.color)
                Text(status.text)
                    .font(.caption)
                    .fontWeight(.medium)
                    .foregroundColor(status.color)
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.systemBackground))
        )
    }
}

struct BookingReviewView: View {
    let car: Car
    let startDate: Date
    let endDate: Date
    let cost: BookingCost
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Review your booking")
                .font(.title2)
                .fontWeight(.semibold)
                .padding(.horizontal)
            
            // Car summary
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
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(.systemBackground))
            )
            .padding(.horizontal)
            
            // Trip dates
            VStack(alignment: .leading, spacing: 12) {
                Text("Trip Details")
                    .font(.headline)
                    .fontWeight(.semibold)
                
                HStack {
                    VStack(alignment: .leading) {
                        Text("Start")
                            .font(.caption)
                            .foregroundColor(.gray)
                        Text(startDate.formatted(date: .complete, time: .omitted))
                            .font(.subheadline)
                            .fontWeight(.medium)
                    }
                    
                    Spacer()
                    
                    VStack(alignment: .trailing) {
                        Text("End")
                            .font(.caption)
                            .foregroundColor(.gray)
                        Text(endDate.formatted(date: .complete, time: .omitted))
                            .font(.subheadline)
                            .fontWeight(.medium)
                    }
                }
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(.systemGray6))
            )
            .padding(.horizontal)
            
            // Cost breakdown
            VStack(alignment: .leading, spacing: 12) {
                Text("Cost Breakdown")
                    .font(.headline)
                    .fontWeight(.semibold)
                
                VStack(spacing: 8) {
                    CostRowView(title: "Base price", amount: cost.basePrice)
                    CostRowView(title: "Service fee", amount: cost.serviceFee)
                    CostRowView(title: "SK taxes", amount: cost.taxes)
                    
                    Divider()
                    
                    HStack {
                        Text("Total")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                        
                        Spacer()
                        
                        Text("$\(cost.total)")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .foregroundColor(.blue)
                    }
                }
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(.systemGray6))
            )
            .padding(.horizontal)
        }
    }
}

struct CostRowView: View {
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

// MARK: - Data Models
enum BookingStep: Int, CaseIterable {
    case dates = 1, payment = 2, verification = 3, review = 4
    
    var title: String {
        switch self {
        case .dates: return "Select Dates"
        case .payment: return "Payment"
        case .verification: return "Verification"
        case .review: return "Review"
        }
    }
    
    var next: BookingStep {
        BookingStep(rawValue: self.rawValue + 1) ?? self
    }
    
    var previous: BookingStep {
        BookingStep(rawValue: self.rawValue - 1) ?? self
    }
}

enum PaymentMethod: CaseIterable {
    case creditCard, debitCard, paypal
    
    var title: String {
        switch self {
        case .creditCard: return "Credit Card"
        case .debitCard: return "Debit Card"
        case .paypal: return "PayPal"
        }
    }
    
    var subtitle: String {
        switch self {
        case .creditCard: return "Visa, Mastercard, Amex"
        case .debitCard: return "Canadian debit cards"
        case .paypal: return "Secure PayPal payment"
        }
    }
    
    var icon: String {
        switch self {
        case .creditCard: return "creditcard.fill"
        case .debitCard: return "banknote.fill"
        case .paypal: return "dollarsign.circle.fill"
        }
    }
}

enum VerificationStatus {
    case verified, pending, required
    
    var icon: String {
        switch self {
        case .verified: return "checkmark.circle.fill"
        case .pending: return "clock.circle.fill"
        case .required: return "exclamationmark.circle.fill"
        }
    }
    
    var color: Color {
        switch self {
        case .verified: return .green
        case .pending: return .orange
        case .required: return .red
        }
    }
    
    var text: String {
        switch self {
        case .verified: return "Verified"
        case .pending: return "Pending"
        case .required: return "Required"
        }
    }
}

struct BookingCost {
    let basePrice: Int
    let serviceFee: Int
    let taxes: Int
    let total: Int
}

struct BookingDetails {
    let car: Car
    let startDate: Date
    let endDate: Date
    let cost: BookingCost
    let paymentMethod: PaymentMethod
    let bookingId: String
}

#Preview {
    BookingFlowView(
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
        startDate: .constant(Date()),
        endDate: .constant(Calendar.current.date(byAdding: .day, value: 3, to: Date()) ?? Date())
    )
} 