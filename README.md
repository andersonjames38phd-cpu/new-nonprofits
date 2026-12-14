# New Nonprofits List: IRS Approved 501(c)(3) Organizations and Leads

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/new-nonprofits)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.002%20per%20nonprofit-brightgreen)](#pricing)

**Export newly approved US nonprofits with name, EIN, approval month, 501(c) type, category, address, revenue and assets.** Filter by state, city, ZIP, cause, public charity or private foundation. Data comes from the official IRS list of exempt organizations. No API key.

The IRS file of 7 December 2026 lists 23,607 organizations approved from September to November. 22,557 are 501(c)(3), 1,156 are private foundations, and California, Texas and Florida lead by state.

**Try it now →** [apify.com/Turboextract/new-nonprofits](https://apify.com/Turboextract/new-nonprofits)

---

## Why this exists

- The IRS publishes its nonprofit list as four CSV files, 345 MB in total.
- Types, causes and foundation status are number codes that need a lookup table.
- Long names are broken in the middle of a word.
- Firms that serve nonprofits want the new ones each month, by state and cause.

---

## Who this is for

- **Accountants and bookkeepers** who serve nonprofits
- **Insurance agents** selling directors and officers or liability cover
- **Donor, fundraising and membership software** vendors
- **Grant writers, banks and payroll** companies
- **Researchers and journalists** covering the nonprofit sector

---

## What you get

```json
{
  "name": "COMPASSION CIRCLE DREAM FOUNDATION",
  "otherName": null,
  "ein": "33-2167838",
  "approvedMonth": "2026-10",
  "taxCode": "501(c)(3)",
  "organizationType": "Public charity",
  "category": "Animals",
  "nteeCode": "D20",
  "donationsDeductible": true,
  "address": "12348 VENTURA BLVD UNIT 423",
  "city": "Studio City",
  "state": "CA",
  "zip": "91604-2526",
  "revenue": 1079416,
  "income": 1079416,
  "assets": 871696,
  "latestTaxPeriod": "2025-10",
  "isGroupMember": false,
  "irsUrl": "https://apps.irs.gov/app/eos/detailsPage?ein=332167838",
  "dataAsOf": "2026-12-07"
}
```

---

## How it works

```mermaid
flowchart LR
    A[States, months and filters] --> B[IRS exempt organization files] --> C[Newest approvals first] --> D[One clean row per nonprofit]
```

---

## Quick start

1. Click **Try for free**.
2. Set **Approved within months**, like 3.
3. Add **States**, like `TX`, or pick **Categories**, like Education or Animals.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~new-nonprofits/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"states":["TX"],"approvedWithinMonths":2,"organizationType":"publicCharity","maxResults":1000}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/new-nonprofits").call(run_input={"categories":["D"],"keywords":["rescue"]})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["name"], row["ein"], row["city"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `approvedWithinMonths` | 3 | Approved in the last N months of the newest IRS file |
| `states` | – | State codes |
| `cities` | – | City names |
| `zipCodes` | – | ZIP codes or prefixes |
| `categories` | – | Cause letters, like B for education or X for religion |
| `organizationType` | any | Public charity, private foundation or other 501(c) |
| `keywords` | – | Words in the name |
| `minRevenue` | 0 | Minimum revenue in US dollars |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.002 per nonprofit delivered.** 1,000 nonprofits cost $2.

| Option | Cost |
|---|---|
| **New Nonprofits List** | **$2 per 1,000 nonprofits** |
| Paid nonprofit databases | $100s per month |
| Opening 345 MB of IRS files in Excel | hours every month |

---

## Common use cases

- **New nonprofit lists** by state and cause
- **Foundation prospecting** for advisers and grant seekers
- **Territory lists** by city and ZIP
- **EIN lookups** by name
- **Datasets** on the nonprofit sector for research or AI

---

## Tips for best results

- The IRS publishes a new file about once a month, so a monthly schedule catches every new approval.
- Pick your states to make the run faster. The actor then reads only the regional file it needs.
- The approval month can be later than the founding date. Some older groups are approved again after they lost their status.

---

## Pairs well with

- [New Business Registrations](https://apify.com/Turboextract/new-business-registrations): new companies in five US states
- [Grants.gov Scraper](https://apify.com/Turboextract/grants-gov-opportunities): federal grants that nonprofits can apply for
- [New Child Care Centers](https://apify.com/Turboextract/new-childcare-centers): newly licensed centers in four states

---

## FAQ

**Do I need a key?** No. The actor reads the public files on irs.gov.

**Are phone numbers or emails included?** No. The IRS does not publish them.

**Are the names of officers included?** No. The IRS file has a contact name for some groups, and the actor leaves it out.

**Why are revenue and assets empty?** A new nonprofit has not filed a yearly return yet.

**Are churches included?** Only churches that applied. Churches do not have to ask the IRS for approval.

---

## SEO keywords

new nonprofits list, newly formed nonprofits, new 501c3 list, nonprofit leads, IRS exempt organizations data, nonprofit EIN list, nonprofit database export, new charities by state, private foundation list, nonprofit mailing list, IRS BMF scraper

---

## Support

- Actor page: https://apify.com/Turboextract/new-nonprofits
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.
