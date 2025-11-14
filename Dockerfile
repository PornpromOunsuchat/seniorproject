# Base: TensorFlow GPU image
FROM tensorflow/tensorflow:2.17.0-gpu

ENV DEBIAN_FRONTEND=noninteractive

# System dependencies
RUN apt-get update && apt-get install -y \
    libgl1 \
    libglib2.0-0 \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# Install Python dependencies
RUN pip install --upgrade pip && \
    pip install --no-cache-dir "numpy<2" pandas matplotlib seaborn plotly scikit-learn pillow opencv-python jupyterlab tqdm

# Install PyTorch (CUDA 12.1 version)
RUN pip install --no-cache-dir torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu121

# Working directory
WORKDIR /app

EXPOSE 8888

# Start JupyterLab
CMD ["jupyter-lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--allow-root", \
     "--NotebookApp.allow_origin='*'", "--NotebookApp.allow_remote_access=True", \
     "--NotebookApp.token=''", "--NotebookApp.password=''"]
