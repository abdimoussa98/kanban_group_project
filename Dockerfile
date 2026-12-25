# Runs this 2021 app on the Ruby, Rails and Node versions it was written for.
FROM node:14-buster-slim AS node

FROM ruby:2.7.2
COPY --from=node /usr/local/bin/node /usr/local/bin/node
COPY --from=node /opt /opt
RUN ln -s /opt/yarn-*/bin/yarn /usr/local/bin/yarn

ENV RAILS_ENV=development DISABLE_SPRING=1
WORKDIR /app

COPY Gemfile Gemfile.lock ./
# mimemagic 0.3.5 was pulled from RubyGems, so move only that gem to 0.3.10,
# and only in the image's copy of Gemfile.lock.
RUN bundle lock --update mimemagic --conservative && bundle install --jobs 4

COPY package.json yarn.lock ./
RUN yarn install --frozen-lockfile

# Copy the app without overwriting the adjusted Gemfile.lock.
COPY . /src
RUN rm /src/Gemfile.lock && cp -a /src/. /app/ && rm -rf /src \
 && bundle exec rails webpacker:compile

EXPOSE 3000
CMD ["sh", "-c", "rm -f tmp/pids/server.pid && bundle exec rails db:prepare && exec bundle exec rails server -b 0.0.0.0"]
