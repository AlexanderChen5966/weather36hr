# CWA 今明36小時 Forecast API Contract

## Endpoint Overview
- **Base URL**: `https://opendata.cwa.gov.tw/api/v1/rest/datastore/F-C0032-001`
- **Method**: `GET`
- **Purpose**: Fetch 36-hour weather forecasts for Taiwanese cities and counties.
- **Authentication**: Requires `Authorization` query parameter carrying the CWA API key.

## Required Query Parameters
| Name | Example | Notes |
|------|---------|-------|
| `Authorization` | `CWA-XXXXXXXX-XXXX-XXXX-XXXX-XXXXXXXXXXXX` | Required API key. |
| `locationName` | `臺北市` | Accept both 台/臺 variants after normalization in app. |

## Optional Query Parameters
| Name | Example | Notes |
|------|---------|-------|
| `elementName` | `Wx,PoP,MinT,MaxT,CI` | Filter returned weather elements. |
| `sort` | `time` | API supports ordering; default is dataset-defined. |
| `format` | `JSON` | Default `JSON`; retain for clarity if needed. |

## Response Structure (Simplified)
```
{
  "success": "true",
  "result": {
    "resource_id": "F-C0032-001",
    "fields": [ ... ]
  },
  "records": {
    "datasetDescription": "今明 36 小時天氣預報",
    "location": [
      {
        "locationName": "臺北市",
        "geocode": "10017",
        "lat": "25.0375",
        "lon": "121.5637",
        "weatherElement": [
          {
            "elementName": "Wx",
            "description": "Weather Description",
            "time": [
              {
                "startTime": "2023-12-01 12:00:00",
                "endTime": "2023-12-01 18:00:00",
                "parameter": {
                  "parameterName": "多雲時晴",
                  "parameterValue": null,
                  "parameterUnit": null
                }
              }
            ]
          }
        ]
      }
    ]
  }
}
```

## Notes
- `success` is returned as a string; treat anything other than `"true"` as failure.
- Locations are provided in Mandarin; normalize 台/臺 before query.
- Units may vary per element; `parameterUnit` can be `null`.
- Empty `location` arrays indicate no match for the provided `locationName`.

## Error Considerations
- Invalid key or missing parameters return HTTP 400/401 with an error payload.
- Network or API downtime should map to the `Network` error type in the app.
- Parsing failures (unexpected schema) should map to the `Parse` error type.
- Empty results should drive the `EmptyResult` UI state.
