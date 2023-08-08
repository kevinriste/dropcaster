FROM ruby:alpine

RUN apk add --no-cache git build-base

WORKDIR /dropcaster

# add source code
ADD bin /dropcaster
ADD doc /dropcaster
RUN mkdir -p /dropcaster/lib/dropcaster
ADD lib/dropcaster/version.rb /dropcaster/lib/dropcaster
ADD templates /dropcaster
ADD test /dropcaster
ADD website /dropcaster
ADD dropcaster.gemspec /dropcaster
ADD Gemfile /dropcaster
ADD Gemfile.lock /dropcaster
ADD Guardfile /dropcaster
ADD Rakefile /dropcaster
ADD templates /dropcaster
ADD test /dropcaster

# install gems
RUN bundle config set --local silence_root_warning 1
RUN bundle config set --local without 'development test'
RUN bundle install --jobs 4

ADD . /dropcaster

# install it locally
RUN gem install rake
RUN rake --require 'bundler/gem_tasks' install:local

# assume mp3 files mounted to this directory
WORKDIR /public_html

CMD dropcaster
