/// Lettermint's sending API, as its documentation at `https://docs.lettermint.co` describes it.
public enum Lettermint {}

extension Lettermint {
    /// The host the API answers on.
    public static let host = "api.lettermint.co"

    /// The request header that carries a project's sending token.
    public static let token = "x-lettermint-token"
}
