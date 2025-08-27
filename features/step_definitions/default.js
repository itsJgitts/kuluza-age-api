const { request, settings } = require('pactum');
const { Before } = require('@cucumber/cucumber');

Before(() => {
  request.setBaseUrl('https://api.agify.io/');
  settings.setReporterAutoRun(false);
});