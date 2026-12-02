<div align="center">

<img src="assets/healthrecall-banner.svg" alt="HealthRecall Banner" width="100%" />

<br />
<br />

<img src="assets/healthrecall-logo.svg" alt="HealthRecall Logo" width="76" height="76" />

# HealthRecall

### **Your Health. Your Memories. Your Privacy.**

A privacy-first, offline personal health memory app built with **Swift** and **SwiftUI** — designed to help you capture everyday health experiences, notice patterns over time, and recall clear details during medical visits.

<p>
  <img src="https://img.shields.io/badge/Swift-6.0-F05138?style=flat-square&logo=swift&logoColor=white" alt="Swift 6.0" />
  <img src="https://img.shields.io/badge/SwiftUI-iOS%2017.0%2B-0A84FF?style=flat-square&logo=apple&logoColor=white" alt="SwiftUI iOS 17.0+" />
  <img src="https://img.shields.io/badge/Platform-iPhone%20%26%20iPad-1D1D1F?style=flat-square&logo=apple&logoColor=white" alt="iPhone and iPad" />
  <img src="https://img.shields.io/badge/Privacy-100%25%20On--Device-34C759?style=flat-square" alt="100% On-Device Privacy" />
  <img src="https://img.shields.io/badge/Offline-Zero%20Cloud-6366F1?style=flat-square" alt="Offline Zero Cloud" />
</p>

<p>
  <a href="https://github.com/hemantshrmagithb/HealthRecall">Repository</a>
  &nbsp;·&nbsp;
  <a href="#-key-features">Features</a>
  &nbsp;·&nbsp;
  <a href="#-technical-architecture">Architecture</a>
  &nbsp;·&nbsp;
  <a href="#-privacy-philosophy">Privacy</a>
  &nbsp;·&nbsp;
  <a href="#-installation--setup">Setup</a>
</p>

</div>

---

## Why HealthRecall?

When you sit down with a doctor—or simply try to understand how you have been feeling over the past few weeks—important details are easy to forget:

- **When** a symptom first appeared and how intense it felt.
- **How** your energy or fatigue shifted throughout the day.
- **What** your sleep was like or what remedies you tried.
- **Which** everyday triggers—late sleep, skipped meals, screen time, caffeine, or overwork—preceded a change.
- **Where** you were and how you felt before and after a moment.

**HealthRecall** turns fleeting physical and emotional moments into structured, bite-sized **Health Memory Cards**. Instead of overwhelming charts or clinical jargon, it gives you a calm, human-centered space to preserve observations on your own device and revisit them whenever clarity matters most.

> **Core Philosophy:** Privacy First · Offline First · Human-Centered Design · Simplicity · Accessibility · No AI-based medical diagnosis

---

## ✨ Key Features

<table>
  <tr>
    <td width="50%" valign="top">
      <h3>🪪 Guided 6-Step Health Memory Cards</h3>
      <p>Capture a complete health moment in seconds through a structured, low-friction flow:</p>
      <ul>
        <li><strong>Feeling:</strong> Happy, Calm, Neutral, Stressed, Sad, or Energetic.</li>
        <li><strong>Intensity &amp; Body Area:</strong> Low, Medium, or High intensity across Head, Chest, Stomach, Back, Legs, or Full Body.</li>
        <li><strong>Energy &amp; Context:</strong> Energy impact (Drained, No Change, Improved) and environment (Home, College, Work, Travel).</li>
        <li><strong>Before &amp; After:</strong> Optional emotional shift tracking.</li>
        <li><strong>Triggers:</strong> Up to 3 contextual factors (Late Sleep, Skipped Meal, Screen Time, Dehydration, Overwork, Weather, Exercise, Caffeine).</li>
        <li><strong>Confidence &amp; Note:</strong> Recall clarity slider and a concise 60-character observation.</li>
      </ul>
    </td>
    <td width="50%" valign="top">
      <h3>🩺 Health Recall Mode (Doctor View)</h3>
      <p>A dedicated, factual summary view built for quick reference during medical consultations:</p>
      <ul>
        <li><strong>Most Common:</strong> Top recorded body areas, feelings, and triggers.</li>
        <li><strong>Frequency Overview:</strong> 7, 14, and 28-day observation counts, typical intensity, and activity cadence.</li>
        <li><strong>Time-of-Day Patterns:</strong> Distribution across Morning, Afternoon, Evening, and Night.</li>
        <li><strong>Recent Entries:</strong> Chronological snapshot of your latest 5 health cards.</li>
      </ul>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h3>🪞 Reflection &amp; Pattern Insights</h3>
      <p>Review your own trends without diagnostic claims:</p>
      <ul>
        <li><strong>Reflection View:</strong> Switch between 7, 14, and 30-day windows to see logged counts, typical intensity, frequency labels, and top noted triggers.</li>
        <li><strong>Weekly Reflection:</strong> A calm 7-day mood strip paired with plain-language observational summaries.</li>
      </ul>
    </td>
    <td width="50%" valign="top">
      <h3>🗂️ Split-View Timeline &amp; Filtering</h3>
      <p>Designed natively for both iPhone and iPad:</p>
      <ul>
        <li><strong>NavigationSplitView:</strong> Master-detail browsing on iPad and seamless stack navigation on iPhone.</li>
        <li><strong>Instant Filtering:</strong> Filter cards by mood chips or search across summaries, notes, and body areas.</li>
        <li><strong>Auto-Derived Tags &amp; Stickers:</strong> Automatically assigns health tags and visual stickers from your selections.</li>
      </ul>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h3>🎨 Calm Mode &amp; Dark Mode</h3>
      <p>Thoughtful visual comfort for sensitive moments:</p>
      <ul>
        <li><strong>Dark Mode:</strong> Dedicated appearance toggle persisted via <code>@AppStorage</code>.</li>
        <li><strong>Calm Mode:</strong> Gently softens screen contrast and saturation (<code>0.85</code>) at the app root for reduced visual strain.</li>
      </ul>
    </td>
    <td width="50%" valign="top">
      <h3>📤 Patient Profile &amp; Data Control</h3>
      <p>Everything stays on your device, under your control:</p>
      <ul>
        <li><strong>Patient Profile:</strong> Store name, date of birth (with age calculation), gender, blood type, and contact details locally with field validation.</li>
        <li><strong>Export Health Data:</strong> Generate and share a formatted plain-text summary using SwiftUI's native <code>ShareLink</code>.</li>
        <li><strong>Delete All Memories:</strong> Permanently clear all stored entries with confirmation.</li>
      </ul>
    </td>
  </tr>
</table>

---

## 📱 Application Screenshots

> *Screenshots will be added here after capturing builds on iPhone and iPad simulators.*

| Timeline &amp; Split View | 6-Step Memory Card Creation | Health Recall (Doctor View) | Reflection &amp; Settings |
| :---: | :---: | :---: | :---: |
| *Screenshot placeholder* | *Screenshot placeholder* | *Screenshot placeholder* | *Screenshot placeholder* |

---

## 🏗 Technical Architecture

HealthRecall is built as a **Swift Package App (`HealthRecall.swiftpm`)** using **Swift 6.0** and **SwiftUI**, targeting **iOS 17.0+** with zero external dependencies.

<div align="center">
  <img src="assets/architecture.svg" alt="HealthRecall Architecture Diagram" width="100%" />
</div>

### Key Architectural Decisions

- **Reactive State with `@Observable`:** `AppEnvironment` acts as the single source of truth for memories, patient profile, streaks, XP, and achievements, injected across the view hierarchy via SwiftUI's `.environment(...)`.
- **Feature-Oriented ViewModels:** `MemoryViewModel`, `CardCreationViewModel`, and `OnboardingViewModel` isolate UI state, filtering, and multi-step form validation from views.
- **Native Local Persistence:** Structured models (`Memory`, `UserStats`, `Achievement`) conform to `Codable` and `Sendable`, serialized to `UserDefaults.standard` via `JSONEncoder` and `JSONDecoder`. User preferences (`isDarkMode`, `isCalmMode`) use `@AppStorage`.
- **Adaptive Apple-Native UI:** Uses `NavigationSplitView`, `TabView` with `.thickMaterial` tab bar styling, and SF Symbols throughout.

### Project Structure

```text
HealthRecall.swiftpm/
├── Package.swift                  # Swift 6.0 package manifest (iOS 17.0+, iPhone & iPad)
├── App/
│   ├── HealthMemoryApp.swift      # @main entry point, Dark Mode & Calm Mode modifiers
│   └── OnboardingAssets.swift     # Onboarding visual helpers
├── Core/
│   └── AppEnvironment.swift       # @Observable global state, streaks, XP & persistence
├── DesignSystem/
│   ├── AppColors.swift            # Semantic color tokens
│   ├── AppSpacing.swift           # Layout spacing & corner radius constants
│   └── AppTypography.swift        # Typography scale
├── Features/
│   ├── Home/
│   │   ├── ViewModels/            # MemoryViewModel, CardCreationViewModel
│   │   └── Views/                 # HomeSplitView, CardCreationView, DoctorView,
│   │                              # ReflectionView, WeeklyReflectionView, ProfileView,
│   │                              # PatientProfileView, SettingsView
│   └── Onboarding/                # 4-slide onboarding flow (Models & ViewModels)
├── Models/                        # Memory, MoodType, Intensity, BodyArea, Trigger,
│                                  # EnergyImpact, MemoryEnvironment, HealthTag, UserStats, Achievement
└── Utils/
    ├── Constants.swift            # Storage keys, XP values, app metadata
    └── FlowLayout.swift           # Custom SwiftUI wrapping layout for chips & tags
```

---

## 🔐 Privacy Philosophy

HealthRecall is engineered around a strict **local-first, offline-first** model:

- **On-Device Storage Only:** All health memory cards, profile details, stats, and preferences are stored locally on your device via `UserDefaults.standard`.
- **Zero Cloud & Zero Network Calls:** The app requires no account, performs no background syncing, and contains no third-party SDKs, trackers, or analytics.
- **No AI Diagnosis:** Reflections and Doctor View summaries are purely factual aggregations (counts, averages, and time-of-day distributions) of what you recorded—never automated medical conclusions.
- **Full User Control:** You can export your memories as plain text at any time via the system share sheet or delete all stored memories directly in Settings.

---

## 💻 Installation & Setup

### Prerequisites
- **macOS** with **Xcode 15+** (or **Swift Playgrounds 4+** on Mac / iPad)
- **iOS 17.0+** Simulator or Physical Device

### Running Locally

1. **Clone the repository:**
   ```bash
   git clone https://github.com/hemantshrmagithb/HealthRecall.git
   cd HealthRecall
   ```

2. **Open the Swift Package App:**
   - **Xcode:** Open `Package.swift` (or double-click the `HealthRecall.swiftpm` folder).
   - **Swift Playgrounds:** Open the `HealthRecall.swiftpm` package directly.

3. **Build & Run:**
   - Select an **iPhone** or **iPad** destination running **iOS 17.0+**.
   - Press **`⌘R`** (or tap **Run**) to launch HealthRecall.

---

## 🗺 Roadmap

### Completed
- [x] 4-slide onboarding experience
- [x] Guided 6-step Health Memory Card creation
- [x] Adaptive `NavigationSplitView` timeline with mood filtering and search
- [x] Health Recall Mode (`DoctorView`) with 7/14/28-day frequency and time-of-day patterns
- [x] Reflection & Weekly Reflection observational views
- [x] Local Patient Profile with email and phone validation
- [x] Dark Mode and Calm Mode accessibility support
- [x] Plain-text health data export (`ShareLink`) and full memory deletion
- [x] Streaks, XP, and 6 unlockable achievements

### Planned Improvements
- [ ] **Biometric App Lock:** Gate app access using `LocalAuthentication` (Face ID / Touch ID)
- [ ] **Dedicated Medication & Remedy Tracking:** Structured fields for medications, dosages, and relief notes
- [ ] **PDF Report Export:** Formatted clinical summary PDFs alongside plain-text sharing
- [ ] **App Screenshots & Demo Media:** Visual walkthroughs in this README

### Future Possibilities
- [ ] **Offline Voice Input:** On-device dictation for hands-free memory notes
- [ ] **SwiftData / Encrypted Storage:** Migration to SwiftData with hardware-backed data protection

---

## 👨‍💻 Developer

**Hemant Sharma**  
iOS Development · Swift · SwiftUI · Software Development  
GitHub: [github.com/hemantshrmagithb](https://github.com/hemantshrmagithb)

---

## ⚠️ Disclaimer

HealthRecall is a personal health memory and reflection application designed to help users organize their own observations. **It is not a medical device and is not intended to diagnose, treat, cure, or prevent any disease or medical condition.** Always seek the advice of a qualified healthcare professional regarding any medical questions or conditions.
