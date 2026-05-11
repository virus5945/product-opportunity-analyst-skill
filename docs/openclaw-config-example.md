# OpenClaw Config Example

This skill does not require environment variables, binaries, or API keys.

If you want to explicitly enable it for an agent allowlist, add the skill name to your OpenClaw agent configuration:

```json5
{
  agents: {
    defaults: {
      skills: ["product-opportunity-analyst"]
    }
  }
}
```

If your agent uses unrestricted skills by default, no allowlist entry is needed.
