# lettermint-co-api

Use this package when you send mail through Lettermint's API. It describes the request that sends one letter, `POST /v1/send` on `api.lettermint.co`, as its documentation at https://docs.lettermint.co gives it. It builds the request body and names the host, path and token header. It does not send anything: an HTTP client does that.

## Laws

- `Lettermint.API.Send` holds the sender, the recipients, the subject, and a text body, an HTML body or both, with an optional reply address.
- `Lettermint.API.Send.json` is a JSON object with the fields `from`, `to`, `subject`, `text`, `html` and `reply_to`, in that order. A field without a value is left out. `to` and `reply_to` are lists of addresses.
- `Lettermint.API.Send.bytes` is that object as UTF-8 JSON, written by swift-rfc-8259.
- The request is `POST /v1/send` on `Lettermint.API.host`, with the project's token in the header `Lettermint.API.token` (`x-lettermint-token`).
