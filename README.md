# PlanAI

This repository contains a minimal Swift prototype for planning daily routines. It schedules a list of tasks sequentially and outputs the plan as JSON that could be consumed by an iOS app.

## Running

```bash
swift run
```

The command prints a schedule similar to:

```json
{
  "schedule" : [
    { "title": "Morning Workout", "start": "2024-01-01T09:00:00Z", "end": "2024-01-01T09:30:00Z", "notification": "Time for Morning Workout" }
  ]
}
```

## Next steps

- Replace the static tasks with Gemini-powered AI planning.
- Integrate the scheduling logic into an iOS application with SwiftUI and animations.
- Use the JSON output to drive notifications and UI components.
