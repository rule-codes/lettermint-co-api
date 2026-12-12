# lettermint-co-api

The Lettermint API is now in [lettermint](https://github.com/rule-codes/lettermint), the package for the vendor Lettermint. A vendor's API is one package named for the vendor. Use lettermint: `Lettermint.API` is the root of its interface, `Lettermint.Message` is the letter it sends, and the product `Lettermint HTTP Client` with the trait `HTTPClient` sets the origin and the token header.

## Laws

- The product `Lettermint API` adds nothing. It exports the products `Lettermint` and `Lettermint HTTP Client` of lettermint, with the trait `HTTPClient`.
