FROM python
RUN pip install --progress-bar off flask
COPY ./templates /home/myapp/templates/
COPY ./static /home/myapp/static/
COPY sample_app.py /home/myapp/
EXPOSE 5050
CMD python3 /home/myapp/sample_app.py
