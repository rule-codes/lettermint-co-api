public import IETF_RFC_8259

extension Lettermint.API {
    public struct Send: Sendable, Hashable {
        public let from: String

        public let to: [String]

        public let subject: String

        public let text: String?

        public let html: String?

        public let replyTo: String?

        public init(from: String, to: [String], subject: String, text: String? = nil, html: String? = nil, replyTo: String? = nil) {
            self.from = from
            self.to = to
            self.subject = subject
            self.text = text
            self.html = html
            self.replyTo = replyTo
        }
    }
}

extension Lettermint.API.Send {
    public static let method = "POST"
    public static let path = "/v1/send"

    public var json: IETF.RFC.`8259`.Value {
        var fields: [(key: String, value: IETF.RFC.`8259`.Value)] = [
            ("from", .string(from)),
            ("to", .array(.init(to.map { .string($0) }))),
            ("subject", .string(subject)),
        ]
        if let text { fields.append(("text", .string(text))) }
        if let html { fields.append(("html", .string(html))) }
        if let replyTo { fields.append(("reply_to", .array(.init([.string(replyTo)])))) }
        return .object(.init(fields))
    }

    public var bytes: [UInt8] { IETF.RFC.`8259`.Encode.encode(json) }
}
