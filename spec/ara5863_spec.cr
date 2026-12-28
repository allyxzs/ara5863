require "spec"
require "../src/ara5863"

describe Ara5863 do
  it "identifies itself in three languages" do
    Ara5863.summary("en").should contain("ARA 5863")
    Ara5863.summary("pt").should contain("ARA 5863")
    Ara5863.summary("es").should contain("ARA 5863")
    Ara5863::FUNC["en"].empty?.should be_false
    Ara5863::FUNC["pt"].empty?.should be_false
    Ara5863::FUNC["es"].empty?.should be_false
  end

  it "has ideas in EN, PT and ES" do
    Ara5863::IDEAS.size.should eq(4)
    Ara5863::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and records" do
    Ara5863.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5863::Task.new("a", true), Ara5863::Task.new("b")]
    Ara5863.tasks_done(tasks).should eq(1)
    records = [Ara5863::Record.new("Orion", 1, true), Ara5863::Record.new("Crux", 2)]
    Ara5863.checked_count(records).should eq(1)
    Ara5863.records_in_group(records, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 28)
    Ara5863.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5863::Moment.new("23:00", "milky way"), Ara5863::Moment.new("21:00", "start")]
    Ara5863.sorted_moments(moments).first.note.should eq("start")
  end

  it "does night-sky math" do
    Ara5863.moon_illumination(0.0).should eq(0.0)
    Ara5863.moon_illumination(14.765).should be_close(100.0, 0.2)
    Ara5863.magnification(1200.0, 25.0).should eq(48.0)
    Ara5863.exit_pupil(200.0, 50.0).should eq(4.0)
    Ara5863.exposure_seconds(25.0).should eq(20.0)
    Ara5863.shadow_length(1.0, 45.0).should eq(1.0)
    Ara5863.expected_meteors(2.0, 60.0, 0.5).should eq(60.0)
    Ara5863.bortle_label(1, "en").empty?.should be_false
    Ara5863.bortle_label(9, "pt").empty?.should be_false
  end

  it "states safety and privacy in three languages" do
    Ara5863.safety_note("en").should contain("certified")
    Ara5863.safety_note("pt").should contain("certificado")
    Ara5863.safety_note("es").should contain("certificado")
    Ara5863.privacy_note("en").should contain("device")
    Ara5863.privacy_note("pt").should contain("aparelho")
    Ara5863.privacy_note("es").should contain("dispositivo")
    Ara5863.search_ideas("", "en").size.should eq(4)
  end
end
