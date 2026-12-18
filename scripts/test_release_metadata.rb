# frozen_string_literal: true

require "fileutils"
require "open3"
require "tmpdir"
require "minitest/autorun"

class ReleaseMetadataTest < Minitest::Test
  def check_url(directory, path, url)
    File.write(File.join(directory, path), <<~SOURCE)
      version "1.0.0"
      sha256 "#{"a" * 64}"
      url "https://github.com/example/demo/releases/download/#{url}"
    SOURCE
    Open3.capture2e(RbConfig.ruby, File.join(directory, "scripts/check_release_metadata.rb"))
  end

  def setup
    @root = Dir.mktmpdir
    %w[scripts Casks Formula].each { |name| Dir.mkdir(File.join(@root, name)) }
    FileUtils.cp(File.join(__dir__, "check_release_metadata.rb"), File.join(@root, "scripts"))
  end

  def teardown
    FileUtils.remove_entry(@root)
  end

  def test_tag_placeholder_alone_does_not_validate_filename
    output, status = check_url(@root, "Casks/demo.rb", 'v#{version}/Demo-0.9.0.zip')
    refute status.success?
    assert_includes output, "release tag and asset version differ"
  end

  def test_formula_prerelease_suffix_is_part_of_version
    output, status = check_url(@root, "Formula/demo.rb", "v1.0.0-rc.1/Demo-1.0.0-rc.1.zip")
    assert status.success?, output
  end
end
