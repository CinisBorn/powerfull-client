$body = @{
    email = $args[0]
    password = $args[1]
} | ConvertTo-Json

$response = Invoke-RestMethod `
    -Method POST `
    -Uri "http://localhost:3000/auth/register" `
    -Headers @{ "Content-Type" = "application/json" } `
    -Body $body 
    
$token = $response.token
$env:jwt = $token