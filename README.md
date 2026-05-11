# Exercise 3.2 — Lambda Currency Converter 

[PR #1 — ci: Terraform CI pipeline](https://github.com/JAL0NS0/oyd-exercise-3-2/pull/1)

## Evidence

**Lambda Function Details:**

aws lambda get-function \
--function-name exercise-lambda-dev \
--query '{FunctionArn:Configuration.FunctionArn,State:Configuration.State,Arch:Configuration.Architectures}'

```text
{
    "FunctionArn": "arn:aws:lambda:us-west-2:640168441465:function:exercise-lambda-dev",
    "State": "Active",
    "Arch": [
        "arm64"
    ]
}
```

**GET /rates Output:**

curl ${INVOKE_URL}/rates

```bash
{"rates":{"USD":1,"EUR":0.92,"GBP":0.79,"JPY":149.5,"GTQ":7.78}}
```

**POST /convert Output:**

curl -X POST ${INVOKE_URL}/convert \
 -H 'Content-Type: application/json' \
 -d '{"from":"USD","to":"GTQ","amount":100}'

```bash
{"from":"USD","to":"GTQ","amount":100,"result":778}
```