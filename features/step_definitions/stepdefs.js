const pactum = require('pactum');
const { Given, When, Then, Before, After } = require('@cucumber/cucumber');
const { spec: createSpec } = pactum;
const { expect } = require('pactum');

Given('I request details for {string}', async function (name) {
    this.spec = createSpec()
        .get('/')
        .withQueryParams('name', name)
    await this.spec;
});

Given('I request details without a name', async function () {
    this.spec = createSpec()
        .get('/')
    await this.spec;
});

Given('I request details for {string} and {string}', async function (name1, name2) {
    this.spec = createSpec()
        .get('/')
        .withQueryParams('name[]', name1)
        .withQueryParams('name[]', name2)
        .withQueryParams('apikey', 'c9462f6541323a7b91290b26df15429f')
    await this.spec;
});

Given('I request details for {string} with country ID {string}', async function (name, countryId) {
    this.spec = createSpec()
        .get('/')
        .withQueryParams('name', name)
        .withQueryParams('country_id', countryId)
    await this.spec;
});


Given('I request details for {string} with an invalid API key', async function (name) {
    this.spec = createSpec()
        .get('/')
        .withQueryParams('name', name)
        .withQueryParams('apikey', '123')
    await this.spec;
});

When('I receive a response', async function () {
    await this.spec.toss();
});

Then('I expect response should have a status {int}', function (code) {
    this.spec.response().should.have.status(code);
});

Then(/^I expect response body should contain (.*)$/, function (value) {
  this.spec.response().should.have.bodyContains(value);
});

Then('I expect response should have {int} items', function (expectedCount) {
  this.spec.expectJson(['json: array']);
  this.spec.expectJsonLength(expectedCount);
});

Then('I expect each item should have {string} and {string} fields', function (field1, field2) {
  this.spec.expectJsonMatch([
    {
      [field1]: "string",
      [field2]: "number"
    }
  ]);
});


