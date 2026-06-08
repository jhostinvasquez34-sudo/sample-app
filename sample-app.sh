#!/bin/bash
rm -rf tempdir
docker rm -f samplerunning 2>/dev/null

mkdir tempdir
cp -r templates tempdir/
cp -r static tempdir/
cp sample_app.py tempdir/

echo "FROM python" > tempdir/Dockerfile
echo "RUN pip install --progress-bar off flask" >> tempdir/Dockerfile
echo "COPY ./templates /home/myapp/templates/" >> tempdir/Dockerfile
echo "COPY ./static /home/myapp/static/" >> tempdir/Dockerfile
echo "COPY sample_app.py /home/myapp/" >> tempdir/Dockerfile
echo "EXPOSE 5050" >> tempdir/Dockerfile
echo "CMD python3 /home/myapp/sample_app.py" >> tempdir/Dockerfile

cd tempdir
docker build -t sampleapp:latest .
docker run --privileged -t -d -p 5050:5050 --name samplerunning sampleapp
