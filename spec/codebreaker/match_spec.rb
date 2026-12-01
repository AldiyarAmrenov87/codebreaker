require 'stringio'

module Codebreaker
  describe Match do
    let(:input) { StringIO.new("1235\n1234\n") }
    let(:output) { StringIO.new }
    let(:configurator) { Configurator.new(number_length: 4, max_digit: 5, attempts: 2, input: input, output: output) }

    subject(:match) do
      described_class.new(
        console: configurator.console, 
        number: 1, 
        configurator: configurator
        )
    end

    it "starts unfinished" do
      expect(match).not_to be_won
      expect(match).not_to be_lost
    end

    describe '#play' do
      before do
        allow(configurator.code_generator).to receive(:generate).and_return('1234')
      end

      it "becomes finished after play" do 
        match.play
        expect(match).to be_won.or be_lost
      end

      it "becomes won on correct guess" do 
        match.play
        expect(match).to be_won
      end

      context "when match is lost" do
        let(:input) { StringIO.new("1235\n1235\n") }
        it "becomes lost" do
          match.play
          expect(match).to be_lost
        end
      end

      it 'stores instance of Session with won or lost status' do
        match.play
        expect(match.session).to be_an_instance_of(Session)
        expect(match.session).to be_won.or(be_lost)
      end
    end
  end
end