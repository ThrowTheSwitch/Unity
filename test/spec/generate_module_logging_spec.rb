# =========================================================================
#   Unity - A Test Framework for C
#   ThrowTheSwitch.org
#   Copyright (c) 2007-26 Mike Karlesky, Mark VanderVoord, & Greg Williams
#   SPDX-License-Identifier: MIT
# =========================================================================

require '../auto/generate_module.rb'
require 'fileutils'

# A tool that runs the module generator from Ruby may pass a :logger, which receives each
# message with its level and decides itself what to show. Without one, the generator prints
# each message as it always has.
describe "UnityModuleGenerator logging" do

  before do
    FileUtils.rm_rf "sandbox"
    FileUtils.mkdir_p "sandbox/src"
    FileUtils.mkdir_p "sandbox/test"

    @logged  = []
    @options = {
      :path_src => "sandbox/src",
      :path_tst => "sandbox/test",
      :logger   => ->(level, message) { @logged << [level, message] }
    }
  end

  it "has no logger by default" do
    expect(UnityModuleGenerator.default_options[:logger]).to be_nil
  end

  it "hands each message of a generation to the logger, and prints none" do
    expect { UnityModuleGenerator.new(@options).generate("meh") }.not_to output.to_stdout

    expect(@logged).to eq([
      [:info, "File sandbox/src/meh.c created"],
      [:info, "File sandbox/src/meh.h created"],
      [:info, "File sandbox/test/Testmeh.c created"],
      [:info, "Generate Complete"]
    ])
  end

  it "hands the logger a warning for a file that already exists" do
    FileUtils.touch "sandbox/src/meh.c"

    UnityModuleGenerator.new(@options).generate("meh")

    expect(@logged).to include([:warning, "File sandbox/src/meh.c already exists!"])
  end

  it "hands each message of a removal to the logger, with a warning for a missing file" do
    FileUtils.touch "sandbox/src/meh.c"

    expect { UnityModuleGenerator.new(@options).destroy("meh") }.not_to output.to_stdout

    expect(@logged).to eq([
      [:info, "File sandbox/src/meh.c deleted"],
      [:warning, "File sandbox/src/meh.h does not exist so cannot be removed."],
      [:warning, "File sandbox/test/Testmeh.c does not exist so cannot be removed."],
      [:info, "Destroy Complete"]
    ])
  end

  it "prints each message as before with no logger" do
    @options.delete(:logger)

    expect { UnityModuleGenerator.new(@options).generate("meh") }.to output(
      "File sandbox/src/meh.c created\n" \
      "File sandbox/src/meh.h created\n" \
      "File sandbox/test/Testmeh.c created\n" \
      "Generate Complete\n"
    ).to_stdout
  end
end
