class ConjugationsController < ApplicationController
  def show
    @verb = params[:verb].to_s.strip
    return if @verb.empty?

    lemma = Lemma.find_by(word: @verb)
    if lemma
      @forms = Conjugator.new.present_tense(lemma)
    else
      @error = "Unknown verb: #{@verb}"
    end
  rescue Conjugator::UnknownConjugationClass, ArgumentError => e
    @error = e.message
  end
end
