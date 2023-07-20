require 'json'

package = JSON.parse(File.read(File.join(__dir__, 'package.json')))
sdk = JSON.parse(File.read(File.join(__dir__, 'core-sdk.json')))['ios']

Pod::Spec.new do |s|

  s.name                    = "react-native-one-core"
  s.version                 = package['version']
  s.summary                 = package['description']
  s.license                 = package['license']
  s.authors                 = package['author']
  s.homepage                = package['homepage']

  s.platform                = :ios, "13.0"
  s.source                  = { :git => "https://gitlab.procivis.ch/procivis/one/react-native-one-core.git" }
  s.source_files            = "ios/**/*.{h,m,swift}"
  s.requires_arc            = true

  s.dependency "ProcivisOneCore", sdk['core']
  s.dependency "React-Core"

end

  