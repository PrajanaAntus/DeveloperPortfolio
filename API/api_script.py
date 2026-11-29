import requests
import json

url = "https://jsonplaceholder.typicode.com/posts/1"

try:
    response = requests.get(url, timeout=15)

    print("Status Code:", response.status_code)

    response.raise_for_status()

    data = response.json()

    print("\nAPI Response:")
    print(json.dumps(data, indent=4))

    with open("api_response.json", "w") as file:
        json.dump(data, file, indent=4)

    print("\nResponse saved successfully!")

except requests.exceptions.RequestException as error:
    print("API Error:", error)
