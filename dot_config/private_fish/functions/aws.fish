# Why not an env var or ~/.aws/config: AWS CLI v2 has no setting for the device
# code flow. The default PKCE flow opens an oidc.<region>.amazonaws.com URL that
# carries no tenant, so trier cannot route it per sso-session.
function aws --wraps aws --description 'aws with device code flow as the sso login default'
    if test (count $argv) -ge 2; and test "$argv[1]" = sso; and test "$argv[2]" = login
        if not contains -- --use-device-code $argv; and not contains -- --no-browser $argv
            command aws $argv --use-device-code
            return
        end
    end
    command aws $argv
end
