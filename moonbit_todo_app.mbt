///|
struct TodoItem {
  id : String
  description : String
  completed : Bool
} derive(Show)

///|
let file_path = "todo_list.json"

///|
fn json_to_tasks(json : Json) -> Array[TodoItem] {
  // JSON が配列であることを確認
  guard json is Array(items)
  let tasks = []
  // 各アイテムを TodoItem に変換
  for item in items {
    if item
      is {
        "id": String(id),
        "description": String(description),
        "completed": completed,
        ..
      } {
      // completed を Bool に変換
      let completed_bool = match completed {
        True => true
        False => false
        _ => false
      }
      tasks.push({ id, description, completed: completed_bool })
    }
  }
  tasks
}

///|
fn tasks_to_json(tasks : Array[TodoItem]) -> String {
  let items = []
  for task in tasks {
    items.push(
      "  {\n    \"id\": \"\{task.id}\",\n    \"description\": \"\{task.description}\",\n    \"completed\": \{task.completed}\n  }",
    )
  }
  "[\n" + items.join(",\n") + "\n]"
}

///|
pub fn add_task(description : String) -> Result[String, String] {
  // 既存のタスクを読み込むか、新しいリストを作成
  let tasks = try {
    let content = @fs.read_file_to_string(file_path)
    let json = @json.parse(content)
    json_to_tasks(json)
  } catch {
    _ => []
  }

  // 新しいタスクを作成
  let new_id = (tasks.length() + 1).to_string()
  let new_task = { id: new_id, description, completed: false }

  // タスクを追加
  tasks.push(new_task)

  // JSON に変換してファイルに書き込む
  let json_content = tasks_to_json(tasks)
  try {
    @fs.write_string_to_file(file_path, json_content)
    Ok("Added TODO: \{description}")
  } catch {
    _ => Err("Failed to write TODO file.")
  }
}

///|
pub fn list_tasks() -> Result[String, String] {
  let tasks = try {
    let content = @fs.read_file_to_string(file_path)
    let json = @json.parse(content)
    json_to_tasks(json)
  } catch {
    _ => []
  }
  if tasks.length() == 0 {
    return Ok("No tasks found.")
  }
  let lines = []
  for task in tasks {
    let status = if task.completed { "[✓]" } else { "[ ]" }
    lines.push("\{status} \{task.id}. \{task.description}")
  }
  Ok(lines.join("\n"))
}

///|
pub fn complete_task(task_id : String) -> Result[String, String] {
  // 既存のタスクを読み込む
  let tasks = try {
    let content = @fs.read_file_to_string(file_path)
    let json = @json.parse(content)
    json_to_tasks(json)
  } catch {
    _ => []
  }

  // タスクが存在するかチェック
  if not(tasks.any(fn(task) { task.id == task_id })) {
    return Err("Error: Task ID \{task_id} not found.")
  }

  // map を使ってタスクを変換
  let updated_tasks = tasks.map(fn(task) {
    if task.id == task_id {
      { id: task.id, description: task.description, completed: true }
    } else {
      task
    }
  })

  // JSON に変換してファイルに書き込む
  let json_content = tasks_to_json(updated_tasks)
  try {
    @fs.write_string_to_file(file_path, json_content)
    Ok("Task \{task_id} marked as completed")
  } catch {
    _ => Err("Error: Failed to write to file")
  }
}
