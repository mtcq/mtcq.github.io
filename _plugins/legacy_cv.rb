require "fileutils"

# Keep links to the original CV filename working whenever the long CV is replaced.
Jekyll::Hooks.register :site, :post_write do |site|
  current_cv = site.in_dest_dir("assets/CV/cvMTQ-long.pdf")
  legacy_cv = site.in_dest_dir("assets/pdf/cvMTQ.pdf")
  FileUtils.mkdir_p(File.dirname(legacy_cv))
  FileUtils.cp(current_cv, legacy_cv)
end
