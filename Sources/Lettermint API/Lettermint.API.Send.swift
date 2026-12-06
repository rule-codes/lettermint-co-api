public import IETF_RFC_8259

extension Lettermint.API {
    /// The body of a request to send one letter: `POST /v1/send`, as JSON.
    public struct Send: Sendable, Hashable {
        /// The sender, an address on a domain the project has verified, with or without a display name:
        /// `Name <name@example.com>`.
        public let from: String

        /// The recipients' addresses.
        public let to: [String]

        public let subject: String

        /// The plain text body.
        public let text: String?

        /// The HTML body.
        public let html: String?

        /// The address replies go to, when it is not the sender.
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
    /// The method and path the body is sent to.
    public static let method = "POST"
    public static let path = "/v1/send"

    /// The body as a JSON value. A field without a value is left out.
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

    /// The body as UTF-8 JSON bytes.
    public var bytes: [UInt8] { IETF.RFC.`8259`.Encode.encode(json) }
}
