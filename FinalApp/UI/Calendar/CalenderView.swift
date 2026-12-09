import SwiftUI

struct CalenderView: View {
    @StateObject var vm: CalendarVM = CalendarVM()
    @Environment(CtdViewmodel.self) var appVm: CtdViewmodel
    @Environment(AppTheme.self) private var theme: AppTheme
    @State var selectedDate: Date = .now
    
    
    let dows = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"]
    
    init() {
        InitNavTitle()
    }
    
    var body: some View {
        ZStack {
            theme.backgroundGradient.ignoresSafeArea()
            GeometryReader { gp in
                VStack {
                    Text("My Calendar")
                    ZStack(alignment: .top) {
                        RoundedRectangle(cornerRadius: 20)
                            .frame(height: gp.size.height / 2.5)
                            .padding()
                            .foregroundStyle(theme.cardBackground)
                            .shadow(radius: 2)
                        VStack {
                            HStack {
                                Button {
                                    vm.prevMonth()
                                    selectedDate = vm.month
                                } label: {
                                    Text("<")
                                }
                                Text(vm.month, format: .dateTime.month().year())
                                Button {
                                    vm.nextMonth()
                                    selectedDate = vm.month
                                } label: {
                                    Text(">")
                                }
                            }.fixedSize().font(.system(size: 30))
                            HStack {
                                ForEach(dows, id: \.self) { dow in
                                    Text(dow).bold().frame(width: gp.size.width / 9)
                                }
                            }
                            let daysOfMonth = Calendar.current.range(of: .day, in: .month, for: vm.month)!
                            let dc = Calendar.current.dateComponents([.weekday, .day], from: vm.month)
                            var dowCounter = 2-dc.weekday!
                            ForEach(0 ..< 6) { _ in
                                HStack {
                                    ForEach(0 ..< 7) { _ in
                                        if(daysOfMonth.contains(dowCounter)) {
                                            let date = Calendar.current.date(byAdding: .day, value: dowCounter-1, to: vm.month)!
                                            CalendarDay(day: dowCounter, dayType: vm.plannedDates.first {pd in pd.day == date} != nil ? .Date : nil)
                                                .frame(width: gp.size.width / 9, height: gp.size.height / 3 / 7.5)
                                                .onTapGesture {
                                                    selectedDate = date
                                                }
                                        } else {
                                            Rectangle().foregroundStyle(.clear).frame(width: gp.size.width / 9, height: gp.size.height / 3 / 7.5)
                                        }
                                        let _ = dowCounter += 1
                                    }
                                }
                            }
                        }.padding([.top])
                    }
                    HStack {
                        if(vm.plannedDates.first {pd in pd.day == selectedDate} == nil) {
                            Text("Date Ideas For")
                            Text(selectedDate, format: .dateTime.month().year().day())
                        } else {
                            Text("Date Planned For")
                            Text(selectedDate, format: .dateTime.month().year().day())
                        }
                        Spacer()
//                        Button {
//                            //TODO
//                        } label: {
//                            ZStack {
//                                Capsule(style: .circular)
//                                    .rotation(.degrees(0))
//                                    .stroke(style: StrokeStyle(lineWidth:2))
//                                    .foregroundStyle(.gray)
//                                Text("Filter").foregroundStyle(.black)
//                                    .padding([.leading, .trailing])
//                            }.fixedSize()
//                        }
                    }.padding()
                    let i = vm.plannedDates.first {pd in pd.day == selectedDate}
                    if(i == nil) {
                        ScrollView {
                            LazyVStack(alignment: .leading) {
                                ForEach(appVm.generatedIdeas, id: \.self) { idk in
                                    HStack {
                                        DateIdeaView(idea: idk)
                                        Spacer()
                                        Button {
                                            vm.planDate(selectedDate, idk, appVm.account!)
                                        } label: {
                                            Text("Plan").padding([.leading])
                                        }
                                    }
                                }
                            }.padding()
                        }
                    } else {
                        DateIdeaView(idea: i!.info)
                    }
                }
            }
        }.onAppear {
            selectedDate = vm.month
        }.foregroundStyle(.white)
    }
}

#Preview {
    @Previewable @State var appvm = CtdViewmodel()
    CalenderView().environment(appvm).environment(AppTheme())
}
