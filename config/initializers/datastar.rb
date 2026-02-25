Datastar.configure do |config|
  config.finalize = proc do |view_context, response|
    view_context.datastar_response = response
  end

  config.executor = Class.new(Datastar::ThreadExecutor) do
    def spawn(&block)
      Fiber.schedule(&block)
    end
  end.new
end
