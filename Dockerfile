FROM gcr.io/distroless/cc-debian13:nonroot@sha256:147226966a55b5d45e282d5c504872f2b0abcc2ef2a3a7eba44f8e175f872bdd
ARG TARGETARCH
LABEL org.opencontainers.image.title="Flowgate Node" \
      org.opencontainers.image.source="https://github.com/senseflowai/flowgate-node"
COPY --chown=65532:65532 runtime/ /data/
COPY --chmod=0555 bin/flowgate-node-${TARGETARCH} /usr/local/bin/flowgate-node
USER 65532:65532
ENV FLOWGATE_CONTAINER=1 FLOWGATE_HOME=/data/state/flowgate
ENTRYPOINT ["/usr/local/bin/flowgate-node"]
CMD ["start"]
