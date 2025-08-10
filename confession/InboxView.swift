import SwiftUI

struct InboxView: View {
    @StateObject private var messagesViewModel = MessagesViewModel()
    
    var body: some View {
        NavigationView {
            VStack {
                if messagesViewModel.conversations.isEmpty {
                    VStack(spacing: 16) {
                        Image(systemName: "message.circle")
                            .font(.system(size: 60))
                            .foregroundColor(.gray)
                        
                        Text("No messages yet")
                            .font(.title2)
                            .fontWeight(.medium)
                        
                        Text("Messages with hosts and guests will appear here")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                    }
                    .padding()
                } else {
                    List {
                        ForEach(messagesViewModel.conversations) { conversation in
                            ConversationRowView(conversation: conversation)
                                .onTapGesture {
                                    // Navigate to chat detail
                                }
                        }
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("Messages")
            .navigationBarTitleDisplayMode(.large)
        }
        .onAppear {
            messagesViewModel.loadConversations()
        }
    }
}

struct ConversationRowView: View {
    let conversation: Conversation
    
    var body: some View {
        HStack(spacing: 12) {
            // Profile image
            Circle()
                .fill(Color.blue.opacity(0.2))
                .frame(width: 50, height: 50)
                .overlay(
                    Text(conversation.otherUserName.prefix(1))
                        .font(.title3)
                        .fontWeight(.medium)
                        .foregroundColor(.blue)
                )
            
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(conversation.otherUserName)
                        .font(.headline)
                        .fontWeight(.medium)
                    
                    Spacer()
                    
                    Text(conversation.lastMessageTime.formatted(date: .omitted, time: .shortened))
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                
                Text(conversation.carName)
                    .font(.subheadline)
                    .foregroundColor(.gray)
                
                Text(conversation.lastMessage)
                    .font(.subheadline)
                    .foregroundColor(conversation.hasUnreadMessages ? .primary : .gray)
                    .lineLimit(2)
            }
            
            if conversation.hasUnreadMessages {
                Circle()
                    .fill(Color.blue)
                    .frame(width: 8, height: 8)
            }
        }
        .padding(.vertical, 4)
    }
}

// MARK: - Data Models
struct Conversation: Identifiable {
    let id: String
    let otherUserName: String
    let carName: String
    let lastMessage: String
    let lastMessageTime: Date
    let hasUnreadMessages: Bool
}

// MARK: - ViewModel
@MainActor
class MessagesViewModel: ObservableObject {
    @Published var conversations: [Conversation] = []
    
    func loadConversations() {
        // Simulate some conversations
        conversations = [
            Conversation(
                id: "1",
                otherUserName: "Sarah M.",
                carName: "Honda Civic 2022",
                lastMessage: "Great! The keys are in the glove compartment. Have a safe trip!",
                lastMessageTime: Calendar.current.date(byAdding: .hour, value: -2, to: Date()) ?? Date(),
                hasUnreadMessages: false
            ),
            Conversation(
                id: "2",
                otherUserName: "Mike T.",
                carName: "Toyota RAV4 2023",
                lastMessage: "Hi! I'm interested in booking your car for this weekend. Is it available?",
                lastMessageTime: Calendar.current.date(byAdding: .day, value: -1, to: Date()) ?? Date(),
                hasUnreadMessages: true
            )
        ]
    }
}

#Preview {
    InboxView()
} 