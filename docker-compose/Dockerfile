FROM quay.io/microcks/microcks-cli:latest

## Installing java and dependencies
USER root
#RUN  mkdir -p /third-parties/api-contract && mkdir /third-parties/async-api-contract


#COPY ./api-contract/ /third-parties/api-contract
#COPY ./async-api-contract/ /third-parties/async-api-contract

COPY ./entrypoint.sh /opt/entrypoint.sh

# Install cron
RUN microdnf -y update && microdnf -y install cronie

# Copy the cron file to the container
COPY cron/cronfile /etc/cron.d/cronfile

# Give execution rights on the cron job
RUN chmod 0644 /etc/cron.d/cronfile

# Apply the cron job
RUN crontab /etc/cron.d/cronfile

# Start the cron daemon in the foreground
CMD ["crond", "-n"]

#ENTRYPOINT ["/opt/entrypoint.sh"]