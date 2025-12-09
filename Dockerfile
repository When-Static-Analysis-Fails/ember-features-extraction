FROM python:3.10.12

WORKDIR /usr/app

COPY . .

RUN apt install curl openssl
RUN curl -sSL https://install.python-poetry.org | python3 - && \
    ln -s /root/.local/bin/poetry /usr/local/bin/poetry

RUN poetry install

#RUN sed -i "s|version_match = re.search('\\\\b(\\\\d\\\\.\\\\d\\\\.\\\\d[a-z]*)\\\\b', version_string)|version_match = re.search('\\\\b(\\\\d\\\\.\\\\d\\\\.\\\\d+[a-z]*)\\\\b', version_string)|" .venv/lib/python3.13/site-packages/oscrypto/_openssl/_libcrypto_ctypes.py

ENTRYPOINT ["poetry", "run", "python", "-m", "ember.feature_extraction"]