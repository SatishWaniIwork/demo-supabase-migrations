drop policy "Users can insert their own activity logs" on "public"."activity_logs";

drop policy "Users can view organization activity logs" on "public"."activity_logs";

drop policy "Organizations can manage their own API keys" on "public"."api_keys";

drop policy "Organizations can insert their own API requests" on "public"."api_requests";

drop policy "Organizations can view their own API requests" on "public"."api_requests";

drop policy "Users can manage organization audit rules" on "public"."audit_rules";

drop policy "Users can view organization audit rules" on "public"."audit_rules";

drop policy "Organizations can manage their own domain analyses" on "public"."domain_analyses";

drop policy "Users can update their own notifications" on "public"."notifications";

drop policy "Users can view their own notifications" on "public"."notifications";

drop policy "Organizations can manage their own partner integrations" on "public"."partner_integrations";

drop policy "Organizations can manage their own projects" on "public"."projects";

drop policy "Users can manage organization report templates" on "public"."report_templates";

drop policy "Users can view organization report templates" on "public"."report_templates";

drop policy "Users can create settings for their organization" on "public"."settings";

drop policy "Users can delete their organization settings" on "public"."settings";

drop policy "Users can update their organization settings" on "public"."settings";

drop policy "Users can view their organization settings" on "public"."settings";

drop policy "Organizations can manage their own shared reports" on "public"."shared_reports";

drop policy "Organizations can manage their own usage tracking" on "public"."usage_tracking";

drop policy "Users can manage organization white label configs" on "public"."white_label_configs";

drop policy "Users can view organization white label configs" on "public"."white_label_configs";

drop policy "Organizations can manage their analytics" on "public"."widget_analytics";

drop policy "Organizations can view their analytics" on "public"."widget_analytics";

drop policy "Organizations can manage their own widgets" on "public"."widget_configs";

drop policy "Organizations can view their own widgets" on "public"."widget_configs";

drop policy "Public can view active widgets" on "public"."widget_configs";

drop policy "Organizations can manage their own host configs" on "public"."widget_host_configs";

drop policy "Public can view host configs" on "public"."widget_host_configs";

drop policy "Organizations can view their own leads" on "public"."widget_leads";

drop policy "Public can insert leads" on "public"."widget_leads";

revoke delete on table "public"."activity_logs" from "anon";

revoke insert on table "public"."activity_logs" from "anon";

revoke references on table "public"."activity_logs" from "anon";

revoke select on table "public"."activity_logs" from "anon";

revoke trigger on table "public"."activity_logs" from "anon";

revoke truncate on table "public"."activity_logs" from "anon";

revoke update on table "public"."activity_logs" from "anon";

revoke delete on table "public"."activity_logs" from "authenticated";

revoke insert on table "public"."activity_logs" from "authenticated";

revoke references on table "public"."activity_logs" from "authenticated";

revoke select on table "public"."activity_logs" from "authenticated";

revoke trigger on table "public"."activity_logs" from "authenticated";

revoke truncate on table "public"."activity_logs" from "authenticated";

revoke update on table "public"."activity_logs" from "authenticated";

revoke delete on table "public"."activity_logs" from "service_role";

revoke insert on table "public"."activity_logs" from "service_role";

revoke references on table "public"."activity_logs" from "service_role";

revoke select on table "public"."activity_logs" from "service_role";

revoke trigger on table "public"."activity_logs" from "service_role";

revoke truncate on table "public"."activity_logs" from "service_role";

revoke update on table "public"."activity_logs" from "service_role";

revoke delete on table "public"."api_keys" from "anon";

revoke insert on table "public"."api_keys" from "anon";

revoke references on table "public"."api_keys" from "anon";

revoke select on table "public"."api_keys" from "anon";

revoke trigger on table "public"."api_keys" from "anon";

revoke truncate on table "public"."api_keys" from "anon";

revoke update on table "public"."api_keys" from "anon";

revoke delete on table "public"."api_keys" from "authenticated";

revoke insert on table "public"."api_keys" from "authenticated";

revoke references on table "public"."api_keys" from "authenticated";

revoke select on table "public"."api_keys" from "authenticated";

revoke trigger on table "public"."api_keys" from "authenticated";

revoke truncate on table "public"."api_keys" from "authenticated";

revoke update on table "public"."api_keys" from "authenticated";

revoke delete on table "public"."api_keys" from "service_role";

revoke insert on table "public"."api_keys" from "service_role";

revoke references on table "public"."api_keys" from "service_role";

revoke select on table "public"."api_keys" from "service_role";

revoke trigger on table "public"."api_keys" from "service_role";

revoke truncate on table "public"."api_keys" from "service_role";

revoke update on table "public"."api_keys" from "service_role";

revoke delete on table "public"."api_requests" from "anon";

revoke insert on table "public"."api_requests" from "anon";

revoke references on table "public"."api_requests" from "anon";

revoke select on table "public"."api_requests" from "anon";

revoke trigger on table "public"."api_requests" from "anon";

revoke truncate on table "public"."api_requests" from "anon";

revoke update on table "public"."api_requests" from "anon";

revoke delete on table "public"."api_requests" from "authenticated";

revoke insert on table "public"."api_requests" from "authenticated";

revoke references on table "public"."api_requests" from "authenticated";

revoke select on table "public"."api_requests" from "authenticated";

revoke trigger on table "public"."api_requests" from "authenticated";

revoke truncate on table "public"."api_requests" from "authenticated";

revoke update on table "public"."api_requests" from "authenticated";

revoke delete on table "public"."api_requests" from "service_role";

revoke insert on table "public"."api_requests" from "service_role";

revoke references on table "public"."api_requests" from "service_role";

revoke select on table "public"."api_requests" from "service_role";

revoke trigger on table "public"."api_requests" from "service_role";

revoke truncate on table "public"."api_requests" from "service_role";

revoke update on table "public"."api_requests" from "service_role";

revoke delete on table "public"."audit_rules" from "anon";

revoke insert on table "public"."audit_rules" from "anon";

revoke references on table "public"."audit_rules" from "anon";

revoke select on table "public"."audit_rules" from "anon";

revoke trigger on table "public"."audit_rules" from "anon";

revoke truncate on table "public"."audit_rules" from "anon";

revoke update on table "public"."audit_rules" from "anon";

revoke delete on table "public"."audit_rules" from "authenticated";

revoke insert on table "public"."audit_rules" from "authenticated";

revoke references on table "public"."audit_rules" from "authenticated";

revoke select on table "public"."audit_rules" from "authenticated";

revoke trigger on table "public"."audit_rules" from "authenticated";

revoke truncate on table "public"."audit_rules" from "authenticated";

revoke update on table "public"."audit_rules" from "authenticated";

revoke delete on table "public"."audit_rules" from "service_role";

revoke insert on table "public"."audit_rules" from "service_role";

revoke references on table "public"."audit_rules" from "service_role";

revoke select on table "public"."audit_rules" from "service_role";

revoke trigger on table "public"."audit_rules" from "service_role";

revoke truncate on table "public"."audit_rules" from "service_role";

revoke update on table "public"."audit_rules" from "service_role";

revoke delete on table "public"."domain_analyses" from "anon";

revoke insert on table "public"."domain_analyses" from "anon";

revoke references on table "public"."domain_analyses" from "anon";

revoke select on table "public"."domain_analyses" from "anon";

revoke trigger on table "public"."domain_analyses" from "anon";

revoke truncate on table "public"."domain_analyses" from "anon";

revoke update on table "public"."domain_analyses" from "anon";

revoke delete on table "public"."domain_analyses" from "authenticated";

revoke insert on table "public"."domain_analyses" from "authenticated";

revoke references on table "public"."domain_analyses" from "authenticated";

revoke select on table "public"."domain_analyses" from "authenticated";

revoke trigger on table "public"."domain_analyses" from "authenticated";

revoke truncate on table "public"."domain_analyses" from "authenticated";

revoke update on table "public"."domain_analyses" from "authenticated";

revoke delete on table "public"."domain_analyses" from "service_role";

revoke insert on table "public"."domain_analyses" from "service_role";

revoke references on table "public"."domain_analyses" from "service_role";

revoke select on table "public"."domain_analyses" from "service_role";

revoke trigger on table "public"."domain_analyses" from "service_role";

revoke truncate on table "public"."domain_analyses" from "service_role";

revoke update on table "public"."domain_analyses" from "service_role";

revoke delete on table "public"."notifications" from "anon";

revoke insert on table "public"."notifications" from "anon";

revoke references on table "public"."notifications" from "anon";

revoke select on table "public"."notifications" from "anon";

revoke trigger on table "public"."notifications" from "anon";

revoke truncate on table "public"."notifications" from "anon";

revoke update on table "public"."notifications" from "anon";

revoke delete on table "public"."notifications" from "authenticated";

revoke insert on table "public"."notifications" from "authenticated";

revoke references on table "public"."notifications" from "authenticated";

revoke select on table "public"."notifications" from "authenticated";

revoke trigger on table "public"."notifications" from "authenticated";

revoke truncate on table "public"."notifications" from "authenticated";

revoke update on table "public"."notifications" from "authenticated";

revoke delete on table "public"."notifications" from "service_role";

revoke insert on table "public"."notifications" from "service_role";

revoke references on table "public"."notifications" from "service_role";

revoke select on table "public"."notifications" from "service_role";

revoke trigger on table "public"."notifications" from "service_role";

revoke truncate on table "public"."notifications" from "service_role";

revoke update on table "public"."notifications" from "service_role";

revoke delete on table "public"."partner_integrations" from "anon";

revoke insert on table "public"."partner_integrations" from "anon";

revoke references on table "public"."partner_integrations" from "anon";

revoke select on table "public"."partner_integrations" from "anon";

revoke trigger on table "public"."partner_integrations" from "anon";

revoke truncate on table "public"."partner_integrations" from "anon";

revoke update on table "public"."partner_integrations" from "anon";

revoke delete on table "public"."partner_integrations" from "authenticated";

revoke insert on table "public"."partner_integrations" from "authenticated";

revoke references on table "public"."partner_integrations" from "authenticated";

revoke select on table "public"."partner_integrations" from "authenticated";

revoke trigger on table "public"."partner_integrations" from "authenticated";

revoke truncate on table "public"."partner_integrations" from "authenticated";

revoke update on table "public"."partner_integrations" from "authenticated";

revoke delete on table "public"."partner_integrations" from "service_role";

revoke insert on table "public"."partner_integrations" from "service_role";

revoke references on table "public"."partner_integrations" from "service_role";

revoke select on table "public"."partner_integrations" from "service_role";

revoke trigger on table "public"."partner_integrations" from "service_role";

revoke truncate on table "public"."partner_integrations" from "service_role";

revoke update on table "public"."partner_integrations" from "service_role";

revoke delete on table "public"."projects" from "anon";

revoke insert on table "public"."projects" from "anon";

revoke references on table "public"."projects" from "anon";

revoke select on table "public"."projects" from "anon";

revoke trigger on table "public"."projects" from "anon";

revoke truncate on table "public"."projects" from "anon";

revoke update on table "public"."projects" from "anon";

revoke delete on table "public"."projects" from "authenticated";

revoke insert on table "public"."projects" from "authenticated";

revoke references on table "public"."projects" from "authenticated";

revoke select on table "public"."projects" from "authenticated";

revoke trigger on table "public"."projects" from "authenticated";

revoke truncate on table "public"."projects" from "authenticated";

revoke update on table "public"."projects" from "authenticated";

revoke delete on table "public"."projects" from "service_role";

revoke insert on table "public"."projects" from "service_role";

revoke references on table "public"."projects" from "service_role";

revoke select on table "public"."projects" from "service_role";

revoke trigger on table "public"."projects" from "service_role";

revoke truncate on table "public"."projects" from "service_role";

revoke update on table "public"."projects" from "service_role";

revoke delete on table "public"."report_templates" from "anon";

revoke insert on table "public"."report_templates" from "anon";

revoke references on table "public"."report_templates" from "anon";

revoke select on table "public"."report_templates" from "anon";

revoke trigger on table "public"."report_templates" from "anon";

revoke truncate on table "public"."report_templates" from "anon";

revoke update on table "public"."report_templates" from "anon";

revoke delete on table "public"."report_templates" from "authenticated";

revoke insert on table "public"."report_templates" from "authenticated";

revoke references on table "public"."report_templates" from "authenticated";

revoke select on table "public"."report_templates" from "authenticated";

revoke trigger on table "public"."report_templates" from "authenticated";

revoke truncate on table "public"."report_templates" from "authenticated";

revoke update on table "public"."report_templates" from "authenticated";

revoke delete on table "public"."report_templates" from "service_role";

revoke insert on table "public"."report_templates" from "service_role";

revoke references on table "public"."report_templates" from "service_role";

revoke select on table "public"."report_templates" from "service_role";

revoke trigger on table "public"."report_templates" from "service_role";

revoke truncate on table "public"."report_templates" from "service_role";

revoke update on table "public"."report_templates" from "service_role";

revoke delete on table "public"."settings" from "anon";

revoke insert on table "public"."settings" from "anon";

revoke references on table "public"."settings" from "anon";

revoke select on table "public"."settings" from "anon";

revoke trigger on table "public"."settings" from "anon";

revoke truncate on table "public"."settings" from "anon";

revoke update on table "public"."settings" from "anon";

revoke delete on table "public"."settings" from "authenticated";

revoke insert on table "public"."settings" from "authenticated";

revoke references on table "public"."settings" from "authenticated";

revoke select on table "public"."settings" from "authenticated";

revoke trigger on table "public"."settings" from "authenticated";

revoke truncate on table "public"."settings" from "authenticated";

revoke update on table "public"."settings" from "authenticated";

revoke delete on table "public"."settings" from "service_role";

revoke insert on table "public"."settings" from "service_role";

revoke references on table "public"."settings" from "service_role";

revoke select on table "public"."settings" from "service_role";

revoke trigger on table "public"."settings" from "service_role";

revoke truncate on table "public"."settings" from "service_role";

revoke update on table "public"."settings" from "service_role";

revoke delete on table "public"."shared_reports" from "anon";

revoke insert on table "public"."shared_reports" from "anon";

revoke references on table "public"."shared_reports" from "anon";

revoke select on table "public"."shared_reports" from "anon";

revoke trigger on table "public"."shared_reports" from "anon";

revoke truncate on table "public"."shared_reports" from "anon";

revoke update on table "public"."shared_reports" from "anon";

revoke delete on table "public"."shared_reports" from "authenticated";

revoke insert on table "public"."shared_reports" from "authenticated";

revoke references on table "public"."shared_reports" from "authenticated";

revoke select on table "public"."shared_reports" from "authenticated";

revoke trigger on table "public"."shared_reports" from "authenticated";

revoke truncate on table "public"."shared_reports" from "authenticated";

revoke update on table "public"."shared_reports" from "authenticated";

revoke delete on table "public"."shared_reports" from "service_role";

revoke insert on table "public"."shared_reports" from "service_role";

revoke references on table "public"."shared_reports" from "service_role";

revoke select on table "public"."shared_reports" from "service_role";

revoke trigger on table "public"."shared_reports" from "service_role";

revoke truncate on table "public"."shared_reports" from "service_role";

revoke update on table "public"."shared_reports" from "service_role";

revoke delete on table "public"."usage_tracking" from "anon";

revoke insert on table "public"."usage_tracking" from "anon";

revoke references on table "public"."usage_tracking" from "anon";

revoke select on table "public"."usage_tracking" from "anon";

revoke trigger on table "public"."usage_tracking" from "anon";

revoke truncate on table "public"."usage_tracking" from "anon";

revoke update on table "public"."usage_tracking" from "anon";

revoke delete on table "public"."usage_tracking" from "authenticated";

revoke insert on table "public"."usage_tracking" from "authenticated";

revoke references on table "public"."usage_tracking" from "authenticated";

revoke select on table "public"."usage_tracking" from "authenticated";

revoke trigger on table "public"."usage_tracking" from "authenticated";

revoke truncate on table "public"."usage_tracking" from "authenticated";

revoke update on table "public"."usage_tracking" from "authenticated";

revoke delete on table "public"."usage_tracking" from "service_role";

revoke insert on table "public"."usage_tracking" from "service_role";

revoke references on table "public"."usage_tracking" from "service_role";

revoke select on table "public"."usage_tracking" from "service_role";

revoke trigger on table "public"."usage_tracking" from "service_role";

revoke truncate on table "public"."usage_tracking" from "service_role";

revoke update on table "public"."usage_tracking" from "service_role";

revoke delete on table "public"."white_label_configs" from "anon";

revoke insert on table "public"."white_label_configs" from "anon";

revoke references on table "public"."white_label_configs" from "anon";

revoke select on table "public"."white_label_configs" from "anon";

revoke trigger on table "public"."white_label_configs" from "anon";

revoke truncate on table "public"."white_label_configs" from "anon";

revoke update on table "public"."white_label_configs" from "anon";

revoke delete on table "public"."white_label_configs" from "authenticated";

revoke insert on table "public"."white_label_configs" from "authenticated";

revoke references on table "public"."white_label_configs" from "authenticated";

revoke select on table "public"."white_label_configs" from "authenticated";

revoke trigger on table "public"."white_label_configs" from "authenticated";

revoke truncate on table "public"."white_label_configs" from "authenticated";

revoke update on table "public"."white_label_configs" from "authenticated";

revoke delete on table "public"."white_label_configs" from "service_role";

revoke insert on table "public"."white_label_configs" from "service_role";

revoke references on table "public"."white_label_configs" from "service_role";

revoke select on table "public"."white_label_configs" from "service_role";

revoke trigger on table "public"."white_label_configs" from "service_role";

revoke truncate on table "public"."white_label_configs" from "service_role";

revoke update on table "public"."white_label_configs" from "service_role";

revoke delete on table "public"."widget_analytics" from "anon";

revoke insert on table "public"."widget_analytics" from "anon";

revoke references on table "public"."widget_analytics" from "anon";

revoke select on table "public"."widget_analytics" from "anon";

revoke trigger on table "public"."widget_analytics" from "anon";

revoke truncate on table "public"."widget_analytics" from "anon";

revoke update on table "public"."widget_analytics" from "anon";

revoke delete on table "public"."widget_analytics" from "authenticated";

revoke insert on table "public"."widget_analytics" from "authenticated";

revoke references on table "public"."widget_analytics" from "authenticated";

revoke select on table "public"."widget_analytics" from "authenticated";

revoke trigger on table "public"."widget_analytics" from "authenticated";

revoke truncate on table "public"."widget_analytics" from "authenticated";

revoke update on table "public"."widget_analytics" from "authenticated";

revoke delete on table "public"."widget_analytics" from "service_role";

revoke insert on table "public"."widget_analytics" from "service_role";

revoke references on table "public"."widget_analytics" from "service_role";

revoke select on table "public"."widget_analytics" from "service_role";

revoke trigger on table "public"."widget_analytics" from "service_role";

revoke truncate on table "public"."widget_analytics" from "service_role";

revoke update on table "public"."widget_analytics" from "service_role";

revoke delete on table "public"."widget_configs" from "anon";

revoke insert on table "public"."widget_configs" from "anon";

revoke references on table "public"."widget_configs" from "anon";

revoke select on table "public"."widget_configs" from "anon";

revoke trigger on table "public"."widget_configs" from "anon";

revoke truncate on table "public"."widget_configs" from "anon";

revoke update on table "public"."widget_configs" from "anon";

revoke delete on table "public"."widget_configs" from "authenticated";

revoke insert on table "public"."widget_configs" from "authenticated";

revoke references on table "public"."widget_configs" from "authenticated";

revoke select on table "public"."widget_configs" from "authenticated";

revoke trigger on table "public"."widget_configs" from "authenticated";

revoke truncate on table "public"."widget_configs" from "authenticated";

revoke update on table "public"."widget_configs" from "authenticated";

revoke delete on table "public"."widget_configs" from "service_role";

revoke insert on table "public"."widget_configs" from "service_role";

revoke references on table "public"."widget_configs" from "service_role";

revoke select on table "public"."widget_configs" from "service_role";

revoke trigger on table "public"."widget_configs" from "service_role";

revoke truncate on table "public"."widget_configs" from "service_role";

revoke update on table "public"."widget_configs" from "service_role";

revoke delete on table "public"."widget_host_configs" from "anon";

revoke insert on table "public"."widget_host_configs" from "anon";

revoke references on table "public"."widget_host_configs" from "anon";

revoke select on table "public"."widget_host_configs" from "anon";

revoke trigger on table "public"."widget_host_configs" from "anon";

revoke truncate on table "public"."widget_host_configs" from "anon";

revoke update on table "public"."widget_host_configs" from "anon";

revoke delete on table "public"."widget_host_configs" from "authenticated";

revoke insert on table "public"."widget_host_configs" from "authenticated";

revoke references on table "public"."widget_host_configs" from "authenticated";

revoke select on table "public"."widget_host_configs" from "authenticated";

revoke trigger on table "public"."widget_host_configs" from "authenticated";

revoke truncate on table "public"."widget_host_configs" from "authenticated";

revoke update on table "public"."widget_host_configs" from "authenticated";

revoke delete on table "public"."widget_host_configs" from "service_role";

revoke insert on table "public"."widget_host_configs" from "service_role";

revoke references on table "public"."widget_host_configs" from "service_role";

revoke select on table "public"."widget_host_configs" from "service_role";

revoke trigger on table "public"."widget_host_configs" from "service_role";

revoke truncate on table "public"."widget_host_configs" from "service_role";

revoke update on table "public"."widget_host_configs" from "service_role";

revoke delete on table "public"."widget_leads" from "anon";

revoke insert on table "public"."widget_leads" from "anon";

revoke references on table "public"."widget_leads" from "anon";

revoke select on table "public"."widget_leads" from "anon";

revoke trigger on table "public"."widget_leads" from "anon";

revoke truncate on table "public"."widget_leads" from "anon";

revoke update on table "public"."widget_leads" from "anon";

revoke delete on table "public"."widget_leads" from "authenticated";

revoke insert on table "public"."widget_leads" from "authenticated";

revoke references on table "public"."widget_leads" from "authenticated";

revoke select on table "public"."widget_leads" from "authenticated";

revoke trigger on table "public"."widget_leads" from "authenticated";

revoke truncate on table "public"."widget_leads" from "authenticated";

revoke update on table "public"."widget_leads" from "authenticated";

revoke delete on table "public"."widget_leads" from "service_role";

revoke insert on table "public"."widget_leads" from "service_role";

revoke references on table "public"."widget_leads" from "service_role";

revoke select on table "public"."widget_leads" from "service_role";

revoke trigger on table "public"."widget_leads" from "service_role";

revoke truncate on table "public"."widget_leads" from "service_role";

revoke update on table "public"."widget_leads" from "service_role";

alter table "public"."api_keys" drop constraint "api_keys_key_hash_key";

alter table "public"."api_requests" drop constraint "api_requests_api_key_id_fkey";

alter table "public"."domain_analyses" drop constraint "domain_analyses_project_id_fkey";

alter table "public"."domain_analyses" drop constraint "domain_analyses_synthetic_id_key";

alter table "public"."settings" drop constraint "settings_organization_id_user_id_setting_key_key";

alter table "public"."widget_analytics" drop constraint "widget_analytics_widget_id_date_key";

alter table "public"."widget_analytics" drop constraint "widget_analytics_widget_id_fkey";

alter table "public"."widget_configs" drop constraint "widget_configs_widget_id_key";

alter table "public"."widget_host_configs" drop constraint "widget_host_configs_widget_id_fkey";

alter table "public"."widget_leads" drop constraint "widget_leads_synthetic_id_key";

alter table "public"."widget_leads" drop constraint "widget_leads_widget_id_fkey";

drop function if exists "public"."get_current_organization_id"();

drop function if exists "public"."get_current_user_id"();

drop function if exists "public"."get_settings_by_category"(p_org_id text, p_user_id text, p_category text);

drop function if exists "public"."set_org_context"(org_id character varying);

drop function if exists "public"."set_organization_context"(org_id character varying, user_id character varying);

drop function if exists "public"."set_organization_context"(org_id text, user_id text);

drop function if exists "public"."upsert_setting"(p_org_id text, p_user_id text, p_setting_key text, p_setting_value jsonb, p_setting_type text, p_category text);

alter table "public"."activity_logs" drop constraint "activity_logs_pkey";

alter table "public"."api_keys" drop constraint "api_keys_pkey";

alter table "public"."api_requests" drop constraint "api_requests_pkey";

alter table "public"."audit_rules" drop constraint "audit_rules_pkey";

alter table "public"."domain_analyses" drop constraint "domain_analyses_pkey";

alter table "public"."notifications" drop constraint "notifications_pkey";

alter table "public"."partner_integrations" drop constraint "partner_integrations_pkey";

alter table "public"."projects" drop constraint "projects_pkey";

alter table "public"."report_templates" drop constraint "report_templates_pkey";

alter table "public"."settings" drop constraint "settings_pkey";

alter table "public"."shared_reports" drop constraint "shared_reports_pkey";

alter table "public"."usage_tracking" drop constraint "usage_tracking_pkey";

alter table "public"."white_label_configs" drop constraint "white_label_configs_pkey";

alter table "public"."widget_analytics" drop constraint "widget_analytics_pkey";

alter table "public"."widget_configs" drop constraint "widget_configs_pkey";

alter table "public"."widget_host_configs" drop constraint "widget_host_configs_pkey";

alter table "public"."widget_leads" drop constraint "widget_leads_pkey";

drop index if exists "public"."activity_logs_pkey";

drop index if exists "public"."api_keys_key_hash_key";

drop index if exists "public"."api_keys_pkey";

drop index if exists "public"."api_requests_pkey";

drop index if exists "public"."audit_rules_pkey";

drop index if exists "public"."domain_analyses_pkey";

drop index if exists "public"."domain_analyses_synthetic_id_key";

drop index if exists "public"."idx_activity_logs_org_id";

drop index if exists "public"."idx_activity_logs_user_id";

drop index if exists "public"."idx_api_keys_is_active";

drop index if exists "public"."idx_api_keys_key_hash";

drop index if exists "public"."idx_api_keys_organization_id";

drop index if exists "public"."idx_api_requests_api_key_id";

drop index if exists "public"."idx_api_requests_created_at";

drop index if exists "public"."idx_api_requests_organization_id";

drop index if exists "public"."idx_audit_rules_org_id";

drop index if exists "public"."idx_domain_analyses_domain";

drop index if exists "public"."idx_domain_analyses_org_id";

drop index if exists "public"."idx_domain_analyses_project_id";

drop index if exists "public"."idx_domain_analyses_synthetic_id";

drop index if exists "public"."idx_domain_analyses_user_id";

drop index if exists "public"."idx_notifications_org_id";

drop index if exists "public"."idx_notifications_user_id";

drop index if exists "public"."idx_partner_integrations_is_active";

drop index if exists "public"."idx_partner_integrations_organization_id";

drop index if exists "public"."idx_projects_org_id";

drop index if exists "public"."idx_projects_partner_org_id";

drop index if exists "public"."idx_report_templates_org_id";

drop index if exists "public"."idx_settings_category";

drop index if exists "public"."idx_settings_key";

drop index if exists "public"."idx_settings_org_id";

drop index if exists "public"."idx_settings_user_id";

drop index if exists "public"."idx_shared_reports_created_at";

drop index if exists "public"."idx_shared_reports_recipient_email";

drop index if exists "public"."idx_shared_reports_shared_by_org_id";

drop index if exists "public"."idx_shared_reports_shared_by_user_id";

drop index if exists "public"."idx_shared_reports_synthetic_id";

drop index if exists "public"."idx_usage_tracking_org_id";

drop index if exists "public"."idx_usage_tracking_user_id";

drop index if exists "public"."idx_widget_analytics_date";

drop index if exists "public"."idx_widget_analytics_widget_id";

drop index if exists "public"."idx_widget_configs_org_id";

drop index if exists "public"."idx_widget_configs_widget_type";

drop index if exists "public"."idx_widget_host_configs_is_active";

drop index if exists "public"."idx_widget_host_configs_widget_id";

drop index if exists "public"."idx_widget_leads_org_id";

drop index if exists "public"."idx_widget_leads_submitted_at";

drop index if exists "public"."idx_widget_leads_widget_id";

drop index if exists "public"."notifications_pkey";

drop index if exists "public"."partner_integrations_pkey";

drop index if exists "public"."projects_pkey";

drop index if exists "public"."report_templates_pkey";

drop index if exists "public"."settings_organization_id_user_id_setting_key_key";

drop index if exists "public"."settings_pkey";

drop index if exists "public"."shared_reports_pkey";

drop index if exists "public"."usage_tracking_pkey";

drop index if exists "public"."white_label_configs_pkey";

drop index if exists "public"."widget_analytics_pkey";

drop index if exists "public"."widget_analytics_widget_id_date_key";

drop index if exists "public"."widget_configs_pkey";

drop index if exists "public"."widget_configs_widget_id_key";

drop index if exists "public"."widget_host_configs_pkey";

drop index if exists "public"."widget_leads_pkey";

drop index if exists "public"."widget_leads_synthetic_id_key";

drop table "public"."activity_logs";

drop table "public"."api_keys";

drop table "public"."api_requests";

drop table "public"."audit_rules";

drop table "public"."domain_analyses";

drop table "public"."notifications";

drop table "public"."partner_integrations";

drop table "public"."projects";

drop table "public"."report_templates";

drop table "public"."settings";

drop table "public"."shared_reports";

drop table "public"."usage_tracking";

drop table "public"."white_label_configs";

drop table "public"."widget_analytics";

drop table "public"."widget_configs";

drop table "public"."widget_host_configs";

drop table "public"."widget_leads";

create table "public"."posts" (
    "id" bigint generated by default as identity not null,
    "created_at" timestamp with time zone not null default now(),
    "title" text
);


alter table "public"."posts" enable row level security;

drop sequence if exists "public"."widget_host_configs_id_seq";

drop sequence if exists "public"."widget_leads_id_seq";

CREATE UNIQUE INDEX posts_pkey ON public.posts USING btree (id);

alter table "public"."posts" add constraint "posts_pkey" PRIMARY KEY using index "posts_pkey";

grant delete on table "public"."posts" to "anon";

grant insert on table "public"."posts" to "anon";

grant references on table "public"."posts" to "anon";

grant select on table "public"."posts" to "anon";

grant trigger on table "public"."posts" to "anon";

grant truncate on table "public"."posts" to "anon";

grant update on table "public"."posts" to "anon";

grant delete on table "public"."posts" to "authenticated";

grant insert on table "public"."posts" to "authenticated";

grant references on table "public"."posts" to "authenticated";

grant select on table "public"."posts" to "authenticated";

grant trigger on table "public"."posts" to "authenticated";

grant truncate on table "public"."posts" to "authenticated";

grant update on table "public"."posts" to "authenticated";

grant delete on table "public"."posts" to "service_role";

grant insert on table "public"."posts" to "service_role";

grant references on table "public"."posts" to "service_role";

grant select on table "public"."posts" to "service_role";

grant trigger on table "public"."posts" to "service_role";

grant truncate on table "public"."posts" to "service_role";

grant update on table "public"."posts" to "service_role";


