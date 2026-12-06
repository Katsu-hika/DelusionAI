import "package:chatia_proj/core/openrouter.dart";
import "package:flutter_test/flutter_test.dart";

void main() {
  test("provider routing is omitted for Auto", () {
    expect(openRouterProviderRouting(null), isNull);
    expect(openRouterProviderRouting(""), isNull);
  });

  test("provider routing whitelists a single provider", () {
    final routing = openRouterProviderRouting("openai");
    expect(routing, isNotNull);
    expect(routing!["only"], equals(["openai"]));
    expect(routing["allow_fallbacks"], isFalse);
  });

  test("detects OpenRouter URLs", () {
    expect(isOpenRouterApiUrl("https://openrouter.ai/api"), isTrue);
    expect(isOpenRouterApiUrl("https://api.deepseek.com"), isFalse);
    expect(isOpenRouterApiUrl(null), isFalse);
  });
}
