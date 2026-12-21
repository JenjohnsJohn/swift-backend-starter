# swift-backend-starter

Decode a JSON booking request and return a typed Swift response.

## Run and test

Use a clean checkout. CI runs the same commands.

```sh
swift build
swift test
```

## Example

With Swift 6, pipe `{"guests":3}` into `swift run BookingCLI` to receive JSON with status 200 and code accepted. Values outside 1–8 return 422 and malformed JSON returns 400.

## Limitations

This Swift package provides a transport-independent request handler and stdin adapter. No network listener, authentication or persistent bookings.

[Contribute](CONTRIBUTING.md) · [Security](SECURITY.md) · [MIT](LICENSE)
