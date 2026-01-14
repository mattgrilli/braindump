# 🧠 Braindump - Your Zettelkasten

A beautiful, self-hosted knowledge base using Obsidian + Quartz, running in Docker.

## What You Get

- **Markdown-based notes** in the `vault/` directory
- **Beautiful web interface** powered by Quartz
- **Obsidian compatible** - open `vault/` in Obsidian desktop app
- **Wiki-style linking** with `[[double brackets]]`
- **Graph view** of note connections
- **Full-text search**
- **Dark/light mode**
- **Self-hosted** on your homelab

## Quick Start

### 1. Start the server

```bash
docker-compose up -d
```

Then visit: http://localhost:8080

### 2. Add your first note

I'll add notes for you in the `vault/` directory. Notes are just markdown files!

```bash
# Example: I'll create notes like this
vault/20260113-first-idea.md
vault/20260113-another-thought.md
```

### 3. Open in Obsidian (optional)

You can also open the `vault/` folder in Obsidian desktop app for a native editing experience.

## How It Works

- **`vault/`** - Your markdown notes go here
- **Quartz** - Automatically builds a static site from your notes
- **Docker** - Serves the website on port 8080
- **Auto-rebuild** - Changes to notes trigger automatic rebuilds

## Adding Notes

You have **two modes** for capturing ideas:

### Mode 1: Direct Capture (Immediate)
Just tell me your ideas in conversation and I'll create proper notes immediately:
- Timestamp-based filename (e.g., `20260113192200-idea-title.md`)
- Proper markdown formatting
- Wiki-style links to related notes `[[other-note]]`
- Relevant tags added

**Best for:** Clear, focused ideas you want to discuss and organize now.

### Mode 2: Inbox → Process (Batch)
Dump raw thoughts into `vault/inbox/` then tell me "process my inbox":
- Quick capture without formatting
- Paste conversation snippets
- Brain dump multiple scattered thoughts
- I'll extract and create proper notes later

**Best for:** Quick capture, pasting old conversations, batch processing.

See [Inbox Processing Workflow](vault/20260113-inbox-processing-workflow.md) for details.

## Features

- **Backlinks**: See which notes link to the current note
- **Graph view**: Visual map of all connections
- **Search**: Full-text search across all notes
- **Tags**: Organize with `#tags`
- **Table of contents**: Auto-generated for long notes
- **Syntax highlighting**: For code blocks

## Commands

```bash
# Start
docker-compose up -d

# View logs
docker-compose logs -f

# Rebuild
docker-compose up -d --build

# Stop
docker-compose down

# Backup your notes
tar -czf vault-backup-$(date +%Y%m%d).tar.gz vault/
```

## Homelab Deployment

For production deployment:

1. Update `docker-compose.yml` port if needed
2. Add reverse proxy (Traefik, Nginx, Caddy)
3. Optional: Add authentication via proxy
4. Set up automated backups of `vault/` directory

## Customization

Edit `quartz.config.ts` to customize:
- Site title and colors
- Typography
- Enabled features
- Graph view settings

## Troubleshooting

**Notes not showing up?**
- Check the container logs: `docker-compose logs -f`
- Ensure `.md` files are in `vault/` directory
- Files starting with `.` are ignored

**Port already in use?**
- Change `8080:8080` to `9090:8080` in docker-compose.yml

**Build fails?**
- Ensure Docker has internet access to clone Quartz
- Check disk space

---

Ready to dump your brain! 🧠
