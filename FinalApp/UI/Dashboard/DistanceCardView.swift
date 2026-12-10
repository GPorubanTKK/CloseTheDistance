import SwiftUI

struct DistanceCardView: View {
    @Environment(CtdViewmodel.self) var appVm: CtdViewmodel
    @Environment(AppTheme.self) private var theme: AppTheme
    // Sample data matching the screenshot
    let distance: Int = 849
    @State private var isPulsing = false
    @State private var dashPhase: CGFloat = 0

    private var distanceProgress: CGFloat {
        min(max(CGFloat(distance) / 50, 0), 1)
    }

    func getLondonTimeString() -> String {
        let formatter = DateFormatter()
        formatter.timeZone = appVm.account?.location.zone ?? TimeZone(secondsFromGMT: 0)
        formatter.dateFormat = "h:mm a" //I will add funtionality for a 24 hour clock too
        return formatter.string(from: Date())
    }
    
    var body: some View {
        // Top Status Card
        VStack(alignment: .leading, spacing: 20) {
            // Row 1: Local Time
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Label("\(0) Local Time", systemImage: "clock.fill")
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.85))
                    Text(getLondonTimeString())
                        .font(.system(size: 34, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                }
                Spacer()
            }
        }
        .padding()
        .background(theme.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .padding(.horizontal)
        
        VStack(spacing: 22) {
            // city and icons
            HStack {
                HStack(spacing: 10) {
                    AvatarBadge(initial: String((appVm.account?.name ?? "??").prefix(0)), color: theme.accentColor)
                    Text(appVm.account?.location.name ?? "??")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white)
                }
                
                Spacer()
                
                HStack(spacing: 10) {
                    Text(appVm.partner?.location.name ?? "??")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white)
                    AvatarBadge(initial: String((appVm.partner?.name ?? "??").prefix(0)), color: theme.secondaryAccentColor)
                }
            }
            
            // The endpoints close toward the heart as the distance falls to zero.
            GeometryReader { geometry in
                let centerX = geometry.size.width / 2
                let centerY = geometry.size.height / 2
                let heartDiameter: CGFloat = 28
                let endpointDiameter: CGFloat = 14
                let maxHalfSpan = (geometry.size.width - heartDiameter) / 2
                let minHalfSpan = (heartDiameter + endpointDiameter) / 2
                let halfSpan = minHalfSpan + (maxHalfSpan - minHalfSpan) * distanceProgress
                let lineLength = max(0, halfSpan - minHalfSpan)

                ZStack {
                    DashedLine()
                        .stroke(style: StrokeStyle(lineWidth: 2, dash: [5, 5], dashPhase: dashPhase))
                        .foregroundStyle(.white.opacity(0.7))
                        .frame(width: lineLength, height: 2)
                        .position(x: centerX - heartDiameter / 2 - lineLength / 2, y: centerY)
                        .opacity(distanceProgress)

                    DashedLine()
                        .stroke(style: StrokeStyle(lineWidth: 2, dash: [5, 5], dashPhase: dashPhase))
                        .foregroundStyle(.white.opacity(0.7))
                        .frame(width: lineLength, height: 2)
                        .scaleEffect(x: -1)
                        .position(x: centerX + heartDiameter / 2 + lineLength / 2, y: centerY)
                        .opacity(distanceProgress)

                    EndpointCircle()
                        .frame(width: endpointDiameter, height: endpointDiameter)
                        .position(x: centerX - halfSpan, y: centerY)
                        .opacity(distanceProgress)

                    EndpointCircle()
                        .frame(width: endpointDiameter, height: endpointDiameter)
                        .position(x: centerX + halfSpan, y: centerY)
                        .opacity(distanceProgress)

                    Image(systemName: "heart.fill")
                        .font(.system(size: 24, weight: .semibold))
                        .foregroundStyle(theme.accentColor)
                        .frame(width: heartDiameter, height: heartDiameter)
                        .scaleEffect((distanceProgress == 0 ? 1.35 : 1) * (isPulsing ? 1.1 : 0.94))
                        .position(x: centerX, y: centerY)
                }
            }
            .frame(height: 40)
            .padding(.horizontal, 10)
            .animation(.easeInOut(duration: 0.8), value: distanceProgress)
            .onAppear {
                withAnimation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true)) {
                    isPulsing = true
                }
                withAnimation(.linear(duration: 0.8).repeatForever(autoreverses: false)) {
                    dashPhase = -10
                }
            }
            
            // Bottom Section: Distance Readout and Privacy Note
            VStack(spacing: 6) {
                HStack(alignment: .firstTextBaseline, spacing: 4) {
                    Text("\(distance)")
                        .font(.system(size: 56, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                    
                    Text("mi")
                        .font(.system(size: 22, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                }
                
                Divider()
                    .background(.white.opacity(0.9))
                
            }
        }
        .padding(24)
        .background(theme.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .padding()

        NextVisitCountdownView()
    }
}


struct EndpointCircle: View {
    var body: some View {
        ZStack {
            Circle()
                .stroke(Color.white, lineWidth: 2.5)
                .frame(width: 14, height: 14)
            Circle()
                .fill(Color.white)
                .frame(width: 5, height: 5)
        }
    }
}

struct DashedLine: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: 0, y: rect.midY))
        path.addLine(to: CGPoint(x: rect.width, y: rect.midY))
        return path
    }
}

#Preview {
    @Previewable @State var vm = CtdViewmodel()
    DistanceCardView().environment(vm).environment(AppTheme())
}
