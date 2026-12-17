# Print an optspec for argparse to handle cmd's options that are independent of any subcommand.
function __fish_lt_global_optspecs
    string join \n api-url= no-color verbose h/help V/version
end

function __fish_lt_needs_command
    # Figure out if the current invocation already has a command.
    set -l cmd (commandline -opc)
    set -e cmd[1]
    argparse -s (__fish_lt_global_optspecs) -- $cmd 2>/dev/null
    or return
    if set -q argv[1]
        # Also print the command, so this can be used to figure out what it is.
        echo $argv[1]
        return 1
    end
    return 0
end

function __fish_lt_using_subcommand
    set -l cmd (__fish_lt_needs_command)
    test -z "$cmd"
    and return 1
    contains -- $cmd[1] $argv
end

complete -c lt -n "__fish_lt_needs_command" -l api-url -d 'API URL override (this invocation only, not persisted)' -r
complete -c lt -n "__fish_lt_needs_command" -l no-color -d 'Disable colored output'
complete -c lt -n "__fish_lt_needs_command" -l verbose -d 'Print diagnostic logs (requests, error responses, causes) to stderr'
complete -c lt -n "__fish_lt_needs_command" -s h -l help -d 'Print help'
complete -c lt -n "__fish_lt_needs_command" -s V -l version -d 'Print version'
complete -c lt -n "__fish_lt_needs_command" -f -a "auth" -d 'Authentication commands'
complete -c lt -n "__fish_lt_needs_command" -f -a "teams" -d 'List teams'
complete -c lt -n "__fish_lt_needs_command" -f -a "projects" -d 'List projects'
complete -c lt -n "__fish_lt_needs_command" -f -a "tickets" -d 'Ticket management commands'
complete -c lt -n "__fish_lt_needs_command" -f -a "tags" -d 'Tag management commands'
complete -c lt -n "__fish_lt_needs_command" -f -a "comments" -d 'Comment management commands'
complete -c lt -n "__fish_lt_needs_command" -f -a "skills" -d 'Manage CLI skills for coding agents'
complete -c lt -n "__fish_lt_needs_command" -f -a "completions" -d 'Generate a shell completion script on stdout'
complete -c lt -n "__fish_lt_needs_command" -f -a "config" -d 'Show current configuration'
complete -c lt -n "__fish_lt_needs_command" -f -a "config:set" -d 'Set configuration value'
complete -c lt -n "__fish_lt_needs_command" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c lt -n "__fish_lt_using_subcommand auth; and not __fish_seen_subcommand_from login logout status help" -l api-url -d 'API URL override (this invocation only, not persisted)' -r
complete -c lt -n "__fish_lt_using_subcommand auth; and not __fish_seen_subcommand_from login logout status help" -l no-color -d 'Disable colored output'
complete -c lt -n "__fish_lt_using_subcommand auth; and not __fish_seen_subcommand_from login logout status help" -l verbose -d 'Print diagnostic logs (requests, error responses, causes) to stderr'
complete -c lt -n "__fish_lt_using_subcommand auth; and not __fish_seen_subcommand_from login logout status help" -s h -l help -d 'Print help'
complete -c lt -n "__fish_lt_using_subcommand auth; and not __fish_seen_subcommand_from login logout status help" -f -a "login" -d 'Login to Lazy Tracker using OAuth Device Authorization'
complete -c lt -n "__fish_lt_using_subcommand auth; and not __fish_seen_subcommand_from login logout status help" -f -a "logout" -d 'Logout from Lazy Tracker'
complete -c lt -n "__fish_lt_using_subcommand auth; and not __fish_seen_subcommand_from login logout status help" -f -a "status" -d 'Show current authentication status'
complete -c lt -n "__fish_lt_using_subcommand auth; and not __fish_seen_subcommand_from login logout status help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c lt -n "__fish_lt_using_subcommand auth; and __fish_seen_subcommand_from login" -l api-url -d 'API URL override (this invocation only, not persisted)' -r
complete -c lt -n "__fish_lt_using_subcommand auth; and __fish_seen_subcommand_from login" -s f -l force -d 'Force re-login even if already authenticated'
complete -c lt -n "__fish_lt_using_subcommand auth; and __fish_seen_subcommand_from login" -l no-color -d 'Disable colored output'
complete -c lt -n "__fish_lt_using_subcommand auth; and __fish_seen_subcommand_from login" -l verbose -d 'Print diagnostic logs (requests, error responses, causes) to stderr'
complete -c lt -n "__fish_lt_using_subcommand auth; and __fish_seen_subcommand_from login" -s h -l help -d 'Print help'
complete -c lt -n "__fish_lt_using_subcommand auth; and __fish_seen_subcommand_from logout" -l api-url -d 'API URL override (this invocation only, not persisted)' -r
complete -c lt -n "__fish_lt_using_subcommand auth; and __fish_seen_subcommand_from logout" -l revoke -d 'Revoke the access token on the server'
complete -c lt -n "__fish_lt_using_subcommand auth; and __fish_seen_subcommand_from logout" -l no-color -d 'Disable colored output'
complete -c lt -n "__fish_lt_using_subcommand auth; and __fish_seen_subcommand_from logout" -l verbose -d 'Print diagnostic logs (requests, error responses, causes) to stderr'
complete -c lt -n "__fish_lt_using_subcommand auth; and __fish_seen_subcommand_from logout" -s h -l help -d 'Print help'
complete -c lt -n "__fish_lt_using_subcommand auth; and __fish_seen_subcommand_from status" -l api-url -d 'API URL override (this invocation only, not persisted)' -r
complete -c lt -n "__fish_lt_using_subcommand auth; and __fish_seen_subcommand_from status" -l no-color -d 'Disable colored output'
complete -c lt -n "__fish_lt_using_subcommand auth; and __fish_seen_subcommand_from status" -l verbose -d 'Print diagnostic logs (requests, error responses, causes) to stderr'
complete -c lt -n "__fish_lt_using_subcommand auth; and __fish_seen_subcommand_from status" -s h -l help -d 'Print help'
complete -c lt -n "__fish_lt_using_subcommand auth; and __fish_seen_subcommand_from help" -f -a "login" -d 'Login to Lazy Tracker using OAuth Device Authorization'
complete -c lt -n "__fish_lt_using_subcommand auth; and __fish_seen_subcommand_from help" -f -a "logout" -d 'Logout from Lazy Tracker'
complete -c lt -n "__fish_lt_using_subcommand auth; and __fish_seen_subcommand_from help" -f -a "status" -d 'Show current authentication status'
complete -c lt -n "__fish_lt_using_subcommand auth; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c lt -n "__fish_lt_using_subcommand teams; and not __fish_seen_subcommand_from members help" -l api-url -d 'API URL override (this invocation only, not persisted)' -r
complete -c lt -n "__fish_lt_using_subcommand teams; and not __fish_seen_subcommand_from members help" -l json -d 'Output as JSON'
complete -c lt -n "__fish_lt_using_subcommand teams; and not __fish_seen_subcommand_from members help" -l no-color -d 'Disable colored output'
complete -c lt -n "__fish_lt_using_subcommand teams; and not __fish_seen_subcommand_from members help" -l verbose -d 'Print diagnostic logs (requests, error responses, causes) to stderr'
complete -c lt -n "__fish_lt_using_subcommand teams; and not __fish_seen_subcommand_from members help" -s h -l help -d 'Print help'
complete -c lt -n "__fish_lt_using_subcommand teams; and not __fish_seen_subcommand_from members help" -f -a "members" -d 'List members of a team (display name and user ID)'
complete -c lt -n "__fish_lt_using_subcommand teams; and not __fish_seen_subcommand_from members help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c lt -n "__fish_lt_using_subcommand teams; and __fish_seen_subcommand_from members" -l api-url -d 'API URL override (this invocation only, not persisted)' -r
complete -c lt -n "__fish_lt_using_subcommand teams; and __fish_seen_subcommand_from members" -l json -d 'Output as JSON'
complete -c lt -n "__fish_lt_using_subcommand teams; and __fish_seen_subcommand_from members" -l no-color -d 'Disable colored output'
complete -c lt -n "__fish_lt_using_subcommand teams; and __fish_seen_subcommand_from members" -l verbose -d 'Print diagnostic logs (requests, error responses, causes) to stderr'
complete -c lt -n "__fish_lt_using_subcommand teams; and __fish_seen_subcommand_from members" -s h -l help -d 'Print help'
complete -c lt -n "__fish_lt_using_subcommand teams; and __fish_seen_subcommand_from help" -f -a "members" -d 'List members of a team (display name and user ID)'
complete -c lt -n "__fish_lt_using_subcommand teams; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c lt -n "__fish_lt_using_subcommand projects" -s t -l team -d 'Filter by team key' -r
complete -c lt -n "__fish_lt_using_subcommand projects" -l api-url -d 'API URL override (this invocation only, not persisted)' -r
complete -c lt -n "__fish_lt_using_subcommand projects" -s r -l recent -d 'Show recently accessed projects'
complete -c lt -n "__fish_lt_using_subcommand projects" -l json -d 'Output as JSON'
complete -c lt -n "__fish_lt_using_subcommand projects" -l no-color -d 'Disable colored output'
complete -c lt -n "__fish_lt_using_subcommand projects" -l verbose -d 'Print diagnostic logs (requests, error responses, causes) to stderr'
complete -c lt -n "__fish_lt_using_subcommand projects" -s h -l help -d 'Print help'
complete -c lt -n "__fish_lt_using_subcommand tickets; and not __fish_seen_subcommand_from list show create update delete help" -l api-url -d 'API URL override (this invocation only, not persisted)' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and not __fish_seen_subcommand_from list show create update delete help" -l no-color -d 'Disable colored output'
complete -c lt -n "__fish_lt_using_subcommand tickets; and not __fish_seen_subcommand_from list show create update delete help" -l verbose -d 'Print diagnostic logs (requests, error responses, causes) to stderr'
complete -c lt -n "__fish_lt_using_subcommand tickets; and not __fish_seen_subcommand_from list show create update delete help" -s h -l help -d 'Print help'
complete -c lt -n "__fish_lt_using_subcommand tickets; and not __fish_seen_subcommand_from list show create update delete help" -f -a "list" -d 'List tickets (JSON output by default)'
complete -c lt -n "__fish_lt_using_subcommand tickets; and not __fish_seen_subcommand_from list show create update delete help" -f -a "show" -d 'Show ticket details (JSON output)'
complete -c lt -n "__fish_lt_using_subcommand tickets; and not __fish_seen_subcommand_from list show create update delete help" -f -a "create" -d 'Create a new ticket (JSON output)'
complete -c lt -n "__fish_lt_using_subcommand tickets; and not __fish_seen_subcommand_from list show create update delete help" -f -a "update" -d 'Update a ticket (JSON output)'
complete -c lt -n "__fish_lt_using_subcommand tickets; and not __fish_seen_subcommand_from list show create update delete help" -f -a "delete" -d 'Delete a ticket'
complete -c lt -n "__fish_lt_using_subcommand tickets; and not __fish_seen_subcommand_from list show create update delete help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from list" -s t -l team -d 'Filter by team key' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from list" -s p -l project -d 'Filter by project key (requires --team)' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from list" -s s -l state -d 'Filter by state (unscheduled, created, started, finished, delivered, accepted, rejected)' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from list" -l list-type -d 'Filter by list type (done, current_backlog, icebox)' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from list" -l assignee -d 'Filter by assignees: comma-separated display names, user IDs or "me"' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from list" -l columns -d 'Comma-separated columns for table (default: ticketNumber,title,state,projectKey,teamKey,assignees; also: id,listType,point,ticketType,owner)' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from list" -l api-url -d 'API URL override (this invocation only, not persisted)' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from list" -l table -d 'Display as table instead of JSON'
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from list" -l no-color -d 'Disable colored output'
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from list" -l verbose -d 'Print diagnostic logs (requests, error responses, causes) to stderr'
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from show" -s t -l team -d 'Team key (required for ticket number)' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from show" -s p -l project -d 'Project key (required for ticket number)' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from show" -l api-url -d 'API URL override (this invocation only, not persisted)' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from show" -l no-color -d 'Disable colored output'
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from show" -l verbose -d 'Print diagnostic logs (requests, error responses, causes) to stderr'
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from show" -s h -l help -d 'Print help'
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from create" -s t -l team -d 'Team key' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from create" -s p -l project -d 'Project key' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from create" -l title -d 'Ticket title' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from create" -s d -l description -d 'Ticket description' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from create" -l type -d 'Ticket type (normal, release)' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from create" -l state -d 'Initial state (unscheduled, created, started)' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from create" -l point -d 'Story points' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from create" -l release-date -d 'Release date (YYYY-MM-DD)' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from create" -l tag -d 'Tag name or ID to attach (repeatable)' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from create" -l assignee -d 'Assignees: comma-separated display names, user IDs or "me"' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from create" -l above -d 'Place the new ticket directly above this ticket (number or UUID)' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from create" -l below -d 'Place the new ticket directly below this ticket (number or UUID)' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from create" -l api-url -d 'API URL override (this invocation only, not persisted)' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from create" -l no-color -d 'Disable colored output'
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from create" -l verbose -d 'Print diagnostic logs (requests, error responses, causes) to stderr'
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from create" -s h -l help -d 'Print help'
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from update" -s t -l team -d 'Team key (required for ticket number)' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from update" -s p -l project -d 'Project key (required for ticket number)' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from update" -l title -d 'New title' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from update" -s d -l description -d 'New description' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from update" -l state -d 'New state (created, started, finished, delivered, accepted, rejected)' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from update" -l point -d 'New story points (use "null" to clear)' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from update" -l release-date -d 'New release date (YYYY-MM-DD, use "null" to clear)' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from update" -l assignee -d 'Add assignees (existing ones are kept): comma-separated display names, user IDs or "me"' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from update" -l tag -d 'Tag name or ID to add (repeatable; existing tags are kept)' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from update" -l remove-tag -d 'Tag name or ID to remove (repeatable)' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from update" -l api-url -d 'API URL override (this invocation only, not persisted)' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from update" -l no-color -d 'Disable colored output'
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from update" -l verbose -d 'Print diagnostic logs (requests, error responses, causes) to stderr'
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from update" -s h -l help -d 'Print help'
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from delete" -s t -l team -d 'Team key (required for ticket number)' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from delete" -s p -l project -d 'Project key (required for ticket number)' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from delete" -l api-url -d 'API URL override (this invocation only, not persisted)' -r
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from delete" -s f -l force -d 'Skip confirmation'
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from delete" -l no-color -d 'Disable colored output'
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from delete" -l verbose -d 'Print diagnostic logs (requests, error responses, causes) to stderr'
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from delete" -s h -l help -d 'Print help'
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from help" -f -a "list" -d 'List tickets (JSON output by default)'
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from help" -f -a "show" -d 'Show ticket details (JSON output)'
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from help" -f -a "create" -d 'Create a new ticket (JSON output)'
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from help" -f -a "update" -d 'Update a ticket (JSON output)'
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from help" -f -a "delete" -d 'Delete a ticket'
complete -c lt -n "__fish_lt_using_subcommand tickets; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c lt -n "__fish_lt_using_subcommand tags; and not __fish_seen_subcommand_from list create update delete help" -l api-url -d 'API URL override (this invocation only, not persisted)' -r
complete -c lt -n "__fish_lt_using_subcommand tags; and not __fish_seen_subcommand_from list create update delete help" -l no-color -d 'Disable colored output'
complete -c lt -n "__fish_lt_using_subcommand tags; and not __fish_seen_subcommand_from list create update delete help" -l verbose -d 'Print diagnostic logs (requests, error responses, causes) to stderr'
complete -c lt -n "__fish_lt_using_subcommand tags; and not __fish_seen_subcommand_from list create update delete help" -s h -l help -d 'Print help'
complete -c lt -n "__fish_lt_using_subcommand tags; and not __fish_seen_subcommand_from list create update delete help" -f -a "list" -d 'List tags in a project (JSON output by default)'
complete -c lt -n "__fish_lt_using_subcommand tags; and not __fish_seen_subcommand_from list create update delete help" -f -a "create" -d 'Create a tag, or return the existing tag with the same name (JSON output)'
complete -c lt -n "__fish_lt_using_subcommand tags; and not __fish_seen_subcommand_from list create update delete help" -f -a "update" -d 'Rename a tag (JSON output)'
complete -c lt -n "__fish_lt_using_subcommand tags; and not __fish_seen_subcommand_from list create update delete help" -f -a "delete" -d 'Delete a tag and remove it from every ticket in the project'
complete -c lt -n "__fish_lt_using_subcommand tags; and not __fish_seen_subcommand_from list create update delete help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c lt -n "__fish_lt_using_subcommand tags; and __fish_seen_subcommand_from list" -s t -l team -d 'Team key' -r
complete -c lt -n "__fish_lt_using_subcommand tags; and __fish_seen_subcommand_from list" -s p -l project -d 'Project key' -r
complete -c lt -n "__fish_lt_using_subcommand tags; and __fish_seen_subcommand_from list" -l api-url -d 'API URL override (this invocation only, not persisted)' -r
complete -c lt -n "__fish_lt_using_subcommand tags; and __fish_seen_subcommand_from list" -l table -d 'Display as table instead of JSON'
complete -c lt -n "__fish_lt_using_subcommand tags; and __fish_seen_subcommand_from list" -l no-color -d 'Disable colored output'
complete -c lt -n "__fish_lt_using_subcommand tags; and __fish_seen_subcommand_from list" -l verbose -d 'Print diagnostic logs (requests, error responses, causes) to stderr'
complete -c lt -n "__fish_lt_using_subcommand tags; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c lt -n "__fish_lt_using_subcommand tags; and __fish_seen_subcommand_from create" -s t -l team -d 'Team key' -r
complete -c lt -n "__fish_lt_using_subcommand tags; and __fish_seen_subcommand_from create" -s p -l project -d 'Project key' -r
complete -c lt -n "__fish_lt_using_subcommand tags; and __fish_seen_subcommand_from create" -l name -d 'Tag name' -r
complete -c lt -n "__fish_lt_using_subcommand tags; and __fish_seen_subcommand_from create" -l api-url -d 'API URL override (this invocation only, not persisted)' -r
complete -c lt -n "__fish_lt_using_subcommand tags; and __fish_seen_subcommand_from create" -l no-color -d 'Disable colored output'
complete -c lt -n "__fish_lt_using_subcommand tags; and __fish_seen_subcommand_from create" -l verbose -d 'Print diagnostic logs (requests, error responses, causes) to stderr'
complete -c lt -n "__fish_lt_using_subcommand tags; and __fish_seen_subcommand_from create" -s h -l help -d 'Print help'
complete -c lt -n "__fish_lt_using_subcommand tags; and __fish_seen_subcommand_from update" -s t -l team -d 'Team key' -r
complete -c lt -n "__fish_lt_using_subcommand tags; and __fish_seen_subcommand_from update" -s p -l project -d 'Project key' -r
complete -c lt -n "__fish_lt_using_subcommand tags; and __fish_seen_subcommand_from update" -l name -d 'New tag name' -r
complete -c lt -n "__fish_lt_using_subcommand tags; and __fish_seen_subcommand_from update" -l api-url -d 'API URL override (this invocation only, not persisted)' -r
complete -c lt -n "__fish_lt_using_subcommand tags; and __fish_seen_subcommand_from update" -l no-color -d 'Disable colored output'
complete -c lt -n "__fish_lt_using_subcommand tags; and __fish_seen_subcommand_from update" -l verbose -d 'Print diagnostic logs (requests, error responses, causes) to stderr'
complete -c lt -n "__fish_lt_using_subcommand tags; and __fish_seen_subcommand_from update" -s h -l help -d 'Print help'
complete -c lt -n "__fish_lt_using_subcommand tags; and __fish_seen_subcommand_from delete" -s t -l team -d 'Team key' -r
complete -c lt -n "__fish_lt_using_subcommand tags; and __fish_seen_subcommand_from delete" -s p -l project -d 'Project key' -r
complete -c lt -n "__fish_lt_using_subcommand tags; and __fish_seen_subcommand_from delete" -l api-url -d 'API URL override (this invocation only, not persisted)' -r
complete -c lt -n "__fish_lt_using_subcommand tags; and __fish_seen_subcommand_from delete" -s f -l force -d 'Skip confirmation'
complete -c lt -n "__fish_lt_using_subcommand tags; and __fish_seen_subcommand_from delete" -l no-color -d 'Disable colored output'
complete -c lt -n "__fish_lt_using_subcommand tags; and __fish_seen_subcommand_from delete" -l verbose -d 'Print diagnostic logs (requests, error responses, causes) to stderr'
complete -c lt -n "__fish_lt_using_subcommand tags; and __fish_seen_subcommand_from delete" -s h -l help -d 'Print help'
complete -c lt -n "__fish_lt_using_subcommand tags; and __fish_seen_subcommand_from help" -f -a "list" -d 'List tags in a project (JSON output by default)'
complete -c lt -n "__fish_lt_using_subcommand tags; and __fish_seen_subcommand_from help" -f -a "create" -d 'Create a tag, or return the existing tag with the same name (JSON output)'
complete -c lt -n "__fish_lt_using_subcommand tags; and __fish_seen_subcommand_from help" -f -a "update" -d 'Rename a tag (JSON output)'
complete -c lt -n "__fish_lt_using_subcommand tags; and __fish_seen_subcommand_from help" -f -a "delete" -d 'Delete a tag and remove it from every ticket in the project'
complete -c lt -n "__fish_lt_using_subcommand tags; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c lt -n "__fish_lt_using_subcommand comments; and not __fish_seen_subcommand_from list add update delete help" -l api-url -d 'API URL override (this invocation only, not persisted)' -r
complete -c lt -n "__fish_lt_using_subcommand comments; and not __fish_seen_subcommand_from list add update delete help" -l no-color -d 'Disable colored output'
complete -c lt -n "__fish_lt_using_subcommand comments; and not __fish_seen_subcommand_from list add update delete help" -l verbose -d 'Print diagnostic logs (requests, error responses, causes) to stderr'
complete -c lt -n "__fish_lt_using_subcommand comments; and not __fish_seen_subcommand_from list add update delete help" -s h -l help -d 'Print help'
complete -c lt -n "__fish_lt_using_subcommand comments; and not __fish_seen_subcommand_from list add update delete help" -f -a "list" -d 'List comments on a ticket (JSON output)'
complete -c lt -n "__fish_lt_using_subcommand comments; and not __fish_seen_subcommand_from list add update delete help" -f -a "add" -d 'Add a comment to a ticket (JSON output)'
complete -c lt -n "__fish_lt_using_subcommand comments; and not __fish_seen_subcommand_from list add update delete help" -f -a "update" -d 'Update a comment (JSON output)'
complete -c lt -n "__fish_lt_using_subcommand comments; and not __fish_seen_subcommand_from list add update delete help" -f -a "delete" -d 'Delete a comment'
complete -c lt -n "__fish_lt_using_subcommand comments; and not __fish_seen_subcommand_from list add update delete help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c lt -n "__fish_lt_using_subcommand comments; and __fish_seen_subcommand_from list" -s t -l team -d 'Team key (required for ticket number)' -r
complete -c lt -n "__fish_lt_using_subcommand comments; and __fish_seen_subcommand_from list" -s p -l project -d 'Project key (required for ticket number)' -r
complete -c lt -n "__fish_lt_using_subcommand comments; and __fish_seen_subcommand_from list" -l api-url -d 'API URL override (this invocation only, not persisted)' -r
complete -c lt -n "__fish_lt_using_subcommand comments; and __fish_seen_subcommand_from list" -l no-color -d 'Disable colored output'
complete -c lt -n "__fish_lt_using_subcommand comments; and __fish_seen_subcommand_from list" -l verbose -d 'Print diagnostic logs (requests, error responses, causes) to stderr'
complete -c lt -n "__fish_lt_using_subcommand comments; and __fish_seen_subcommand_from list" -s h -l help -d 'Print help'
complete -c lt -n "__fish_lt_using_subcommand comments; and __fish_seen_subcommand_from add" -s t -l team -d 'Team key (required for ticket number)' -r
complete -c lt -n "__fish_lt_using_subcommand comments; and __fish_seen_subcommand_from add" -s p -l project -d 'Project key (required for ticket number)' -r
complete -c lt -n "__fish_lt_using_subcommand comments; and __fish_seen_subcommand_from add" -s m -l message -d 'Comment message' -r
complete -c lt -n "__fish_lt_using_subcommand comments; and __fish_seen_subcommand_from add" -l api-url -d 'API URL override (this invocation only, not persisted)' -r
complete -c lt -n "__fish_lt_using_subcommand comments; and __fish_seen_subcommand_from add" -l no-color -d 'Disable colored output'
complete -c lt -n "__fish_lt_using_subcommand comments; and __fish_seen_subcommand_from add" -l verbose -d 'Print diagnostic logs (requests, error responses, causes) to stderr'
complete -c lt -n "__fish_lt_using_subcommand comments; and __fish_seen_subcommand_from add" -s h -l help -d 'Print help'
complete -c lt -n "__fish_lt_using_subcommand comments; and __fish_seen_subcommand_from update" -s m -l message -d 'New comment message' -r
complete -c lt -n "__fish_lt_using_subcommand comments; and __fish_seen_subcommand_from update" -l api-url -d 'API URL override (this invocation only, not persisted)' -r
complete -c lt -n "__fish_lt_using_subcommand comments; and __fish_seen_subcommand_from update" -l no-color -d 'Disable colored output'
complete -c lt -n "__fish_lt_using_subcommand comments; and __fish_seen_subcommand_from update" -l verbose -d 'Print diagnostic logs (requests, error responses, causes) to stderr'
complete -c lt -n "__fish_lt_using_subcommand comments; and __fish_seen_subcommand_from update" -s h -l help -d 'Print help'
complete -c lt -n "__fish_lt_using_subcommand comments; and __fish_seen_subcommand_from delete" -l api-url -d 'API URL override (this invocation only, not persisted)' -r
complete -c lt -n "__fish_lt_using_subcommand comments; and __fish_seen_subcommand_from delete" -s f -l force -d 'Skip confirmation'
complete -c lt -n "__fish_lt_using_subcommand comments; and __fish_seen_subcommand_from delete" -l no-color -d 'Disable colored output'
complete -c lt -n "__fish_lt_using_subcommand comments; and __fish_seen_subcommand_from delete" -l verbose -d 'Print diagnostic logs (requests, error responses, causes) to stderr'
complete -c lt -n "__fish_lt_using_subcommand comments; and __fish_seen_subcommand_from delete" -s h -l help -d 'Print help'
complete -c lt -n "__fish_lt_using_subcommand comments; and __fish_seen_subcommand_from help" -f -a "list" -d 'List comments on a ticket (JSON output)'
complete -c lt -n "__fish_lt_using_subcommand comments; and __fish_seen_subcommand_from help" -f -a "add" -d 'Add a comment to a ticket (JSON output)'
complete -c lt -n "__fish_lt_using_subcommand comments; and __fish_seen_subcommand_from help" -f -a "update" -d 'Update a comment (JSON output)'
complete -c lt -n "__fish_lt_using_subcommand comments; and __fish_seen_subcommand_from help" -f -a "delete" -d 'Delete a comment'
complete -c lt -n "__fish_lt_using_subcommand comments; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c lt -n "__fish_lt_using_subcommand skills; and not __fish_seen_subcommand_from install uninstall help" -l api-url -d 'API URL override (this invocation only, not persisted)' -r
complete -c lt -n "__fish_lt_using_subcommand skills; and not __fish_seen_subcommand_from install uninstall help" -l no-color -d 'Disable colored output'
complete -c lt -n "__fish_lt_using_subcommand skills; and not __fish_seen_subcommand_from install uninstall help" -l verbose -d 'Print diagnostic logs (requests, error responses, causes) to stderr'
complete -c lt -n "__fish_lt_using_subcommand skills; and not __fish_seen_subcommand_from install uninstall help" -s h -l help -d 'Print help'
complete -c lt -n "__fish_lt_using_subcommand skills; and not __fish_seen_subcommand_from install uninstall help" -f -a "install" -d 'Install CLI skills for a coding agent'
complete -c lt -n "__fish_lt_using_subcommand skills; and not __fish_seen_subcommand_from install uninstall help" -f -a "uninstall" -d 'Remove CLI skills for a coding agent'
complete -c lt -n "__fish_lt_using_subcommand skills; and not __fish_seen_subcommand_from install uninstall help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c lt -n "__fish_lt_using_subcommand skills; and __fish_seen_subcommand_from install" -l agent -d 'Target agent' -r -f -a "claude-code\t''
codex\t''
copilot\t''
cursor\t''"
complete -c lt -n "__fish_lt_using_subcommand skills; and __fish_seen_subcommand_from install" -l dir -d 'Use a custom directory' -r
complete -c lt -n "__fish_lt_using_subcommand skills; and __fish_seen_subcommand_from install" -l api-url -d 'API URL override (this invocation only, not persisted)' -r
complete -c lt -n "__fish_lt_using_subcommand skills; and __fish_seen_subcommand_from install" -l project -d 'Use project scope (git root) instead of user scope'
complete -c lt -n "__fish_lt_using_subcommand skills; and __fish_seen_subcommand_from install" -l dry-run -d 'Show what would be done without making changes'
complete -c lt -n "__fish_lt_using_subcommand skills; and __fish_seen_subcommand_from install" -l no-color -d 'Disable colored output'
complete -c lt -n "__fish_lt_using_subcommand skills; and __fish_seen_subcommand_from install" -l verbose -d 'Print diagnostic logs (requests, error responses, causes) to stderr'
complete -c lt -n "__fish_lt_using_subcommand skills; and __fish_seen_subcommand_from install" -s h -l help -d 'Print help'
complete -c lt -n "__fish_lt_using_subcommand skills; and __fish_seen_subcommand_from uninstall" -l agent -d 'Target agent' -r -f -a "claude-code\t''
codex\t''
copilot\t''
cursor\t''"
complete -c lt -n "__fish_lt_using_subcommand skills; and __fish_seen_subcommand_from uninstall" -l dir -d 'Use a custom directory' -r
complete -c lt -n "__fish_lt_using_subcommand skills; and __fish_seen_subcommand_from uninstall" -l api-url -d 'API URL override (this invocation only, not persisted)' -r
complete -c lt -n "__fish_lt_using_subcommand skills; and __fish_seen_subcommand_from uninstall" -l project -d 'Use project scope (git root) instead of user scope'
complete -c lt -n "__fish_lt_using_subcommand skills; and __fish_seen_subcommand_from uninstall" -l dry-run -d 'Show what would be done without making changes'
complete -c lt -n "__fish_lt_using_subcommand skills; and __fish_seen_subcommand_from uninstall" -s f -l force -d 'Skip confirmation'
complete -c lt -n "__fish_lt_using_subcommand skills; and __fish_seen_subcommand_from uninstall" -l no-color -d 'Disable colored output'
complete -c lt -n "__fish_lt_using_subcommand skills; and __fish_seen_subcommand_from uninstall" -l verbose -d 'Print diagnostic logs (requests, error responses, causes) to stderr'
complete -c lt -n "__fish_lt_using_subcommand skills; and __fish_seen_subcommand_from uninstall" -s h -l help -d 'Print help'
complete -c lt -n "__fish_lt_using_subcommand skills; and __fish_seen_subcommand_from help" -f -a "install" -d 'Install CLI skills for a coding agent'
complete -c lt -n "__fish_lt_using_subcommand skills; and __fish_seen_subcommand_from help" -f -a "uninstall" -d 'Remove CLI skills for a coding agent'
complete -c lt -n "__fish_lt_using_subcommand skills; and __fish_seen_subcommand_from help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c lt -n "__fish_lt_using_subcommand completions" -l api-url -d 'API URL override (this invocation only, not persisted)' -r
complete -c lt -n "__fish_lt_using_subcommand completions" -l no-color -d 'Disable colored output'
complete -c lt -n "__fish_lt_using_subcommand completions" -l verbose -d 'Print diagnostic logs (requests, error responses, causes) to stderr'
complete -c lt -n "__fish_lt_using_subcommand completions" -s h -l help -d 'Print help'
complete -c lt -n "__fish_lt_using_subcommand config" -l api-url -d 'API URL override (this invocation only, not persisted)' -r
complete -c lt -n "__fish_lt_using_subcommand config" -l no-color -d 'Disable colored output'
complete -c lt -n "__fish_lt_using_subcommand config" -l verbose -d 'Print diagnostic logs (requests, error responses, causes) to stderr'
complete -c lt -n "__fish_lt_using_subcommand config" -s h -l help -d 'Print help'
complete -c lt -n "__fish_lt_using_subcommand config:set" -l api-url -d 'API URL override (this invocation only, not persisted)' -r
complete -c lt -n "__fish_lt_using_subcommand config:set" -l no-color -d 'Disable colored output'
complete -c lt -n "__fish_lt_using_subcommand config:set" -l verbose -d 'Print diagnostic logs (requests, error responses, causes) to stderr'
complete -c lt -n "__fish_lt_using_subcommand config:set" -s h -l help -d 'Print help'
complete -c lt -n "__fish_lt_using_subcommand help; and not __fish_seen_subcommand_from auth teams projects tickets tags comments skills completions config config:set help" -f -a "auth" -d 'Authentication commands'
complete -c lt -n "__fish_lt_using_subcommand help; and not __fish_seen_subcommand_from auth teams projects tickets tags comments skills completions config config:set help" -f -a "teams" -d 'List teams'
complete -c lt -n "__fish_lt_using_subcommand help; and not __fish_seen_subcommand_from auth teams projects tickets tags comments skills completions config config:set help" -f -a "projects" -d 'List projects'
complete -c lt -n "__fish_lt_using_subcommand help; and not __fish_seen_subcommand_from auth teams projects tickets tags comments skills completions config config:set help" -f -a "tickets" -d 'Ticket management commands'
complete -c lt -n "__fish_lt_using_subcommand help; and not __fish_seen_subcommand_from auth teams projects tickets tags comments skills completions config config:set help" -f -a "tags" -d 'Tag management commands'
complete -c lt -n "__fish_lt_using_subcommand help; and not __fish_seen_subcommand_from auth teams projects tickets tags comments skills completions config config:set help" -f -a "comments" -d 'Comment management commands'
complete -c lt -n "__fish_lt_using_subcommand help; and not __fish_seen_subcommand_from auth teams projects tickets tags comments skills completions config config:set help" -f -a "skills" -d 'Manage CLI skills for coding agents'
complete -c lt -n "__fish_lt_using_subcommand help; and not __fish_seen_subcommand_from auth teams projects tickets tags comments skills completions config config:set help" -f -a "completions" -d 'Generate a shell completion script on stdout'
complete -c lt -n "__fish_lt_using_subcommand help; and not __fish_seen_subcommand_from auth teams projects tickets tags comments skills completions config config:set help" -f -a "config" -d 'Show current configuration'
complete -c lt -n "__fish_lt_using_subcommand help; and not __fish_seen_subcommand_from auth teams projects tickets tags comments skills completions config config:set help" -f -a "config:set" -d 'Set configuration value'
complete -c lt -n "__fish_lt_using_subcommand help; and not __fish_seen_subcommand_from auth teams projects tickets tags comments skills completions config config:set help" -f -a "help" -d 'Print this message or the help of the given subcommand(s)'
complete -c lt -n "__fish_lt_using_subcommand help; and __fish_seen_subcommand_from auth" -f -a "login" -d 'Login to Lazy Tracker using OAuth Device Authorization'
complete -c lt -n "__fish_lt_using_subcommand help; and __fish_seen_subcommand_from auth" -f -a "logout" -d 'Logout from Lazy Tracker'
complete -c lt -n "__fish_lt_using_subcommand help; and __fish_seen_subcommand_from auth" -f -a "status" -d 'Show current authentication status'
complete -c lt -n "__fish_lt_using_subcommand help; and __fish_seen_subcommand_from teams" -f -a "members" -d 'List members of a team (display name and user ID)'
complete -c lt -n "__fish_lt_using_subcommand help; and __fish_seen_subcommand_from tickets" -f -a "list" -d 'List tickets (JSON output by default)'
complete -c lt -n "__fish_lt_using_subcommand help; and __fish_seen_subcommand_from tickets" -f -a "show" -d 'Show ticket details (JSON output)'
complete -c lt -n "__fish_lt_using_subcommand help; and __fish_seen_subcommand_from tickets" -f -a "create" -d 'Create a new ticket (JSON output)'
complete -c lt -n "__fish_lt_using_subcommand help; and __fish_seen_subcommand_from tickets" -f -a "update" -d 'Update a ticket (JSON output)'
complete -c lt -n "__fish_lt_using_subcommand help; and __fish_seen_subcommand_from tickets" -f -a "delete" -d 'Delete a ticket'
complete -c lt -n "__fish_lt_using_subcommand help; and __fish_seen_subcommand_from tags" -f -a "list" -d 'List tags in a project (JSON output by default)'
complete -c lt -n "__fish_lt_using_subcommand help; and __fish_seen_subcommand_from tags" -f -a "create" -d 'Create a tag, or return the existing tag with the same name (JSON output)'
complete -c lt -n "__fish_lt_using_subcommand help; and __fish_seen_subcommand_from tags" -f -a "update" -d 'Rename a tag (JSON output)'
complete -c lt -n "__fish_lt_using_subcommand help; and __fish_seen_subcommand_from tags" -f -a "delete" -d 'Delete a tag and remove it from every ticket in the project'
complete -c lt -n "__fish_lt_using_subcommand help; and __fish_seen_subcommand_from comments" -f -a "list" -d 'List comments on a ticket (JSON output)'
complete -c lt -n "__fish_lt_using_subcommand help; and __fish_seen_subcommand_from comments" -f -a "add" -d 'Add a comment to a ticket (JSON output)'
complete -c lt -n "__fish_lt_using_subcommand help; and __fish_seen_subcommand_from comments" -f -a "update" -d 'Update a comment (JSON output)'
complete -c lt -n "__fish_lt_using_subcommand help; and __fish_seen_subcommand_from comments" -f -a "delete" -d 'Delete a comment'
complete -c lt -n "__fish_lt_using_subcommand help; and __fish_seen_subcommand_from skills" -f -a "install" -d 'Install CLI skills for a coding agent'
complete -c lt -n "__fish_lt_using_subcommand help; and __fish_seen_subcommand_from skills" -f -a "uninstall" -d 'Remove CLI skills for a coding agent'
