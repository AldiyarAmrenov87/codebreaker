module Codebreaker
	class CLI
    def initialize(configurator)
      @configurator = configurator
    end

		def run
  		Game.new(console: @configurator.console, configurator: @configurator).start
		end
	end
end
