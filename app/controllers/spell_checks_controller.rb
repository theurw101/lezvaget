class SpellChecksController < ApplicationController
  def new
  end

  def create
    @text = params[:text].to_s
    @results = SpellChecker.new.check_text(@text)
    render :new
  end
end
