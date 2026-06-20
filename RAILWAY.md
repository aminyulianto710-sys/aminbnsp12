# Deploying this app to Railway

Quick steps:

1. Push this repository to GitHub (if not already).
2. Create a Railway project and link your GitHub repo (or use Docker deploy).
3. In Railway, set up a persistent volume and mount it to `/data` in the service settings.
   - This ensures `data.db` and `uploads/` are persisted across restarts.
4. Set environment variables in Railway `Variables`:
   - `NODE_ENV=production`
   - `JWT_SECRET` (set to a strong secret)
   - (optional) `ADMIN_CODE` (string to allow admin signup with code)
   - `DATA_DIR=/data`
   Railway will provide `PORT` automatically.
5. Choose deployment method:
   - Docker: Railway will build the provided `Dockerfile` and run the container.
   - Git (Build): Use the Node environment; set the `Start Command` to `npm start`.

Local testing (build and run container):

```bash
# build
docker build -t myapp:local .
# run with volume mount
docker run --rm -p 3000:3000 -e JWT_SECRET=devsecret -e DATA_DIR=/data -v $(pwd)/data:/data myapp:local
```

Notes:
- The app uses SQLite and stores uploads under `DATA_DIR` (default `/data` in Docker). Make sure Railway mounts a volume at `/data`.
- For production, consider using a managed Postgres and object storage (S3) for better scalability.
