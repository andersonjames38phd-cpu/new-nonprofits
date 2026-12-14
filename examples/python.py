"""New Nonprofits List - Python example.

pip install apify-client
export APIFY_TOKEN=your_token
"""
import os

from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

# New public charities in Texas
run = client.actor("Turboextract/new-nonprofits").call(run_input={
    "states": [
        "TX"
    ],
    "organizationType": "publicCharity",
    "approvedWithinMonths": 2,
    "maxResults": 1000
})

# Stream every item
for item in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(item.get("name"), item.get("ein"), item.get("city"))

# Or fetch one page of items
page = client.dataset(run["defaultDatasetId"]).list_items(limit=100)
print(f"{page.total} items in dataset")
