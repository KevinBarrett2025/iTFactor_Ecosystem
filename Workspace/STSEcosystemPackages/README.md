# STS Ecosystem Packages

Phase 1 package skeleton for the iT Factor ecosystem workspace.

Frozen products:

- `STSDomain`
- `STSPersistence`
- `STSSecurity`
- `STSCloud`
- `STSScriptCore`
- `STSRealtime`
- `STSMediaGraph`
- `STSRenderCore`
- `STSSmartFillCore`
- `STSAudioCore`
- `STSVisionCore`
- `STSPlatformAdapters`
- `STSUIFoundation`

Validation:

- `swift build --scratch-path "$PWD/.build"`
- `swift test --scratch-path "$PWD/.build"`

Dependency law:

- Layer 0: `STSDomain`
- Layer 1: `STSPersistence`, `STSSecurity`, `STSCloud`
- Layer 2: `STSScriptCore`, `STSRealtime`, `STSMediaGraph`, `STSRenderCore`, `STSSmartFillCore`, `STSAudioCore`, `STSVisionCore`
- Layer 3: `STSPlatformAdapters`, `STSUIFoundation`
