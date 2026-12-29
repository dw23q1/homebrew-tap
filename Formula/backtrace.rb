class Backtrace < Formula
  desc "Find files and conversations from Claude Code, Codex, OpenCode and Hermes"
  homepage "https://github.com/dw23q1/backtrace"
  url "https://github.com/dw23q1/backtrace.git",
      tag:      "v2.3.1",
      revision: "2843b83cf81ea8c7908e4d5cab145b596d56d29d"
  license "MIT"
  head "https://github.com/dw23q1/backtrace.git", branch: "main"

  depends_on macos: :sonoma

  def install
    system "./build.sh", prefix
    # With no arguments, open the window. Anything else goes to the command line tool.
    (bin/"backtrace").write <<~SH
      #!/bin/bash
      app="#{opt_prefix}/Backtrace.app"
      if [ $# -eq 0 ]; then exec /usr/bin/open "$app" --args --show; fi
      exec "$app/Contents/MacOS/backtrace" "$@"
    SH
    chmod 0755, bin/"backtrace"
  end

  def caveats
    <<~EOS
      Open Backtrace now:
        backtrace
      After that, press Option-N in any app. There is no Dock or menu bar icon.
      To start it with your Mac, press Command-comma in its window and choose Open at Login.
    EOS
  end

  test do
    ENV["BACKTRACE_HOME"] = testpath
    assert_match "Usage: backtrace", shell_output("#{bin}/backtrace --help")
    assert_match "0 conversations", shell_output("#{bin}/backtrace --index")
  end
end
