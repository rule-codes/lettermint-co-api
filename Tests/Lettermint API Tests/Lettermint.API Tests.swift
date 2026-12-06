import Lettermint_API
import Testing

@Suite
struct `Lettermint.API Tests` {
    @Test
    func `a letter is a JSON object with sender, recipients, subject and text`() {
        let send = Lettermint.API.Send(from: "Rule <hello@example.com>", to: ["maker@example.org"], subject: "Code: 1234", text: "Line \"one\"\n")
        #expect(
            String(decoding: send.bytes, as: UTF8.self)
                == #"{"from":"Rule <hello@example.com>","to":["maker@example.org"],"subject":"Code: 1234","text":"Line \"one\"\n"}"#
        )
    }

    @Test
    func `fields without a value are left out, and a reply address is a list`() {
        let send = Lettermint.API.Send(from: "a@example.com", to: ["b@example.com", "c@example.com"], subject: "S", html: "<p>Hi</p>", replyTo: "d@example.com")
        #expect(
            String(decoding: send.bytes, as: UTF8.self)
                == #"{"from":"a@example.com","to":["b@example.com","c@example.com"],"subject":"S","html":"<p>Hi</p>","reply_to":["d@example.com"]}"#
        )
    }

    @Test
    func `the request goes to POST /v1/send on api.lettermint.co with the token header`() {
        #expect(Lettermint.API.Send.method == "POST")
        #expect(Lettermint.API.Send.path == "/v1/send")
        #expect(Lettermint.API.host == "api.lettermint.co")
        #expect(Lettermint.API.token == "x-lettermint-token")
    }
}
