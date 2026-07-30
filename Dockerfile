# Use python 3.11 base image
FROM python:3.11-slim
# Set working dir
WORKDIR /app
# Copy the requirements and install the dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
# Copy the rest of the application code
COPY . .
 # Expose the application port
EXPOSE 8000
# Run the following command to start FastAPI app
CMD ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8000"]
