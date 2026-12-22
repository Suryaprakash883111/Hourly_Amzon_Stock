
# Amazon Stock Prediction Dashboard
FROM nginx:alpine

# Set working directory
WORKDIR /usr/share/nginx/html

# Remove default Nginx web page
RUN rm -rf ./*

# Copy dashboard HTML and supporting data files
COPY docs/index.html ./index.html
COPY docs/data/ ./data/

# Expose web application port
EXPOSE 80

# Start Nginx in foreground
CMD ["nginx", "-g", "daemon off;"]
