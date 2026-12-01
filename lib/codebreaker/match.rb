module Codebreaker
	class Match
		attr_reader :session

		def initialize(console:, number:, configurator:)
			@console = console
			@number = number
      @configurator = configurator
		end

		def play
			@console.puts Codebreaker::Messages.match_number(@number)

			session = Session.new(secret_code: @configurator.secret_code, attempts: @configurator.attempts)
			while session.playing? do
				@console.puts Codebreaker::Messages.prompt(session.attempts)
				begin
          guess = @configurator.guess
					marker = session.guess(guess)
					@console.puts Codebreaker::Messages.mark(marker)
        rescue Codebreaker::InputInterruptedError => e
          @console.puts Codebreaker::Messages.error(e.category, e.code)
          break
        rescue Codebreaker::InvalidGuess => e
          @console.puts Codebreaker::Messages.error(e.category, e.code)
        end
			end
			if session.won?
				@console.puts Codebreaker::Messages.result(session)
			elsif session.lost? 
				@console.puts Codebreaker::Messages.result(session)
			end
			@session = session
		end

    def won? = @session&.won? || false
    def lost? = @session&.lost? || false
	end
end