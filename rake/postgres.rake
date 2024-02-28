namespace :postgresql do
  file_name      = SQL_FILE_FORMAT % %w( postgresql )
  timestamp_file = 'Artworks.json'

  desc 'Clean generated SQL file for PostgreSQL'
  task :clean do
    rm Rake::FileList[file_name]
  end

  desc 'Switch to default branch'
  task :checkout_default_branch do
    sh %(git checkout #{DEFAULT_BRANCH})
  end

  desc 'Create commit with sql file'
  task :commit => file_name do
    puts file_name
    if `git status --short`.length > 0
      commit_date = Time.parse(upstream_tag).strftime('%B %-d. %Y')
      sh %(git add #{file_name})
      sh %(git commit -m "SQL: Postgres #{commit_date} updates" #{file_name})
      sh %(git tag #{release_tag})
    end
  end

  task :default => [ 'upstream:default', :commit ]
end
