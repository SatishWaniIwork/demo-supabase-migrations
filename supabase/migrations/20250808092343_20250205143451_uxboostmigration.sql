-- mysupbasemigration.sql
-- One-shot migration to set up ALL core tables, helper functions, RLS policies, and grants

-- =========================================
-- 1) Extensions
-- =========================================
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- =========================================
-- 2) Helper RPC functions for org/user context
-- =========================================
CREATE OR REPLACE FUNCTION set_organization_context(org_id TEXT, user_id TEXT)
RETURNS VOID
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
BEGIN
  PERFORM set_config('app.organization_id', org_id, false);
  PERFORM set_config('app.user_id', user_id, false);
END;
$$;

CREATE OR REPLACE FUNCTION get_current_organization_id()
RETURNS TEXT
LANGUAGE SQL
STABLE
AS $$
  SELECT current_setting('app.organization_id', true);
$$;

CREATE OR REPLACE FUNCTION get_current_user_id()
RETURNS TEXT
LANGUAGE SQL
STABLE
AS $$
  SELECT current_setting('app.user_id', true);
$$;

-- =========================================
-- 3) Core tables
-- =========================================

-- 3.1 Settings
CREATE TABLE IF NOT EXISTS settings (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  organization_id VARCHAR(255) NOT NULL,
  user_id VARCHAR(255),
  setting_key VARCHAR(255) NOT NULL,
  setting_value JSONB NOT NULL,
  setting_type VARCHAR(50) NOT NULL DEFAULT 'user',
  category VARCHAR(100) NOT NULL DEFAULT 'general',
  is_encrypted BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  UNIQUE(organization_id, user_id, setting_key)
);

-- 3.2 Projects
CREATE TABLE IF NOT EXISTS projects (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name VARCHAR(200) NOT NULL,
  description TEXT,
  domain VARCHAR(255) NOT NULL,
  status VARCHAR(20) NOT NULL,
  organization_id VARCHAR(255) NOT NULL,
  partner_organization_id VARCHAR(255),
  partner_branding BOOLEAN DEFAULT FALSE,
  branding_options JSONB,
  created_by VARCHAR(255) NOT NULL,
  assigned_to VARCHAR(255),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 3.3 Domain Analyses
CREATE TABLE IF NOT EXISTS domain_analyses (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  organization_id VARCHAR(255) NOT NULL,
  user_id VARCHAR(255) NOT NULL,
  project_id UUID REFERENCES projects(id),
  domain VARCHAR(255) NOT NULL,
  synthetic_id VARCHAR(32) NOT NULL UNIQUE,
  status VARCHAR(32) NOT NULL DEFAULT 'pending',
  analysis_type VARCHAR(32) NOT NULL DEFAULT 'standard',
  submitted_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  completed_at TIMESTAMP WITH TIME ZONE,
  report_url TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 3.4 Audit Rules
CREATE TABLE IF NOT EXISTS audit_rules (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name VARCHAR(200) NOT NULL,
  description TEXT,
  category VARCHAR(100),
  criteria JSONB NOT NULL,
  severity VARCHAR(20) NOT NULL,
  is_active BOOLEAN DEFAULT TRUE,
  organization_id VARCHAR(255) NOT NULL,
  created_by VARCHAR(255) NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 3.5 Report Templates
CREATE TABLE IF NOT EXISTS report_templates (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name VARCHAR(200) NOT NULL,
  description TEXT,
  template_type VARCHAR(50) NOT NULL,
  config JSONB NOT NULL,
  is_default BOOLEAN DEFAULT FALSE,
  organization_id VARCHAR(255) NOT NULL,
  created_by VARCHAR(255) NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 3.6 White Label Configs
CREATE TABLE IF NOT EXISTS white_label_configs (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  organization_id VARCHAR(255) NOT NULL,
  logo_url VARCHAR(500),
  primary_color VARCHAR(7),
  secondary_color VARCHAR(7),
  font_family VARCHAR(100),
  custom_domain VARCHAR(255),
  custom_email_from VARCHAR(255),
  custom_email_from_name VARCHAR(255),
  custom_report_template TEXT,
  is_enabled BOOLEAN DEFAULT FALSE,
  settings JSONB,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 3.7 Activity Logs
CREATE TABLE IF NOT EXISTS activity_logs (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  organization_id VARCHAR(255) NOT NULL,
  user_id VARCHAR(255) NOT NULL,
  action VARCHAR(100) NOT NULL,
  resource_type VARCHAR(50),
  resource_id VARCHAR(255),
  metadata JSONB,
  ip_address INET,
  user_agent TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 3.8 Notifications
CREATE TABLE IF NOT EXISTS notifications (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  organization_id VARCHAR(255) NOT NULL,
  user_id VARCHAR(255) NOT NULL,
  type VARCHAR(50) NOT NULL,
  title VARCHAR(200) NOT NULL,
  message TEXT,
  data JSONB,
  is_read BOOLEAN DEFAULT FALSE,
  read_at TIMESTAMP,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 3.9 Usage Tracking
CREATE TABLE IF NOT EXISTS usage_tracking (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  organization_id VARCHAR(255) NOT NULL,
  user_id VARCHAR(255) NOT NULL,
  resource_type VARCHAR(50) NOT NULL,
  resource_id UUID,
  quantity INTEGER DEFAULT 1,
  metadata JSONB,
  billing_period_start DATE,
  billing_period_end DATE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 3.10 API Keys
CREATE TABLE IF NOT EXISTS api_keys (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  organization_id VARCHAR(255) NOT NULL,
  user_id VARCHAR(255) NOT NULL,
  name VARCHAR(255) NOT NULL,
  key_hash VARCHAR(255) NOT NULL UNIQUE,
  key_prefix VARCHAR(8) NOT NULL,
  permissions TEXT[] NOT NULL DEFAULT '{}',
  is_active BOOLEAN NOT NULL DEFAULT true,
  last_used_at TIMESTAMP WITH TIME ZONE,
  expires_at TIMESTAMP WITH TIME ZONE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 3.11 API Requests
CREATE TABLE IF NOT EXISTS api_requests (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  api_key_id UUID NOT NULL REFERENCES api_keys(id) ON DELETE CASCADE,
  organization_id VARCHAR(255) NOT NULL,
  endpoint VARCHAR(500) NOT NULL,
  method VARCHAR(10) NOT NULL,
  request_hash VARCHAR(255) NOT NULL,
  ip_address INET,
  user_agent TEXT,
  status_code INTEGER NOT NULL,
  response_time_ms INTEGER NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 3.12 Partner Integrations
CREATE TABLE IF NOT EXISTS partner_integrations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  organization_id VARCHAR(255) NOT NULL,
  name VARCHAR(255) NOT NULL,
  description TEXT,
  webhook_url VARCHAR(500),
  webhook_secret VARCHAR(255),
  integration_type VARCHAR(50) NOT NULL DEFAULT 'uxboost_api',
  config JSONB NOT NULL DEFAULT '{}',
  is_active BOOLEAN NOT NULL DEFAULT true,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 3.13 Shared Reports
CREATE TABLE IF NOT EXISTS shared_reports (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  synthetic_id VARCHAR(32) NOT NULL,
  shared_by_user_id VARCHAR(255) NOT NULL,
  shared_by_organization_id VARCHAR(255) NOT NULL,
  recipient_first_name VARCHAR(100),
  recipient_last_name VARCHAR(100),
  recipient_email VARCHAR(255) NOT NULL,
  report_type VARCHAR(20) NOT NULL,
  share_url TEXT NOT NULL,
  email_sent BOOLEAN DEFAULT FALSE,
  email_sent_at TIMESTAMP WITH TIME ZONE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 3.14 Widget Configs (with public embed controls)
CREATE TABLE IF NOT EXISTS widget_configs (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  organization_id VARCHAR(255) NOT NULL,
  user_id VARCHAR(255) NOT NULL,
  widget_id VARCHAR(255) NOT NULL UNIQUE,
  name VARCHAR(255) NOT NULL,
  description TEXT,
  widget_type VARCHAR(50) NOT NULL DEFAULT 'ux-analyzer',
  configuration JSONB NOT NULL DEFAULT '{}',
  is_active BOOLEAN NOT NULL DEFAULT true,
  embed_code TEXT,
  allowed_domains TEXT[] NOT NULL DEFAULT '{}',
  domain_validation_enabled BOOLEAN NOT NULL DEFAULT false,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 3.15 Widget Host Configs
CREATE TABLE IF NOT EXISTS widget_host_configs (
  id SERIAL PRIMARY KEY,
  widget_id VARCHAR(255) NOT NULL REFERENCES widget_configs(widget_id) ON DELETE CASCADE,
  host_name VARCHAR(255) NOT NULL,
  host_email VARCHAR(255) NOT NULL,
  bcc_emails TEXT[] DEFAULT '{}',
  notification_settings JSONB NOT NULL DEFAULT '{"emailTemplate": "default", "enableAnalysisComplete": true, "enableLeadNotifications": true}',
  domain VARCHAR(255),
  api_key VARCHAR(255),
  is_active BOOLEAN NOT NULL DEFAULT true,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 3.16 Widget Leads (with organization_id for org filtering)
CREATE TABLE IF NOT EXISTS widget_leads (
  id SERIAL PRIMARY KEY,
  synthetic_id VARCHAR(255) NOT NULL UNIQUE,
  actual_synthetic_id VARCHAR(255),
  organization_id VARCHAR(255),
  domain VARCHAR(255) NOT NULL,
  email VARCHAR(255) NOT NULL,
  name VARCHAR(255),
  company VARCHAR(255),
  phone VARCHAR(50),
  custom_fields JSONB DEFAULT '{}',
  widget_source VARCHAR(255) NOT NULL DEFAULT 'unknown',
  widget_id VARCHAR(255) REFERENCES widget_configs(widget_id) ON DELETE SET NULL,
  host_bcc_email VARCHAR(255),
  host_notified BOOLEAN NOT NULL DEFAULT false,
  submitted_at TIMESTAMP WITH TIME ZONE NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  metadata JSONB DEFAULT '{}'
);

-- 3.17 Widget Analytics
CREATE TABLE IF NOT EXISTS widget_analytics (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  widget_id VARCHAR(255) NOT NULL REFERENCES widget_configs(widget_id) ON DELETE CASCADE,
  organization_id VARCHAR(255) NOT NULL,
  date DATE NOT NULL,
  views INTEGER NOT NULL DEFAULT 0,
  submissions INTEGER NOT NULL DEFAULT 0,
  conversion_rate DECIMAL(5,2) NOT NULL DEFAULT 0.00,
  unique_visitors INTEGER NOT NULL DEFAULT 0,
  bounce_rate DECIMAL(5,2) NOT NULL DEFAULT 0.00,
  avg_time_on_widget INTEGER NOT NULL DEFAULT 0,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  UNIQUE(widget_id, date)
);

-- =========================================
-- 4) Indexes
-- =========================================
CREATE INDEX IF NOT EXISTS idx_settings_org_id ON settings(organization_id);
CREATE INDEX IF NOT EXISTS idx_settings_user_id ON settings(user_id);
CREATE INDEX IF NOT EXISTS idx_settings_key ON settings(setting_key);
CREATE INDEX IF NOT EXISTS idx_settings_category ON settings(category);

CREATE INDEX IF NOT EXISTS idx_projects_org_id ON projects(organization_id);
CREATE INDEX IF NOT EXISTS idx_projects_partner_org_id ON projects(partner_organization_id);

CREATE INDEX IF NOT EXISTS idx_domain_analyses_org_id ON domain_analyses(organization_id);
CREATE INDEX IF NOT EXISTS idx_domain_analyses_user_id ON domain_analyses(user_id);
CREATE INDEX IF NOT EXISTS idx_domain_analyses_domain ON domain_analyses(domain);
CREATE INDEX IF NOT EXISTS idx_domain_analyses_synthetic_id ON domain_analyses(synthetic_id);
CREATE INDEX IF NOT EXISTS idx_domain_analyses_project_id ON domain_analyses(project_id);

CREATE INDEX IF NOT EXISTS idx_audit_rules_org_id ON audit_rules(organization_id);

CREATE INDEX IF NOT EXISTS idx_report_templates_org_id ON report_templates(organization_id);

CREATE INDEX IF NOT EXISTS idx_activity_logs_org_id ON activity_logs(organization_id);
CREATE INDEX IF NOT EXISTS idx_activity_logs_user_id ON activity_logs(user_id);

CREATE INDEX IF NOT EXISTS idx_notifications_user_id ON notifications(user_id);
CREATE INDEX IF NOT EXISTS idx_notifications_org_id ON notifications(organization_id);

CREATE INDEX IF NOT EXISTS idx_usage_tracking_org_id ON usage_tracking(organization_id);
CREATE INDEX IF NOT EXISTS idx_usage_tracking_user_id ON usage_tracking(user_id);

CREATE INDEX IF NOT EXISTS idx_api_keys_organization_id ON api_keys(organization_id);
CREATE INDEX IF NOT EXISTS idx_api_keys_key_hash ON api_keys(key_hash);
CREATE INDEX IF NOT EXISTS idx_api_keys_is_active ON api_keys(is_active);

CREATE INDEX IF NOT EXISTS idx_api_requests_api_key_id ON api_requests(api_key_id);
CREATE INDEX IF NOT EXISTS idx_api_requests_organization_id ON api_requests(organization_id);
CREATE INDEX IF NOT EXISTS idx_api_requests_created_at ON api_requests(created_at);

CREATE INDEX IF NOT EXISTS idx_partner_integrations_organization_id ON partner_integrations(organization_id);
CREATE INDEX IF NOT EXISTS idx_partner_integrations_is_active ON partner_integrations(is_active);

CREATE INDEX IF NOT EXISTS idx_shared_reports_synthetic_id ON shared_reports(synthetic_id);
CREATE INDEX IF NOT EXISTS idx_shared_reports_shared_by_user_id ON shared_reports(shared_by_user_id);
CREATE INDEX IF NOT EXISTS idx_shared_reports_shared_by_org_id ON shared_reports(shared_by_organization_id);
CREATE INDEX IF NOT EXISTS idx_shared_reports_recipient_email ON shared_reports(recipient_email);
CREATE INDEX IF NOT EXISTS idx_shared_reports_created_at ON shared_reports(created_at);

CREATE INDEX IF NOT EXISTS idx_widget_configs_org_id ON widget_configs(organization_id);
CREATE INDEX IF NOT EXISTS idx_widget_configs_widget_type ON widget_configs(widget_type);
CREATE INDEX IF NOT EXISTS idx_widget_host_configs_widget_id ON widget_host_configs(widget_id);
CREATE INDEX IF NOT EXISTS idx_widget_host_configs_is_active ON widget_host_configs(is_active);
CREATE INDEX IF NOT EXISTS idx_widget_leads_widget_id ON widget_leads(widget_id);
CREATE INDEX IF NOT EXISTS idx_widget_leads_org_id ON widget_leads(organization_id);
CREATE INDEX IF NOT EXISTS idx_widget_leads_submitted_at ON widget_leads(submitted_at);
CREATE INDEX IF NOT EXISTS idx_widget_analytics_widget_id ON widget_analytics(widget_id);
CREATE INDEX IF NOT EXISTS idx_widget_analytics_date ON widget_analytics(date);

-- =========================================
-- 5) Enable RLS
-- =========================================
ALTER TABLE settings ENABLE ROW LEVEL SECURITY;
ALTER TABLE projects ENABLE ROW LEVEL SECURITY;
ALTER TABLE domain_analyses ENABLE ROW LEVEL SECURITY;
ALTER TABLE audit_rules ENABLE ROW LEVEL SECURITY;
ALTER TABLE report_templates ENABLE ROW LEVEL SECURITY;
ALTER TABLE white_label_configs ENABLE ROW LEVEL SECURITY;
ALTER TABLE activity_logs ENABLE ROW LEVEL SECURITY;
ALTER TABLE notifications ENABLE ROW LEVEL SECURITY;
ALTER TABLE usage_tracking ENABLE ROW LEVEL SECURITY;
ALTER TABLE api_keys ENABLE ROW LEVEL SECURITY;
ALTER TABLE api_requests ENABLE ROW LEVEL SECURITY;
ALTER TABLE partner_integrations ENABLE ROW LEVEL SECURITY;
ALTER TABLE shared_reports ENABLE ROW LEVEL SECURITY;
ALTER TABLE widget_configs ENABLE ROW LEVEL SECURITY;
ALTER TABLE widget_host_configs ENABLE ROW LEVEL SECURITY;
ALTER TABLE widget_leads ENABLE ROW LEVEL SECURITY;
ALTER TABLE widget_analytics ENABLE ROW LEVEL SECURITY;

-- =========================================
-- 6) Policies
-- =========================================
-- Drop conflicting policies if exist
DO $$ BEGIN
  EXECUTE 'DROP POLICY IF EXISTS "Users can view their organization settings" ON settings';
  EXECUTE 'DROP POLICY IF EXISTS "Users can create settings for their organization" ON settings';
  EXECUTE 'DROP POLICY IF EXISTS "Users can update their organization settings" ON settings';
  EXECUTE 'DROP POLICY IF EXISTS "Users can delete their organization settings" ON settings';
  
  EXECUTE 'DROP POLICY IF EXISTS "Organizations can manage their own projects" ON projects';
  
  EXECUTE 'DROP POLICY IF EXISTS "Users can view analyses for their organization" ON domain_analyses';
  EXECUTE 'DROP POLICY IF EXISTS "Users can create analyses for their organization" ON domain_analyses';
  EXECUTE 'DROP POLICY IF EXISTS "Users can update analyses for their organization" ON domain_analyses';
  EXECUTE 'DROP POLICY IF EXISTS "Users can delete analyses for their organization" ON domain_analyses';
  EXECUTE 'DROP POLICY IF EXISTS "Organizations can manage their own domain analyses" ON domain_analyses';

  EXECUTE 'DROP POLICY IF EXISTS "Users can view organization audit rules" ON audit_rules';
  EXECUTE 'DROP POLICY IF EXISTS "Users can manage organization audit rules" ON audit_rules';

  EXECUTE 'DROP POLICY IF EXISTS "Users can view organization report templates" ON report_templates';
  EXECUTE 'DROP POLICY IF EXISTS "Users can manage organization report templates" ON report_templates';

  EXECUTE 'DROP POLICY IF EXISTS "Users can view organization white label configs" ON white_label_configs';
  EXECUTE 'DROP POLICY IF EXISTS "Users can manage organization white label configs" ON white_label_configs';

  EXECUTE 'DROP POLICY IF EXISTS "Users can view organization activity logs" ON activity_logs';
  EXECUTE 'DROP POLICY IF EXISTS "Users can insert their own activity logs" ON activity_logs';

  EXECUTE 'DROP POLICY IF EXISTS "Users can view their own notifications" ON notifications';
  EXECUTE 'DROP POLICY IF EXISTS "Users can update their own notifications" ON notifications';

  EXECUTE 'DROP POLICY IF EXISTS "Organizations can manage their own usage tracking" ON usage_tracking';

  EXECUTE 'DROP POLICY IF EXISTS "Organizations can manage their own API keys" ON api_keys';

  EXECUTE 'DROP POLICY IF EXISTS "Organizations can view their own API requests" ON api_requests';
  EXECUTE 'DROP POLICY IF EXISTS "Organizations can insert their own API requests" ON api_requests';

  EXECUTE 'DROP POLICY IF EXISTS "Organizations can manage their own partner integrations" ON partner_integrations';

  EXECUTE 'DROP POLICY IF EXISTS "Public can view active widgets" ON widget_configs';
  EXECUTE 'DROP POLICY IF EXISTS "Organizations can view their own widgets" ON widget_configs';
  EXECUTE 'DROP POLICY IF EXISTS "Organizations can manage their own widgets" ON widget_configs';

  EXECUTE 'DROP POLICY IF EXISTS "Public can view host configs" ON widget_host_configs';
  EXECUTE 'DROP POLICY IF EXISTS "Organizations can manage their own host configs" ON widget_host_configs';

  EXECUTE 'DROP POLICY IF EXISTS "Public can insert leads" ON widget_leads';
  EXECUTE 'DROP POLICY IF EXISTS "Organizations can view their own leads" ON widget_leads';

  EXECUTE 'DROP POLICY IF EXISTS "Organizations can view their analytics" ON widget_analytics';
  EXECUTE 'DROP POLICY IF EXISTS "Organizations can manage their analytics" ON widget_analytics';
END $$;

-- Settings
CREATE POLICY "Users can view their organization settings" ON settings
FOR SELECT USING (
  organization_id = current_setting('app.organization_id', true) AND
  (user_id = current_setting('app.user_id', true) OR user_id IS NULL)
);
CREATE POLICY "Users can create settings for their organization" ON settings
FOR INSERT WITH CHECK (
  organization_id = current_setting('app.organization_id', true) AND
  (user_id = current_setting('app.user_id', true) OR user_id IS NULL)
);
CREATE POLICY "Users can update their organization settings" ON settings
FOR UPDATE USING (
  organization_id = current_setting('app.organization_id', true) AND
  (user_id = current_setting('app.user_id', true) OR user_id IS NULL)
);
CREATE POLICY "Users can delete their organization settings" ON settings
FOR DELETE USING (
  organization_id = current_setting('app.organization_id', true) AND
  (user_id = current_setting('app.user_id', true) OR user_id IS NULL)
);

-- Projects
CREATE POLICY "Organizations can manage their own projects" ON projects
FOR ALL USING (
  organization_id = current_setting('app.organization_id', true)::VARCHAR(255)
);

-- Domain analyses
CREATE POLICY "Organizations can manage their own domain analyses" ON domain_analyses
FOR ALL USING (
  organization_id = current_setting('app.organization_id', true)::VARCHAR(255)
);

-- Audit rules
CREATE POLICY "Users can view organization audit rules" ON audit_rules
FOR SELECT USING (
  organization_id = current_setting('app.organization_id', true)
);
CREATE POLICY "Users can manage organization audit rules" ON audit_rules
FOR ALL USING (
  organization_id = current_setting('app.organization_id', true)
);

-- Report templates
CREATE POLICY "Users can view organization report templates" ON report_templates
FOR SELECT USING (
  organization_id = current_setting('app.organization_id', true)
);
CREATE POLICY "Users can manage organization report templates" ON report_templates
FOR ALL USING (
  organization_id = current_setting('app.organization_id', true)
);

-- White label configs
CREATE POLICY "Users can view organization white label configs" ON white_label_configs
FOR SELECT USING (
  organization_id = current_setting('app.organization_id', true)
);
CREATE POLICY "Users can manage organization white label configs" ON white_label_configs
FOR ALL USING (
  organization_id = current_setting('app.organization_id', true)
);

-- Activity logs
CREATE POLICY "Users can view organization activity logs" ON activity_logs
FOR SELECT USING (
  organization_id = current_setting('app.organization_id', true)
);
CREATE POLICY "Users can insert their own activity logs" ON activity_logs
FOR INSERT WITH CHECK (
  organization_id = current_setting('app.organization_id', true)
);

-- Notifications
CREATE POLICY "Users can view their own notifications" ON notifications
FOR SELECT USING (
  organization_id = current_setting('app.organization_id', true) AND
  user_id = current_setting('app.user_id', true)
);
CREATE POLICY "Users can update their own notifications" ON notifications
FOR UPDATE USING (
  organization_id = current_setting('app.organization_id', true) AND
  user_id = current_setting('app.user_id', true)
);

-- Usage tracking
CREATE POLICY "Organizations can manage their own usage tracking" ON usage_tracking
FOR ALL USING (
  organization_id = current_setting('app.organization_id', true)
);

-- API keys
CREATE POLICY "Organizations can manage their own API keys" ON api_keys
FOR ALL USING (
  organization_id = current_setting('app.organization_id', true)
);

-- API requests
CREATE POLICY "Organizations can view their own API requests" ON api_requests
FOR SELECT USING (
  organization_id = current_setting('app.organization_id', true)
);
CREATE POLICY "Organizations can insert their own API requests" ON api_requests
FOR INSERT WITH CHECK (
  organization_id = current_setting('app.organization_id', true)
);

-- Partner integrations
CREATE POLICY "Organizations can manage their own partner integrations" ON partner_integrations
FOR ALL USING (
  organization_id = current_setting('app.organization_id', true)
);

-- Shared reports (view/insert/update limited to org)
DO $$ BEGIN
  EXECUTE 'DROP POLICY IF EXISTS "Organizations can manage their own shared reports" ON shared_reports';
END $$;
CREATE POLICY "Organizations can manage their own shared reports" ON shared_reports
FOR ALL USING (
  shared_by_organization_id = current_setting('app.organization_id', true)
);

-- Widgets: public embed + org management
CREATE POLICY "Public can view active widgets" ON widget_configs
FOR SELECT USING (
  is_active = true
);
COMMENT ON POLICY "Public can view active widgets" ON widget_configs
  IS 'Allows public access to active widgets for external website embedding';

CREATE POLICY "Organizations can view their own widgets" ON widget_configs
FOR SELECT USING (
  organization_id = current_setting('app.organization_id', true)::VARCHAR(255)
);

CREATE POLICY "Organizations can manage their own widgets" ON widget_configs
FOR ALL USING (
  organization_id = current_setting('app.organization_id', true)::VARCHAR(255)
);

CREATE POLICY "Public can view host configs" ON widget_host_configs
FOR SELECT USING (
  is_active = true
);

CREATE POLICY "Organizations can manage their own host configs" ON widget_host_configs
FOR ALL USING (
  widget_id IN (
    SELECT widget_id FROM widget_configs 
    WHERE organization_id = current_setting('app.organization_id', true)::VARCHAR(255)
  )
);

CREATE POLICY "Public can insert leads" ON widget_leads
FOR INSERT WITH CHECK (true);
COMMENT ON POLICY "Public can insert leads" ON widget_leads
  IS 'Allows public insertion of leads from widget forms';

CREATE POLICY "Organizations can view their own leads" ON widget_leads
FOR SELECT USING (
  organization_id = current_setting('app.organization_id', true)::VARCHAR(255)
);

CREATE POLICY "Organizations can view their analytics" ON widget_analytics
FOR SELECT USING (
  organization_id = current_setting('app.organization_id', true)::VARCHAR(255)
);

CREATE POLICY "Organizations can manage their analytics" ON widget_analytics
FOR ALL USING (
  organization_id = current_setting('app.organization_id', true)::VARCHAR(255)
);

-- =========================================
-- 7) Grants for public embed usage
-- =========================================
GRANT SELECT ON widget_configs TO anon;
GRANT SELECT ON widget_host_configs TO anon;
GRANT INSERT ON widget_leads TO anon;

-- =========================================
-- 8) Additional helper functions (requested)
-- =========================================

-- set_org_context(org_id varchar) -> sets only organization context (wrapper)
CREATE OR REPLACE FUNCTION set_org_context(org_id VARCHAR)
RETURNS VOID
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
BEGIN
  PERFORM set_config('app.organization_id', org_id, false);
END;
$$;

-- Overload for set_organization_context with VARCHAR args (calls TEXT version)
CREATE OR REPLACE FUNCTION set_organization_context(org_id VARCHAR, user_id VARCHAR)
RETURNS VOID
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
BEGIN
  PERFORM set_organization_context(org_id::TEXT, user_id::TEXT);
END;
$$;

-- get_settings_by_category(org_id, user_id, category)
-- Returns setting_key, setting_value, setting_type for the given scope
CREATE OR REPLACE FUNCTION get_settings_by_category(
  p_org_id TEXT,
  p_user_id TEXT,
  p_category TEXT
)
RETURNS TABLE(
  setting_key TEXT,
  setting_value JSONB,
  setting_type TEXT
)
LANGUAGE sql
SECURITY DEFINER
STABLE
AS $$
  SELECT s.setting_key::TEXT,
         s.setting_value,
         s.setting_type::TEXT
  FROM settings s
  WHERE s.organization_id = p_org_id
    AND (s.user_id = p_user_id OR s.user_id IS NULL)
    AND s.category = p_category;
$$;

-- upsert_setting: insert/update a setting row for org/user/key
CREATE OR REPLACE FUNCTION upsert_setting(
  p_org_id TEXT,
  p_user_id TEXT,
  p_setting_key TEXT,
  p_setting_value JSONB,
  p_setting_type TEXT DEFAULT 'user',
  p_category TEXT DEFAULT 'general'
)
RETURNS VOID
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
BEGIN
  INSERT INTO settings (
    organization_id,
    user_id,
    setting_key,
    setting_value,
    setting_type,
    category,
    created_at,
    updated_at
  ) VALUES (
    p_org_id,
    p_user_id,
    p_setting_key,
    p_setting_value,
    p_setting_type,
    p_category,
    NOW(),
    NOW()
  )
  ON CONFLICT (organization_id, user_id, setting_key)
  DO UPDATE SET
    setting_value = EXCLUDED.setting_value,
    setting_type = EXCLUDED.setting_type,
    category = EXCLUDED.category,
    updated_at = NOW();
END;
$$;

-- End of migration
