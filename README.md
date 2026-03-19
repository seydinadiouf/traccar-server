# Traccar Server — Railway Deployment

Self-hosted [Traccar](https://www.traccar.org/) GPS tracking server configured for Railway.

## Deploy to Railway

1. Create a new project on [Railway](https://railway.com)
2. Add a **PostgreSQL** service (or skip for embedded H2)
3. Add a new service > Deploy from GitHub > select this repo
4. Set environment variables (see below)
5. Add TCP proxy for device ports (Settings > Networking > TCP Proxy)

## Environment Variables

| Variable | Required | Default | Description |
|----------|----------|---------|-------------|
| `PORT` | Auto | `8082` | Set by Railway automatically |
| `DATABASE_URL` | No | H2 embedded | Railway Postgres connection string |

If you add a Railway PostgreSQL service and link it, `DATABASE_URL` is set automatically.

## Device Ports

GPS devices connect via TCP on specific protocol ports. In Railway:

1. Go to your service > **Settings** > **Networking**
2. Add a **TCP Proxy** for each protocol port you need:

| Protocol | Port | Devices |
|----------|------|---------|
| OsmAnd / Traccar Client | 5055 | Mobile app (testing) |
| Teltonika | 5027 | FMB120, FMB140, FMC130 |
| Concox | 5068 | GT06N, WeTrack2 |
| GPS103 | 5001 | TK103 |
| H02 | 5013 | Sinotrack ST-901 |
| GT06 | 5023 | GT06 clones |

Railway will assign a public `host:port` for each TCP proxy. Configure your devices to connect to that address.

## API Access

Once deployed, the Traccar API is available at:

```
https://your-service.up.railway.app/api/
```

### Generate API Token

1. Open `https://your-service.up.railway.app` (Traccar web UI)
2. Log in (default: `admin` / `admin` — change immediately)
3. Go to **Settings** > **Users** > your user > **Token**
4. Copy the token and set it as `TRACCAR_API_TOKEN` in your fleetops-api Railway service

## FleetOps Integration

Set these env vars in your **fleetops-api** Railway service:

```
TRACCAR_URL=https://your-traccar-service.up.railway.app
TRACCAR_API_TOKEN=your-api-token
```
