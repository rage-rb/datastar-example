module Concerns
  module DatastarIntegration
    def self.included(klass)
      klass.around_action :render_datastar
    end

    def datastar
      @datastar ||= Datastar.from_rack_env(request.env, view_context: self)
    end

    def datastar_response=(r)
      @datastar_response = r
    end

    private

    def render_datastar
      yield

      if @datastar_response
        render sse: @datastar_response.body
      end
    end
  end
end
