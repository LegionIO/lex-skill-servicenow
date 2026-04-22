# lex-skill-servicenow

ServiceNow skill set for LegionIO LLM agents.

Provides three structured workflow skills that guide an LLM agent through disciplined ServiceNow operations. Each skill injects context and gates the conversation to enforce correct process before any action is taken.

## Skills

| Skill | Key | Trigger Words |
|-------|-----|--------------|
| Incident | `servicenow:incident` | `incident`, `outage`, `INC`, `p1`, `sev1`, `ticket`, `alert firing` |
| Change Request | `servicenow:change_request` | `change request`, `CHG`, `change management`, `RFC`, `deploy approval`, `CAB` |
| CMDB Query | `servicenow:cmdb_query` | `CMDB`, `CI`, `configuration item`, `asset`, `dependency`, `infrastructure record` |

## Skill Details

### `servicenow:incident`
Works incidents end-to-end: gathers the incident number or description, assesses severity and business impact, determines the action path (investigate / create / update / resolve / escalate), confirms before acting, and completes with documentation.

### `servicenow:change_request`
Guides change management discipline: gathers change details, performs risk and rollback assessment, drafts the full CR for review, then submits. Enforces no undocumented changes.

### `servicenow:cmdb_query`
Finds and interprets Configuration Items: clarifies what the user is looking for, narrows scope by environment and CI class, presents results with ownership and relationships, and offers follow-up queries.

## Installation

Add to your Gemfile:

```ruby
gem 'lex-skill-servicenow'
```

Or install via `legionio lex`:

```bash
legionio lex install skill-servicenow
```

Requires `legion-llm` >= 0.6.

## Configuration

Set your ServiceNow credentials in `~/.legionio/settings/servicenow.json`:

```json
{
  "servicenow": {
    "instance_url": "https://your-instance.service-now.com",
    "username": "your_username",
    "password": "your_password"
  }
}
```

Credentials can also reference environment variables or Vault paths:

```json
{
  "servicenow": {
    "instance_url": "env://SERVICENOW_INSTANCE_URL",
    "username": "env://SERVICENOW_USERNAME",
    "password": "env://SERVICENOW_PASSWORD"
  }
}
```

## Development

```bash
bundle install
bundle exec rspec
bundle exec rubocop
```

## License

Apache-2.0
