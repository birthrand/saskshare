# SaskShare 🚗

A peer-to-peer car sharing platform built specifically for Saskatchewan, Canada. Inspired by Turo, SaskShare connects car owners with travelers looking for reliable vehicles across the province.

## 🌟 Features

### For Guests (Renters)
- **Saskatchewan-Wide Coverage** - Find cars in Saskatoon, Regina, Prince Albert, and 7 other SK cities
- **Instant Book & Request Options** - Book immediately or send requests to hosts
- **Complete Car Details** - Photos, specifications, host profiles, and reviews
- **Canadian Payment Processing** - Credit/debit cards and PayPal with CAD pricing
- **Saskatchewan Tax Calculation** - Automatic 11% SK tax calculation
- **Driver Verification** - Saskatchewan driver's license verification (21+ requirement)

### For Hosts (Car Owners)
- **List Your Vehicle** - Easy car listing process with photo gallery
- **Flexible Pricing** - Set your own daily rates and availability
- **Host Dashboard** - Manage bookings, earnings, and vehicle listings
- **Secure Messaging** - Direct communication with guests
- **Insurance Protection** - Comprehensive coverage options

### Saskatchewan-Specific Features
- **Local Resources** - SK Highway Hotline integration for road conditions
- **Winter Driving Support** - Prairie-specific safety tips and guidelines
- **Insurance Compliance** - Saskatchewan vehicle equipment regulations
- **Regional Focus** - Built for Saskatchewan's unique driving conditions

## 📱 Screenshots

*Screenshots coming soon*

## 🏗 Technical Stack

- **Frontend**: SwiftUI (iOS 16.0+)
- **Architecture**: MVVM with ObservableObject
- **Navigation**: NavigationView with programmatic navigation
- **Data**: Local mock data (Firebase integration planned)
- **Maps**: MapKit integration planned
- **Payments**: Stripe/Moneris Canada integration planned

## 🚀 Installation

### Prerequisites
- Xcode 15.0+
- iOS 16.0+
- macOS 13.0+

### Setup
1. Clone the repository:
```bash
git clone https://github.com/YOUR_USERNAME/saskshare.git
cd saskshare
```

2. Open the project in Xcode:
```bash
open confession.xcodeproj
```

3. Select your target device (iPhone simulator recommended)

4. Build and run (⌘+R)

## 📂 Project Structure

```
confession/
├── confessionApp.swift          # App entry point
├── ContentView.swift            # Main tab navigation
├── ExploreView.swift           # Car search and discovery
├── CarDetailView.swift         # Detailed car information
├── BookingFlowView.swift       # 4-step booking process
├── BookingConfirmationView.swift # Booking success screen
├── TripsView.swift             # User trip management
├── InboxView.swift             # Host-guest messaging
├── ProfileView.swift           # User profile and settings
└── Assets.xcassets/            # App icons and images
```

## 🎯 Current Status

### ✅ Phase 1: Core User Journey (Complete)
- [x] Car search and discovery
- [x] Detailed car information view
- [x] Complete booking flow (dates → payment → confirmation)
- [x] Saskatchewan-specific features
- [x] Modern, authentic UI design

### 🚧 Phase 2: Enhanced Features (Planned)
- [ ] MapKit integration for car locations
- [ ] Advanced search filters
- [ ] Host car listing flow
- [ ] Real-time messaging system
- [ ] Reviews and ratings system

### 🔮 Phase 3: Production Ready (Future)
- [ ] Firebase backend integration
- [ ] Payment processing (Stripe Canada)
- [ ] User authentication
- [ ] Push notifications
- [ ] Insurance verification

## 🇨🇦 Saskatchewan Focus

This app is built specifically for Saskatchewan users with:

- **Local Cities**: Saskatoon, Regina, Prince Albert, Moose Jaw, Yorkton, Swift Current, North Battleford, Estevan, Weyburn, Lloydminster
- **Canadian Regulations**: 21+ age requirement, SK driver's license verification
- **Local Resources**: Highway condition alerts, winter driving tips
- **Prairie-Specific**: Built for Saskatchewan's unique geography and driving conditions

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Inspired by Turo's peer-to-peer car sharing model
- Built for the Saskatchewan community
- UI patterns learned from authentic GitHub repositories
- Designed with modern SwiftUI best practices

## 📞 Contact

For questions about this project or Saskatchewan car sharing:
- Email: [your-email@example.com]
- LinkedIn: [Your LinkedIn Profile]

---

**Made with ❤️ for Saskatchewan** 🌾 