def upstream_tag
  tag_glob      = '*20[0-9][0-9]-[01][0-9]-[0-3][0-9]'
  upstream_tag  = %x{git describe --match '#{tag_glob}' --tags --abbrev=0}
  upstream_tag.gsub(%r{[^\d-]+}, '')
end

def release_tag
  "sql-release-%s" % [ upstream_tag ]
end
