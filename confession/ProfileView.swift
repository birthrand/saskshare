import SwiftUI

struct ProfileView: View {
    @State private var user = User.mockUser
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Profile header
                    VStack(spacing: 16) {
                        Circle()
                            .fill(Color.blue.opacity(0.2))
                            .frame(width: 80, height: 80)
                            .overlay(
                                Text(user.name.prefix(1))
                                    .font(.largeTitle)
                                    .fontWeight(.medium)
                                    .foregroundColor(.blue)
                            )
                        
                        VStack(spacing: 4) {
                            Text(user.name)
                                .font(.title2)
                                .fontWeight(.semibold)
                            
                            Text("Member since \(user.memberSince.formatted(.dateTime.year()))")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                            
                            HStack(spacing: 16) {
                                VStack(spacing: 4) {
                                    HStack(spacing: 4) {
                                        Image(systemName: "star.fill")
                                            .foregroundColor(.yellow)
                                        Text(String(format: "%.1f", user.rating))
                                            .fontWeight(.medium)
                                    }
                                    .font(.subheadline)
                                    
                                    Text("Rating")
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                }
                                
                                VStack(spacing: 4) {
                                    Text("\(user.tripCount)")
                                        .font(.subheadline)
                                        .fontWeight(.medium)
                                    
                                    Text("Trips")
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                }
                            }
                        }
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color(.systemGray6))
                    )
                    
                    // Quick actions
                    VStack(spacing: 12) {
                        NavigationLink(destination: EmptyView()) {
                            ProfileActionRow(
                                icon: "car.fill",
                                title: "List Your Car",
                                subtitle: "Start earning with SaskShare",
                                iconColor: .green
                            )
                        }
                        
                        NavigationLink(destination: EmptyView()) {
                            ProfileActionRow(
                                icon: "heart.fill",
                                title: "Saved Cars",
                                subtitle: "View your favorite vehicles",
                                iconColor: .red
                            )
                        }
                        
                        NavigationLink(destination: EmptyView()) {
                            ProfileActionRow(
                                icon: "doc.text.fill",
                                title: "Driver's License",
                                subtitle: "Saskatchewan license verified",
                                iconColor: .blue
                            )
                        }
                    }
                    
                    // Settings section
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Settings")
                            .font(.headline)
                            .fontWeight(.semibold)
                            .padding(.horizontal)
                        
                        VStack(spacing: 0) {
                            NavigationLink(destination: EmptyView()) {
                                SettingsRow(icon: "person.circle", title: "Personal Information")
                            }
                            
                            Divider()
                                .padding(.leading, 50)
                            
                            NavigationLink(destination: EmptyView()) {
                                SettingsRow(icon: "creditcard", title: "Payment Methods")
                            }
                            
                            Divider()
                                .padding(.leading, 50)
                            
                            NavigationLink(destination: EmptyView()) {
                                SettingsRow(icon: "shield.checkerboard", title: "Privacy & Safety")
                            }
                            
                            Divider()
                                .padding(.leading, 50)
                            
                            NavigationLink(destination: EmptyView()) {
                                SettingsRow(icon: "bell", title: "Notifications")
                            }
                            
                            Divider()
                                .padding(.leading, 50)
                            
                            NavigationLink(destination: EmptyView()) {
                                SettingsRow(icon: "questionmark.circle", title: "Help & Support")
                            }
                        }
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color(.systemBackground))
                        )
                    }
                    
                    // Saskatchewan info section
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Saskatchewan Resources")
                            .font(.headline)
                            .fontWeight(.semibold)
                            .padding(.horizontal)
                        
                        VStack(spacing: 0) {
                            NavigationLink(destination: EmptyView()) {
                                SettingsRow(icon: "road.lanes", title: "SK Road Conditions", subtitle: "Highway Hotline")
                            }
                            
                            Divider()
                                .padding(.leading, 50)
                            
                            NavigationLink(destination: EmptyView()) {
                                SettingsRow(icon: "car.2", title: "Insurance Info", subtitle: "Saskatchewan coverage")
                            }
                            
                            Divider()
                                .padding(.leading, 50)
                            
                            NavigationLink(destination: EmptyView()) {
                                SettingsRow(icon: "map", title: "Winter Driving Tips", subtitle: "Prairie safety guide")
                            }
                        }
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color(.systemBackground))
                        )
                    }
                    
                    // Sign out button
                    Button(action: {
                        // Handle sign out
                    }) {
                        Text("Sign Out")
                            .foregroundColor(.red)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.red, lineWidth: 1)
                            )
                    }
                    .padding(.top)
                }
                .padding()
            }
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

struct ProfileActionRow: View {
    let icon: String
    let title: String
    let subtitle: String
    let iconColor: Color
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .foregroundColor(iconColor)
                .font(.title2)
                .frame(width: 30)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.headline)
                    .fontWeight(.medium)
                    .foregroundColor(.primary)
                
                Text(subtitle)
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
                .font(.caption)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.systemBackground))
                .shadow(color: .black.opacity(0.05), radius: 2, x: 0, y: 1)
        )
    }
}

struct SettingsRow: View {
    let icon: String
    let title: String
    var subtitle: String? = nil
    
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
                    .foregroundColor(.primary)
                
                if let subtitle = subtitle {
                    Text(subtitle)
                        .font(.caption)
                        .foregroundColor(.gray)
                }
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
                .font(.caption2)
        }
        .padding()
        .contentShape(Rectangle())
    }
}

// MARK: - Data Models
struct User {
    let id: String
    let name: String
    let email: String
    let memberSince: Date
    let rating: Double
    let tripCount: Int
    let isHost: Bool
    
    static let mockUser = User(
        id: "1",
        name: "Alex Thompson",
        email: "alex.thompson@email.com",
        memberSince: Calendar.current.date(byAdding: .year, value: -2, to: Date()) ?? Date(),
        rating: 4.9,
        tripCount: 23,
        isHost: true
    )
}

#Preview {
    ProfileView()
} 