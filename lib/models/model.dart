class TimeEntry {
  final String id;
  final Project project;
  final Task task;
  final double duration;
  final DateTime date;
  String? notes;

  TimeEntry({ required this.id,
              required this.project, 
            required this.task, 
            required this.date,
            required this.duration,
            this.notes,
            });

  factory TimeEntry.fromJson(Map<String, dynamic> json) {
    return TimeEntry( id: json["id"],
                      project: Project.fromJson(json: json["project"]), 
                      task: Task.fromJson(json: json["task"]), 
                      date: DateTime.parse(json["date"]),
                      duration: json["duration"],
                      notes: json["notes"],
                   );
  }

  Map<String,dynamic> toJson() {
    return ({
      "id": id,
      "project": project.toJson(),
      "task": task.toJson(),
      "date": date,
      "duration": duration,
      "notes": notes
    });
  }

}

class Project {
  final String id;
  final String name;

  Project({required this.id, required this.name});

  factory Project.fromJson({required Map<String,dynamic> json}){
    return Project(name:json["name"],
                    id: json["id"]);
  }

  Map<String,dynamic> toJson() {
    return({"name": name, 
            "id": id});
  }
}


class Task {
  final String id;
  final String name;

  Task({required this.id, required this.name});

  factory Task.fromJson({required Map<String,dynamic> json}){
    return Task(id: json["id"], 
                name:json["name"]);
  }

  Map<String,dynamic> toJson() {
    return({"id": id, 
            "name": name});
  }
}