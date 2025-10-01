# Weather View State Machine

```
+-----------+   user input    +-----------+
|   Idle    | --------------> |  Loading  |
+-----------+                 +-----------+
      ^                              |
      | reset / dispose              | success
      |                              v
+-----------+   retry / refresh +-----------+
|  Error    | <---------------- |  Loaded   |
+-----------+ ----------------> +-----------+
      ^           failure              |
      |                                |
      +--------------------------------+
```

- **Idle**: Initial screen awaiting user interaction; used again after reset.
- **Loading**: Triggered when requesting the CWA forecast for a location alias.
- **Loaded**: Contains normalized `WeatherViewModelData` for rendering.
- **Error**: Categorized failure (invalid input, network, parse, not found, unknown) with retry path.

Transitions reflect future ViewModel behaviour; no networking logic is implemented yet.
