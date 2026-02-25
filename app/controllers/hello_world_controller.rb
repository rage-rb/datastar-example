class HelloWorldController < ApplicationController
  include Concerns::DatastarIntegration

  HTML = Rage.root.join("app/views/index.html").read

  def index
    render plain: HTML
    headers["content-type"] = "text/html"
  end

  def hello_world
    delay = (datastar.signals["delay"] || 0).to_i
    delay /= 1000.0 if delay.positive?
    message = "Hello, world!"

    datastar.stream do |sse|
      message.size.times do |i|
        sse.patch_elements(%(<div id="message">#{message[0..i]}</div>))
        sleep delay
      end
    end
  end
end
