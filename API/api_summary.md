\# API Interaction Summary



\## 1. What is a REST API?



A REST API is a way for different software applications to communicate with each other over the internet using HTTP methods such as GET, POST, PUT, and DELETE. It allows applications to request, send, and exchange data in a structured format, commonly JSON.



\## 2. HTTP Status Codes



\- \*\*200 OK:\*\* This status code means that the request was successful and the server returned the requested data.

\- \*\*404 Not Found:\*\* This status code means that the requested resource or URL could not be found on the server.



\## 3. JSON Data Extraction Using jq



I used the following jq command to extract selected information from my GitHub profile:



```bash

cat API/github\_profile.json | jq '{name:.name, repos:.public\_repos, followers:.followers, joined:.created\_at}'

```



Explanation:



\- `.name` extracts my GitHub display name.

\- `.public\_repos` extracts the number of public repositories.

\- `.followers` extracts the number of followers.

\- `.created\_at` extracts the date when my GitHub account was created.



I also used the following command to count the number of posts retrieved from JSONPlaceholder:



```bash

cat API/sample\_posts.json | jq length

```



The command returns the total number of posts in the JSON array.



\## 4. APIs Used



1\. GitHub REST API: https://api.github.com/users/PrajanaAntus

2\. JSONPlaceholder API: https://jsonplaceholder.typicode.com/posts



\## 5. Conclusion



Through this activity, I learned how to fetch data from REST APIs using curl, save API responses in JSON files, and extract useful information using jq.

