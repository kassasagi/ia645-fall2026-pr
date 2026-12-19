# Fixes for the Docker / ELK setup

When I fired up the container for setup and Lab 1, I noticed a few small issues.
This branch unifies the launch approach, abstracts some of the configuration to
Docker compose for the initial container, eliminates some security bugs, and 
creates a normalized network to avoid the issues present during Lab 6 when 
ELK is brought into the environment. Docker Desktop (Windows / Mac) should 
behave the same as before.

## Security fixes (all platforms)

- **Jupyter was reachable from the whole network.** Port 8888 was published on
  every interface with no token, no password and the container running as root.
  If the student was running with their firewall disabled, anyone on the same network
  could have accessed the environment, brought up a terminal and had root inside 
  the container. On Linux, Docker would just open the port regardless of the 
  UFW configuration. I performed this test from my phone. 
- **Elasticsearch and Kibana were reachable from the whole network**, with
  security disabled, similar problem to the Jupyter one noted above. Anyone 
  nearby could read or delete the indices.

All three are now bound to `127.0.0.1`. `http://localhost:8888`,
`http://localhost:9200` and `http://localhost:5601` work exactly as before.

## What was broken on Linux

- **Jupyter can't reach Elasticsearch.** `ingest_to_elk.py` connects to
  `host.docker.internal`, which only exists on Docker Desktop.
- **The ELK network name changes from machine to machine.** Compose names it
  `<folder>_elk`, after whatever folder the repo was cloned into, so other
  containers can't reliably join it. The workaround was a manual
  `docker network connect`, and it had to be repeated after every ELK restart.
- **The Jupyter image has no `elasticsearch` Python package.**

## Changes

| File | Change |
|---|---|
| Jupyter compose | Port `127.0.0.1:8888:8888`; joins the `ia645-elk` network; sets `ES_URL=http://elasticsearch:9200` |
| Dockerfile | Adds `"elasticsearch~=8.13.0"`, matched to the server version |
| ELK compose | Network has a fixed name, `ia645-elk`; ports bound to `127.0.0.1`; obsolete `version:` key removed |
| `ingest_to_elk.py` | Reads `ES_URL` from the environment; the default is still `http://host.docker.internal:9200`, so nothing changes for anyone who doesn't set it |

`--ip=0.0.0.0` in the Jupyter command is intentional. It means "listen on all
interfaces inside the container," which Docker needs in order to forward the
port. The `127.0.0.1:` in `ports:` is what limits access to the host.

## How it works

Both compose files declare the same network:

```yaml
networks:
  elk:
    name: ia645-elk
```

The network is not marked as 'external' in either compose file. This lets either
one start/create the network and/or join it. The one who joins will toss a little
warning. It's harmless. 

- Either compose file can start first.
- Jupyter starts normally when ELK isn't running (Labs 1-5).
- From Jupyter, Elasticsearch is at `http://elasticsearch:9200`, resolved by
  Docker's DNS. No `docker network connect`, no `host.docker.internal`.
- When ELK is stopped, Compose may warn that it can't remove `ia645-elk`
  because Jupyter is still attached. Also expected; it's why the connection
  survives an ELK restart.

## Checking it

From the host, with both stacks running:

```bash
docker exec jupyter getent hosts elasticsearch
docker exec jupyter python -c "import urllib.request as u; print(u.urlopen('http://elasticsearch:9200').read().decode())"
```

The first prints an IP and `elasticsearch`; the second prints the
Elasticsearch banner with `"number" : "8.13.0"`.

## Tested on Linux (Docker Engine)

1. Cold start with everything down: Jupyter resolves `elasticsearch` and gets
   the 8.13.0 banner.
2. ELK stopped and started again while Jupyter kept running: Jupyter resolves
   it again with no manual step.

Not yet tested on Mac/Windows with Docker Desktop. I don't own a machine with a
modern installation of either OS. It should still follow standard Docker behavior
so it shouldn't be an issue, but I can't confirm it 100%.

## Known limitation

Jupyter still has no authentication. Nothing outside the host can reach it
now, but containers on the `ia645-elk` network (Elasticsearch and Kibana) can
reach it at `jupyter:8888`. It's a lab environment, so this is ok.
