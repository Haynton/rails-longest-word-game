require "open-uri"
require "json"

class GamesController < ApplicationController
  def new
    @letters = ("a".."z").to_a.sample(10)
  end

  def score
    @grid_letters = params[:letters].upcase.split
    @answer = params[:user_answer]
    word = JSON.parse(URI.parse("https://dictionary.lewagon.com/#{@answer.upcase}").read)
    @message = if word["found"] != true
      "Not an english word"
    elsif @answer.upcase.chars.all? { |char| @grid_letters.count(char) >= @answer.upcase.count(char) }
      "well done"
    else
      "not in the grid"
    end
    session[:score] ||= 0
    if @message == "well done"
      session[:score] += @answer.length
    end
    @score = session[:score]
  end
end
