
# socat-proxy

## About this project

This repository provides a lightweight TCP proxy container for Kubernetes clusters.  
It uses [socat](http://www.dest-unreach.org/socat/) to forward traffic from inside the cluster to an external host and port.

## Usage

The container is configured entirely via environment variables:

- `TARGET_HOST` → the external host or IP to forward traffic to (required)  
- `TARGET_PORT` → the external port to forward traffic to (required)  
- `LISTEN_PORT` → the port inside the container/cluster that socat listens on (required)  

If any of these variables are missing, the container will exit with an error.

### Example

apiVersion: apps/v1
kind: Deployment
metadata:
  name: socat-proxy
spec:
  replicas: 1
  selector:
    matchLabels:
      app: socat-proxy
  template:
    metadata:
      labels:
        app: socat-proxy
    spec:
      containers:
        - name: socat
          image: fischris/socat-proxy:latest
          env:
            - name: TARGET_HOST
              value: "123.456.789.000"
            - name: TARGET_PORT
              value: "9999"
            - name: LISTEN_PORT
              value: "8888"
          ports:
            - containerPort: 8888

## License

- This repository (Dockerfile, scripts, Kubernetes manifests) is licensed under the MIT License.  
  See [LICENSE](./LICENSE) for details.

- This image includes [socat](http://www.dest-unreach.org/socat/), which is licensed under the GNU General Public License v2.0.  
  See [LICENSE.socat](./LICENSE.socat) for the full license text.  
  Additional license notes and exceptions from the socat project are included in [LICENSE.socat](./LICENSE.socat).  
  Source code for socat is available at <http://www.dest-unreach.org/socat/>.
