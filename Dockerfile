FROM python:3.11-slim

WORKDIR /course

RUN pip install --no-cache-dir \
    pandas \
    scikit-learn \
    matplotlib \
    seaborn \
    notebook \
    jupyterlab \
    ipykernel \
   "elasticsearch~=8.13.0"
    
