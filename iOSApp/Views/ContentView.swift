import SwiftUI
import PlanAICore

struct ContentView: View {
    @EnvironmentObject private var viewModel: ScheduleViewModel

    var body: some View {
        NavigationView {
            List(viewModel.items) { item in
                VStack(alignment: .leading) {
                    Text(item.title)
                        .font(.headline)
                    Text("\(item.start, style: .time) - \(item.end, style: .time)")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }
            .navigationTitle("PlanAI")
            .task {
                await viewModel.generateSampleSchedule()
            }
        }
    }
}

#Preview {
    ContentView().environmentObject(ScheduleViewModel())
}
