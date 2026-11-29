import Cocoa
import FlutterMacOS
import XCTest
@testable import rotide_native

class RunnerTests: XCTestCase {

  func testNavigationPayloadSurvivesFlutterCodec() throws {
    let codec = FlutterStandardMethodCodec.sharedInstance()
    for (address, path) in [
      ("rotide-local:/tmp/GitHub-profile/README.ru.md", "/tmp/GitHub-profile/README.ru.md"),
      ("rotide-local:/tmp/Файл 100%.md#stack", "/tmp/%D0%A4%D0%B0%D0%B9%D0%BB%20100%25.md"),
      ("https://example.com/profile", "/profile"),
      ("mailto:developer@example.com", ""),
    ] {
      let url = try XCTUnwrap(URL(string: address))
      let call = FlutterMethodCall(methodName: "navigate", arguments: WebPage.navigationArguments(for: url))
      let decoded = codec.decodeMethodCall(codec.encode(call))
      let arguments = try XCTUnwrap(decoded.arguments as? [String: Any])
      XCTAssertEqual(arguments["url"] as? String, url.absoluteString)
      XCTAssertEqual(arguments["path"] as? String, path)
      if let fragment = url.fragment {
        XCTAssertEqual(arguments["fragment"] as? String, fragment)
      } else {
        XCTAssertTrue(arguments["fragment"] is NSNull)
      }
    }
  }

}
