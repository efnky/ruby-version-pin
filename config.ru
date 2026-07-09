app = ->(env) {
  body = env["PATH_INFO"] == "/up" ? "ok\n" : "ruby-version-pin up ruby=#{RUBY_VERSION}\n"
  [200, { "content-type" => "text/plain" }, [body]]
}
run app
