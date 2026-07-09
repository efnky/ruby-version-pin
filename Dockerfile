FROM ruby:3.3.5-slim AS builder
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends build-essential && rm -rf /var/lib/apt/lists/*
COPY Gemfile Gemfile.lock ./
RUN bundle config set --local path 'vendor/bundle' && bundle install --jobs 4 --binstubs=vendor/bundle/bin

FROM ruby:3.3.5-slim
WORKDIR /app
RUN groupadd -r appuser && useradd -r -g appuser -u 1001 appuser
COPY --from=builder /app/vendor/bundle ./vendor/bundle
COPY --from=builder /app/.bundle ./.bundle
COPY --from=builder /app/Gemfile /app/Gemfile.lock ./
COPY . .
RUN bundle config set --local path 'vendor/bundle'
EXPOSE 3000
USER 1001
CMD ["vendor/bundle/bin/rackup", "-o", "0.0.0.0", "-p", "3000"]