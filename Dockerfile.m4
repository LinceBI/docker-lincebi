m4_changequote([[, ]])

FROM repo.stratebi.com/lincebi/biserver:9.3.0.10-stb3-1

ARG REPO_RAW_LINCEBI_URL="https://repo.stratebi.com/repository/lincebi-raw"
ARG REPO_MAVEN_LINCEBI_URL="https://repo.stratebi.com/repository/lincebi-mvn"

# Add LinceBI layer
ARG LINCEBI_VERSION="2.14.4"
ARG LINCEBI_URL="${REPO_MAVEN_LINCEBI_URL}/com/stratebi/lincebi/lincebi/${LINCEBI_VERSION}/lincebi-${LINCEBI_VERSION}.zip"
ARG LINCEBI_CHECKSUM="9112f63e0729be5622a19c337d028f96943d3eb79edf9dbddcc6c24badb4168d"
RUN <<-EOF
	curl -Lo "${BISERVER_PRIV_INITD:?}"/10_lincebi.zip "${LINCEBI_URL:?}"
	printf '%s  %s' "${LINCEBI_CHECKSUM:?}" "${BISERVER_PRIV_INITD:?}"/10_lincebi.zip | sha256sum -c
	chmod 0664 "${BISERVER_PRIV_INITD:?}"/10_lincebi.zip
EOF

# Add STSearch layer
ARG STSEARCH_VERSION="1.12.2"
ARG STSEARCH_URL="${REPO_MAVEN_LINCEBI_URL}/com/stratebi/lincebi/stsearch/${STSEARCH_VERSION}/stsearch-${STSEARCH_VERSION}.zip"
ARG STSEARCH_CHECKSUM="975d3ac80f87b0c72534821e027d74536e331612241436068a17432506f801b6"
RUN <<-EOF
	curl -Lo "${BISERVER_PRIV_INITD:?}"/20_stsearch.zip "${STSEARCH_URL:?}"
	printf '%s  %s' "${STSEARCH_CHECKSUM:?}" "${BISERVER_PRIV_INITD:?}"/20_stsearch.zip | sha256sum -c
	chmod 0664 "${BISERVER_PRIV_INITD:?}"/20_stsearch.zip
EOF

# Add Dynamic Schema Processor layer
ARG DSP_VERSION="1.3.9"
ARG DSP_URL="${REPO_MAVEN_LINCEBI_URL}/com/stratebi/lincebi/dynamic-schema-processor/${DSP_VERSION}/dynamic-schema-processor-${DSP_VERSION}.jar"
ARG DSP_CHECKSUM="8ab0cd35a9d691b0100e68f4315dd80ad1b6614d7a49a273c33293bc1e927d5e"
RUN <<-EOF
	mkdir -p "${BISERVER_PRIV_INITD:?}"/30_dsp/tomcat/webapps/"${WEBAPP_PENTAHO_DIRNAME}"/WEB-INF/lib/
	cd "${BISERVER_PRIV_INITD:?}"/30_dsp/tomcat/webapps/"${WEBAPP_PENTAHO_DIRNAME}"/WEB-INF/lib/
	curl -LO "${DSP_URL:?}"
	printf '%s  %s' "${DSP_CHECKSUM:?}" ./dynamic-schema-processor-*.jar | sha256sum -c
	find "${BISERVER_PRIV_INITD:?}"/30_dsp/ -type d -not -perm 0775 -exec chmod -c 0775 '{}' '+'
	find "${BISERVER_PRIV_INITD:?}"/30_dsp/ -type f -not -perm 0664 -exec chmod -c 0664 '{}' '+'
EOF

# Add Mondrian extensions layer
ARG MONDRIAN_EXTENSIONS_VERSION="1.0.0"
ARG MONDRIAN_EXTENSIONS_URL="${REPO_MAVEN_LINCEBI_URL}/com/stratebi/lincebi/mondrian-extensions/${MONDRIAN_EXTENSIONS_VERSION}/mondrian-extensions-${MONDRIAN_EXTENSIONS_VERSION}.jar"
ARG MONDRIAN_EXTENSIONS_CHECKSUM="28e845d8163277a6fa1aff182237d127307bfe31a5ca4b4ff2b340f41c999412"
RUN <<-EOF
	mkdir -p "${BISERVER_PRIV_INITD:?}"/31_mondrian-extensions/tomcat/webapps/"${WEBAPP_PENTAHO_DIRNAME}"/WEB-INF/lib/
	cd "${BISERVER_PRIV_INITD:?}"/31_mondrian-extensions/tomcat/webapps/"${WEBAPP_PENTAHO_DIRNAME}"/WEB-INF/lib/
	curl -LO "${MONDRIAN_EXTENSIONS_URL:?}"
	printf '%s  %s' "${MONDRIAN_EXTENSIONS_CHECKSUM:?}" ./mondrian-extensions-*.jar | sha256sum -c
	find "${BISERVER_PRIV_INITD:?}"/31_mondrian-extensions/ -type d -not -perm 0775 -exec chmod -c 0775 '{}' '+'
	find "${BISERVER_PRIV_INITD:?}"/31_mondrian-extensions/ -type f -not -perm 0664 -exec chmod -c 0664 '{}' '+'
EOF

# Add catalan language pack layer
ARG LANGUAGEPACK_CA_VERSION="9.3-26.10.14"
ARG LANGUAGEPACK_CA_URL="${REPO_RAW_LINCEBI_URL}/pentaho-language-packs/languagePack_ca-${LANGUAGEPACK_CA_VERSION}.zip"
ARG LANGUAGEPACK_CA_CHECKSUM="71651be2b0e35e5f24a4b8aaafd905d160b3a2829165479d855ffab3cfb31aff"
RUN <<-EOF
	curl -Lo "${BISERVER_PRIV_INITD:?}"/30_language-pack-ca.zip "${LANGUAGEPACK_CA_URL:?}"
	printf '%s  %s' "${LANGUAGEPACK_CA_CHECKSUM:?}" "${BISERVER_PRIV_INITD:?}"/30_language-pack-ca.zip | sha256sum -c
	chmod 0664 "${BISERVER_PRIV_INITD:?}"/30_language-pack-ca.zip
EOF

# Add korean language pack layer
ARG LANGUAGEPACK_KO_VERSION="9.3-26.10.14"
ARG LANGUAGEPACK_KO_URL="${REPO_RAW_LINCEBI_URL}/pentaho-language-packs/languagePack_ko-${LANGUAGEPACK_KO_VERSION}.zip"
ARG LANGUAGEPACK_KO_CHECKSUM="ef0041af2733ddf8f029840f0c631584f2b9e5d13f24fbc4d79698b74599d6c6"
RUN <<-EOF
	curl -Lo "${BISERVER_PRIV_INITD:?}"/30_language-pack-ko.zip "${LANGUAGEPACK_KO_URL:?}"
	printf '%s  %s' "${LANGUAGEPACK_KO_CHECKSUM:?}" "${BISERVER_PRIV_INITD:?}"/30_language-pack-ko.zip | sha256sum -c
	chmod 0664 "${BISERVER_PRIV_INITD:?}"/30_language-pack-ko.zip
EOF

# Add portuguese (PT) language pack layer
ARG LANGUAGEPACK_PT_PT_VERSION="9.3-26.10.14"
ARG LANGUAGEPACK_PT_PT_URL="${REPO_RAW_LINCEBI_URL}/pentaho-language-packs/languagePack_pt_PT-${LANGUAGEPACK_PT_PT_VERSION}.zip"
ARG LANGUAGEPACK_PT_PT_CHECKSUM="657d4c54d8a28bba1a018f3c81991e6f1443b5a05ddaf85f441b882896fc6f18"
RUN <<-EOF
	curl -Lo "${BISERVER_PRIV_INITD:?}"/30_language-pack-pt_PT.zip "${LANGUAGEPACK_PT_PT_URL:?}"
	printf '%s  %s' "${LANGUAGEPACK_PT_PT_CHECKSUM:?}" "${BISERVER_PRIV_INITD:?}"/30_language-pack-pt_PT.zip | sha256sum -c
	chmod 0664 "${BISERVER_PRIV_INITD:?}"/30_language-pack-pt_PT.zip
EOF

# Add portuguese (BR) language pack layer
ARG LANGUAGEPACK_PT_BR_VERSION="9.3-26.10.14"
ARG LANGUAGEPACK_PT_BR_URL="${REPO_RAW_LINCEBI_URL}/pentaho-language-packs/languagePack_pt_BR-${LANGUAGEPACK_PT_BR_VERSION}.zip"
ARG LANGUAGEPACK_PT_BR_CHECKSUM="8b803087e040ad328711c99132ba3bb27e1945f8d0da7ea99958c286e447f677"
RUN <<-EOF
	curl -Lo "${BISERVER_PRIV_INITD:?}"/30_language-pack-pt_BR.zip "${LANGUAGEPACK_PT_BR_URL:?}"
	printf '%s  %s' "${LANGUAGEPACK_PT_BR_CHECKSUM:?}" "${BISERVER_PRIV_INITD:?}"/30_language-pack-pt_BR.zip | sha256sum -c
	chmod 0664 "${BISERVER_PRIV_INITD:?}"/30_language-pack-pt_BR.zip
EOF

# Add spanish language pack layer
ARG LANGUAGEPACK_ES_VERSION="9.3-26.10.14"
ARG LANGUAGEPACK_ES_URL="${REPO_RAW_LINCEBI_URL}/pentaho-language-packs/languagePack_es-${LANGUAGEPACK_ES_VERSION}.zip"
ARG LANGUAGEPACK_ES_CHECKSUM="8e60c1599a014a2d479784d7e6a2c62f51e5299bd5a0e6cd2967ffeeda826169"
RUN <<-EOF
	curl -Lo "${BISERVER_PRIV_INITD:?}"/30_language-pack-es.zip "${LANGUAGEPACK_ES_URL:?}"
	printf '%s  %s' "${LANGUAGEPACK_ES_CHECKSUM:?}" "${BISERVER_PRIV_INITD:?}"/30_language-pack-es.zip | sha256sum -c
	chmod 0664 "${BISERVER_PRIV_INITD:?}"/30_language-pack-es.zip
EOF

# Copy Pentaho BI Server config
COPY --chown=biserver:root ./config/biserver.priv.init.d/ "${BISERVER_PRIV_INITD}"/
COPY --chown=biserver:root ./config/biserver.init.d/ "${BISERVER_INITD}"/

# Set correct permissions to support arbitrary user ids
RUN /usr/share/biserver/bin/update-permissions.sh
