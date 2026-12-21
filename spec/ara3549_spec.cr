require "./spec_helper"

describe Ara3549 do
  it "calculates the deterministic demo" do
    r = Ara3549.demo
    r[0].should be_close(2.7, 0.01)
    r[1].should be_close(42.0, 0.01)
    r[2].should be_close(40.5, 0.01)
    r[3].should be_close(12.0, 0.01)
  end

  it "applies the variant factor" do
    Ara3549.calculate(3.0, 54.0, 14.0, 25.0, 3)[0].should be_close(3.915, 0.01)
  end

  it "rejects negative inputs and bad variants" do
    expect_raises(ArgumentError) { Ara3549.calculate(-1.0, 1.0, 1.0, 1.0) }
    expect_raises(ArgumentError) { Ara3549.calculate(1.0, 1.0, 1.0, 1.0, 9) }
  end

  it "serves a trilingual page (EN default, PT, ES) with a saved preference" do
    page = Ara3549::PAGE
    page.should contain(%("en"))
    page.should contain(%("pt"))
    page.should contain(%("es"))
    page.should contain("localStorage")
    page.should contain("data-lang=\"pt\"")
    page.should contain("data-lang=\"es\"")
    page.should contain(Ara3549::NAME_PT)
    page.should contain(Ara3549::NAME_ES)
  end

  it "ships three linked READMEs" do
    File.read("README.md").should contain("README.pt-BR.md")
    File.read("README.md").should contain("README.es.md")
    File.exists?("README.pt-BR.md").should be_true
    File.exists?("README.es.md").should be_true
  end

  it "renders a deterministic chart" do
    Ara3549.grafico_svg.should eq(Ara3549.grafico_svg)
    Ara3549.grafico_svg.should contain("<svg")
  end
end
