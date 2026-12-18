CREATE TABLE IF NOT EXISTS github_commit_comment_events (
  id BIGSERIAL PRIMARY KEY,
  webhook_event_id BIGINT NOT NULL UNIQUE REFERENCES github_webhook_events(id) ON DELETE CASCADE,
  repository_id BIGINT REFERENCES github_repositories(id) ON DELETE SET NULL,
  repository_full_name TEXT,
  action TEXT,
  comment_id BIGINT NOT NULL,
  commit_sha TEXT,
  path TEXT,
  position INTEGER,
  line INTEGER,
  body TEXT,
  comment_url TEXT,
  html_url TEXT,
  author_login TEXT,
  comment_created_at TIMESTAMPTZ,
  comment_updated_at TIMESTAMPTZ,
  received_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_github_commit_comment_events_repository_full_name
  ON github_commit_comment_events(repository_full_name);

CREATE INDEX IF NOT EXISTS idx_github_commit_comment_events_comment_id
  ON github_commit_comment_events(comment_id);

CREATE INDEX IF NOT EXISTS idx_github_commit_comment_events_commit_sha
  ON github_commit_comment_events(commit_sha);

CREATE INDEX IF NOT EXISTS idx_github_commit_comment_events_received_at
  ON github_commit_comment_events(received_at DESC);
