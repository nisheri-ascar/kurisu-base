
FROM alpine:latest 

RUN apk add python3 py3-pip openssh wget bash && \
	adduser -D kurisu && \
	wget https://dl.google.com/dl/cloudsdk/channels/rapid/google-cloud-sdk.tar.gz && \
	tar -xvf google-cloud-sdk.tar.gz && \
	rm google-cloud-sdk.tar.gz && \
	ln -s /google-cloud-sdk/bin/gcloud /bin/gcloud
	

WORKDIR /home/kurisu


COPY . .



USER kurisu
RUN pip3 install -r kurisu/requirements.txt --break-system-packages

CMD ["python3", "kurisu/main.py"]
