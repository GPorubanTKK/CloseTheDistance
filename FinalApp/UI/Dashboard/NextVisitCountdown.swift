import SwiftUI

struct NextVisitCountdownView: View {
    @Environment(AppTheme.self) private var theme: AppTheme
    @AppStorage("dashboard.nextVisit.timestamp") private var nextVisitTimestamp = 0.0
    @State private var showingDatePicker = false
    @State private var selectedDate = Calendar.current.date(byAdding: .day, value: 1, to: .now) ?? .now

    private var nextVisitDate: Date? {
        nextVisitTimestamp > 0 ? Date(timeIntervalSince1970: nextVisitTimestamp) : nil
    }

    var body: some View {
        Group {
            if let nextVisitDate {
                VStack(alignment: .leading, spacing: 12) {
                    Label("Next Visit", systemImage: "calendar")
                        .font(.headline)
                        .foregroundStyle(.white.opacity(0.85))

                    Text(nextVisitDate, format: .dateTime.weekday(.wide).month(.wide).day().year())
                        .font(.title2.bold())
                        .foregroundStyle(.white)

                    Text(countdownText(to: nextVisitDate))
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.8))

                    HStack {
                        Spacer()
                        Button("Edit") {
                            selectedDate = nextVisitDate
                            showingDatePicker = true
                        }
                        Button("Remove", role: .destructive) {
                            nextVisitTimestamp = 0
                        }
                    }
                }
                .padding(20)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(theme.cardBackground, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
                .padding(.horizontal)
            } else {
                Button {
                    selectedDate = Calendar.current.date(byAdding: .day, value: 1, to: .now) ?? .now
                    showingDatePicker = true
                } label: {
                    Label("Add Next Visit", systemImage: "calendar.badge.plus")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(16)
                        .background(theme.cardBackground, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                }
                .buttonStyle(.plain)
                .padding(.horizontal)
            }
        }
        .foregroundStyle(.white)
        .sheet(isPresented: $showingDatePicker) {
            NavigationStack {
                DatePicker("Next visit", selection: $selectedDate, in: Date()..., displayedComponents: .date)
                    .datePickerStyle(.graphical)
                    .padding()
                    .navigationTitle("Next Visit")
                    .navigationBarTitleDisplayMode(.inline)
                    .toolbar {
                        ToolbarItem(placement: .cancellationAction) {
                            Button("Cancel") {
                                showingDatePicker = false
                            }
                        }
                        ToolbarItem(placement: .confirmationAction) {
                            Button("Save") {
                                nextVisitTimestamp = selectedDate.timeIntervalSince1970
                                showingDatePicker = false
                            }
                        }
                    }
            }
            .foregroundStyle(.white)
            .tint(.white)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .preferredColorScheme(.dark)
            .presentationDetents([.medium, .large])
            .presentationBackground(theme.backgroundGradient)
        }
    }

    private func countdownText(to date: Date) -> String {
        let days = Calendar.current.dateComponents(
            [.day],
            from: Calendar.current.startOfDay(for: .now),
            to: Calendar.current.startOfDay(for: date)
        ).day ?? 0
        if days == 0 { return "Today" }
        return days == 1 ? "1 day to go" : "\(days) days to go"
    }
        
}


