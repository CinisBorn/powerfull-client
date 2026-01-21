$body = @{
    email = $args[0]
    password = $args[1]
} | ConvertTo-Json

Invoke-RestMethod `
    -Method POST `
    -Uri "http://localhost:3000/auth/login" `
    -Headers @{"Content-Type" = "application/json"} `
    -Body $body 
    