require 'minitest/autorun'
require 'jekyll'
require_relative '../_plugins/raw_markdown_exports'

class RawMarkdownExportsTest < Minitest::Test
  def test_homepage_export_uses_current_homepage_copy
    root = File.expand_path('..', __dir__)
    site = Jekyll::Site.new(Jekyll.configuration('source' => root, 'url' => 'https://dotenvx.com'))
    site.data['practitioners'] = YAML.safe_load(File.read(File.join(root, '_data/practitioners.yml')))
    site.data['install_methods'] = YAML.safe_load(File.read(File.join(root, '_data/install_methods.yml')))
    source = File.read(File.join(root, 'index.md')).sub('title="Usage"', 'title="Deploy to Production"')
    result = RawMarkdownExports.homepage(source, site)

    assert result.start_with?("# Dotenvx\n\n")
    assert_includes result, '[Quickstart](/docs/quickstart/)'
    assert_includes result, '> The secure dotenv'
    assert_includes result, '## Deploy to Production'
    assert_includes result, '$ dotenvx run -- node index.js'
    refute_match(/\{%|\{:|<section|<figure|One-Line Upgrade/, result)
  end

  def test_install_export_uses_shared_installation_data
    source = File.read(File.expand_path('../docs/install.md', __dir__))
    data = %w[install_methods install_sdks install_other_methods].to_h do |group|
      [group, YAML.safe_load(File.read(File.expand_path("../_data/#{group}.yml", __dir__)))]
    end
    result = RawMarkdownExports.install(source, data, 'https://dotenvx.com')
    assert result.start_with?("# Install\n\n")
    refute_match(/\{%|\{:|layout:|permalink:/, result)
    data.values.flatten.each do |method|
      assert_includes result, "```shell\n#{method.fetch('command')}\n```"
      assert_includes result, method.fetch('prompt')
      assert_includes result, "https://dotenvx.com#{method['href']}" if method['href']
    end
  end

  def test_github_actions_export_preserves_workflows_and_labels
    source = File.read(File.expand_path('../docs/github-actions.md', __dir__))
    result = RawMarkdownExports.nextjs(source, 'https://dotenvx.com')
    assert result.start_with?("# GitHub Actions\n\n")
    refute_match(/\{%|\{:|layout:|permalink:/, result)
    assert_includes result, '**npm — .github/workflows/ci.yml**'
    assert_includes result, '**pnpm — .github/workflows/ci.yml**'
    assert_includes result, '${{ secrets.DOTENV_PRIVATE_KEY_CI }}'
    original_blocks = source.scan(RawMarkdownExports::FENCE).size
    assert_equal original_blocks, result.scan(RawMarkdownExports::FENCE).size
    source.to_enum(:scan, RawMarkdownExports::FENCE).each do
      assert_includes result, Regexp.last_match[0].strip
    end
  end

  def test_nextjs_export_keeps_examples_and_removes_template_syntax
    source = File.read(File.expand_path('../docs/nextjs.md', __dir__))
    result = RawMarkdownExports.nextjs(source, 'https://dotenvx.com')
    assert result.start_with?("# Next.js\n\n")
    refute_match(/\{%|\{:|layout:|permalink:/, result)
    assert_includes result, '**npm — package.json**'
    assert_includes result, '**pnpm — pnpm-workspace.yaml**'
    assert_includes result, "```text\nHello Production\n```"
    assert_includes result, '(https://dotenvx.com/docs/nextjs/deploy-private-key.md)'
    original_blocks = source.to_enum(:scan, RawMarkdownExports::FENCE).map { Regexp.last_match[0].strip }
    exported_blocks = result.to_enum(:scan, RawMarkdownExports::FENCE).map { Regexp.last_match[0].strip }
    original_blocks.each { |block| assert_includes exported_blocks, block }
  end

  def test_side_paths_export_titles_back_links_and_examples
    RawMarkdownExports::EXPORTS.each_key do |path|
      next unless path.include?('side-paths')

      source = File.read(File.expand_path('../' + path, __dir__))
      result = RawMarkdownExports.nextjs(source, 'https://dotenvx.com')
      title = source[/^title: (.*)$/, 1]
      assert result.start_with?("# #{title}\n\n")
      refute_match(/\{%|\{:|layout:|permalink:/, result)
      parent_url = source[/^parent_url: (.*)$/, 1].sub('/#', '.md#')
      assert_includes result, "(https://dotenvx.com#{parent_url})"
      source.to_enum(:scan, RawMarkdownExports::FENCE).each do
        assert_includes result, Regexp.last_match[0].strip
      end
      if path.include?('deploy-private-key')
        assert_includes result, 'DOTENV_PRIVATE_KEY_PRODUCTION="c09d6f8918835c82f0df3b7d100c501ac199af5a76405892d641def691b5f015"'
      end
    end
  end

  def test_template_like_text_inside_code_is_untouched
    code = "```text\n{: .example}\n{% literal %}\n{% raw %}\n{% endraw %}\n[example](/path/)\n```\n"
    assert_includes RawMarkdownExports.nextjs(code, 'https://dotenvx.com'), code
  end
end
