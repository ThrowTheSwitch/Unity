# =========================================================================
#   Unity - A Test Framework for C
#   ThrowTheSwitch.org
#   Copyright (c) 2007-26 Mike Karlesky, Mark VanderVoord, & Greg Williams
#   SPDX-License-Identifier: MIT
# =========================================================================

require '../auto/generate_module.rb'

# A generated test includes the mocks of its triad's other headers under the
# names CMock gives them: mock_prefix + header stem + mock_suffix + extension
describe 'UnityModuleGenerator mock includes' do
  def test_includes(options)
    UnityModuleGenerator.new(options.merge(pattern: 'mch'))
                        .files_to_operate_on('Sensor')
                        .find { |f| f[:path].basename.to_s == 'TestSensor_Conductor.c' }[:includes]
  end

  it 'adds only the prefix by default' do
    expect(test_includes({})).to eq(['MockSensor_Model.h', 'MockSensor_Hardware.h'])
  end

  it 'places mock_suffix between the header stem and its extension' do
    expect(test_includes(mock_prefix: 'mock_', mock_suffix: '_sfx'))
      .to eq(['mock_Sensor_Model_sfx.h', 'mock_Sensor_Hardware_sfx.h'])
  end
end
