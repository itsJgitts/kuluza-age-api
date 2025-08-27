Sample API tests using cucumber for age verification api: https://agify.io/

node: 22.18.0
npm: 10.9.3

**Issues and nice to haves:**
- Comparing age with a country id versus an age without country id. Unable to add this test as I have no knowledge on ensuring the name having a different age in both scenarios. If we knew that we could use expect from pactum to valid the age value from the response

- API error for Payment required. I dont have access to an API key with no payment details

- API error for Free tier limit exceeded. The api ignores when I try to manipulate the header x-rate-limit-remaining and proceeds with a 200 response.

