require "active_support/core_ext/integer/time"

Rails.application.configure do
  # Settings specified here will take precedence over those in config/application.rb.

  # コード変更を即時反映（サーバー再起動不要）
  config.enable_reloading = true

  # アプリ起動時に全コードを読み込まない
  config.eager_load = false

  # エラーをブラウザに詳細表示
  config.consider_all_requests_local = true

  # サーバータイミング情報を有効化
  config.server_timing = true

  # --- キャッシュ設定 ---
  # `rails dev:cache` を実行してキャッシュON/OFFを切り替え可能
  if Rails.root.join("tmp/caching-dev.txt").exist?
    config.action_controller.perform_caching = true
    config.action_controller.enable_fragment_cache_logging = true
    config.public_file_server.headers = {
      "Cache-Control" => "public, max-age=#{2.days.to_i}"
    }
  else
    config.action_controller.perform_caching = false
  end

  # キャッシュをメモリ上に保存
  config.cache_store = :memory_store

  # --- ストレージ設定 ---
  # アップロードファイルをローカルに保存
  config.active_storage.service = :local

  # --- メール設定 ---
  config.action_mailer.raise_delivery_errors = false
  config.action_mailer.perform_caching = false
  config.action_mailer.default_url_options = { host: "localhost", port: 3000 }

  # --- デバッグ・ログ設定 ---
  config.active_support.deprecation = :log
  config.active_record.migration_error = :page_load
  config.active_record.verbose_query_logs = true
  config.active_record.query_log_tags_enabled = true
  config.active_job.verbose_enqueue_logs = true

  # --- i18n（翻訳）設定 ---
  # config.i18n.raise_on_missing_translations = true

  # ビューに対応するテンプレートのファイル名を注釈として表示
  config.action_view.annotate_rendered_view_with_filenames = true

  # before_actionのonly/except指定ミスを検出
  config.action_controller.raise_on_missing_callback_actions = true

  # --- Cloud9用設定 ---
  # Cloud9のURL（*.vfs.cloud9.us-east-1.amazonaws.com）を許可
  config.hosts << /[a-z0-9\-]+\.vfs\.cloud9\.us\-east\-1\.amazonaws\.com/

  # 必要なら、特定のCloud9インスタンスだけ許可することも可能：
  # config.hosts << "aaf7ff288d41411993de38d90fbf4f38.vfs.cloud9.us-east-1.amazonaws.com"

  # --- 生成ファイルへのRuboCop自動補正（任意） ---
  # config.generators.apply_rubocop_autocorrect_after_generate!
end
