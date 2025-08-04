<h3 align="center">pretty fly for an AI</h3>

> letting an LLM fly a drone

<br>
<br>

### how

<br>

**physical setup**
```
[My Computer] <---Ethernet Cable---> [Raspberry Pi] <---WiFi---> [Tello Drone]
 192.168.2.1                          192.168.2.2   192.168.10.x  192.168.10.1
```

**network architecture**
```
┌─────────────────────┐         ┌──────────────────┐         ┌─────────────┐
│   Your Computer     │         │   Raspberry Pi   │         │ Tello Drone │
│                     │         │                  │         │             │
│  Ruby + LLM ────────┼────────>│  Zig Bridge      │         │             │
│       ↓             │ Ethernet│       ↓          │  WiFi   │             │
│  UDP :6000 ─────────┼────────>│  :6000 → :8889 ──┼────────>│  UDP :8889  │
│  UDP :6001 <────────┼─────────│  :6001 ← :8889 <─┼─────────│             │
└─────────────────────┘         └──────────────────┘         └─────────────┘
```

<br>
<br>

### the problem

<br>

```text
[Computer] ----WiFi----> [Tello Network]
      ❌ No internet
      ❌ No access to LLM APIs
      ❌ Disconnected from everything else
```

<br>
<br>
