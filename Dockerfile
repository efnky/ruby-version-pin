FROM ruby:3.3.5-slim AS builder
WORKDIR /app
COPY Gemfile Gemfile.lock ./
RUN bundle config set --local deployment 'true' && \
    bundle config set --local without 'development test' && \
    bundle install --jobs 4

FROM ruby:3.3.5-slim
WORKDIR /app
RUN groupadd -r appuser && useradd -r -g appuser -u 1001 appuser
COPY --from=builder /app/vendor/bundle ./vendor/bundle
COPY --from=builder /app/.bundle ./.bundle
COPY . .
EXPOSE 3000
USER 1001
CMD ["bundle", "exec", "rackup", "-o", "0.0.0.0", "-p", "3000"]