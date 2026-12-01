module Codebreaker
	class Game
		def initialize(console:, configurator:)
			@console = console
			@campaign = Codebreaker::Campaign.new
			@configurator = configurator
		end

		def start
			@console.puts Codebreaker::Messages.welcome
      loop do
        begin
          next_match = Codebreaker::Match.new(
  					console: @configurator.console, 
  					number: @campaign.size + 1,
            configurator: @configurator
  					)
  				next_match.play
  				@campaign.add(next_match)
  				break unless play_again?
        rescue Codebreaker::InvalidSecretCode => e
          @console.puts Codebreaker::Messages.error(e.category, e.code)
          break
        end
			end  
			@console.puts Codebreaker::Messages.statistics(@campaign) unless @campaign.empty?
			@console.puts Codebreaker::Messages.game_over
		end

		private

		def play_again?
			@console.puts Codebreaker::Messages.play_again
			@console.gets&.strip&.downcase == 'y'
		end
	end
end
