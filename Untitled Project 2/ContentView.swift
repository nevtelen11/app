import SwiftUI

struct ContentView: View {
    @State private var taskCount: Int =   0
    @State private var tasks: [Task] = [
        Task(title: "egy", isCompleted: true),
        Task(title: "kutya", isCompleted: true),
        Task(title: "geci"),
    ]
    @State private var newTaskTitle = ""
    var body: some View {
        VStack {
            
            Text("nagy a faszom")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding(.bottom)
            
            HStack{
                TextField("uj fasz", text: $newTaskTitle)
                    .textFieldStyle(.roundedBorder)
                Button("Add") {
                    addTask()
                }
                .buttonStyle(.borderedProminent)
                .disabled(newTaskTitle.isEmpty)
            }
            
            List{
                ForEach(tasks) {task in
                    HStack{
                        Text(task.title)
                            .strikethrough()
                        Image(systemName: task.isCompleted ? "checkmark.seal.fill" : "nosign")
                    }
                    .onTapGesture {
                        toggleTask(task)
                    }
                    
                }
            }
        }
        .padding()
    }
    private func addTask() {
        let newTask = Task(title: newTaskTitle)
        tasks.append(newTask)
        newTaskTitle = ""
    }
    private func toggleTask(_ task: Task) {
        if let index = tasks.firstIndex(where: { $0.id == task.id}) {
            tasks[index].isCompleted.toggle()
        }
    }
}

#Preview {
    ContentView()
}
