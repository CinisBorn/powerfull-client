# Test the routes to login and register at same time. It will set 
# a JWT token as an environment variable.

param(
    [string]$Email,
    [string]$Secret # Password trigger a warn about SecurityString 
)

&"./src/actions/register.ps1" $Email $Secret 
&"./src/actions/login.ps1" $Email $Secret 