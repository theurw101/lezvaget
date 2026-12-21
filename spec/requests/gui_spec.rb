require "rails_helper"

RSpec.describe "GUI", type: :request do
  it "marks misspelled words" do
    post spell_check_path, params: { text: "տուն զինուժը" }

    expect(response.body).to include("<mark>զինուժը</mark>")
    expect(response.body).not_to include("<mark>տուն</mark>")
  end

  it "conjugates a known verb" do
    Lemma.create!(word: "գրել", conjugation_class: "e_conjugation")
    get conjugation_path, params: { verb: "գրել" }

    expect(response.body).to include("գրում եմ")
  end

  it "reports an unknown verb" do
    get conjugation_path, params: { verb: "չկա" }

    expect(response.body).to include("Unknown verb: չկա")
  end
end
