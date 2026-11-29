# CodeTrack – Progress Calculation Flowchart

```mermaid
flowchart TD
 A([Start]) --> B[/Input completed and total tasks/]
 B --> C{Is total equal to 0?}
 C -- Yes --> D[Set percentage to 0]
 C -- No --> E[Calculate completed / total * 100]
 E --> F[Round percentage]
 D --> G[/Display progress percentage/]
 F --> G
 G --> H([End])
```
