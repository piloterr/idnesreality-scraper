<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="iDNES Reality Scraper API by Piloterr – scrape iDNES Reality data as JSON" width="100%"></a>
</p>

# iDNES Reality Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr iDNES Reality Scraper API** lets you extract public data from iDNES Reality as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **iDNES Reality Property API** — Read one iDNES Reality apartment, including its price, location, area, description, and agency.
- **iDNES Reality Search API** — List apartments for sale on iDNES Reality for a keyword or a search URL, with price and location.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [iDNES Reality Property API](#idnes-reality-property-api) | `/v2/idnesreality/property` | 100 | Read one iDNES Reality apartment, including its price, location, area, description, and agency. |
| [iDNES Reality Search API](#idnes-reality-search-api) | `/v2/idnesreality/search` | 100 | List apartments for sale on iDNES Reality for a keyword or a search URL, with price and location. |

## Table of contents

- [How it works](#how-it-works)
- [iDNES Reality Property API](#idnes-reality-property-api)
- [iDNES Reality Search API](#idnes-reality-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## iDNES Reality Property API

Read one iDNES Reality apartment, including its price, location, area, description, and agency.

`GET | POST https://api.piloterr.com/v2/idnesreality/property` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | iDNES Reality apartment URL on reality.idnes.cz. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/idnesreality/property",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://reality.idnes.cz/detail/prodej/byt/praha-6-stochovska/6ad712b80f709a293e0bff1a/",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type IdnesRealityProperty = {
  id?: string;
  url?: string;
  area?: number;
  name?: string;
  floor?: string;
  image?: string;
  price?: number;
  images?: string[];
  layout?: string;
  category?: string;
  latitude?: number;
  location?: string;
  condition?: string;
  longitude?: number;
  ownership?: string;
  reference?: string;
  attributes?: {
    name?: string;
    value?: string;
  }[];
  offer_type?: string;
  agency_name?: string;
  description?: string;
  seller_email?: string;
  seller_phone?: string;
  building_type?: string;
  energy_rating?: string;
  price_display?: string;
};

const params = new URLSearchParams({
  "query": "https://reality.idnes.cz/detail/prodej/byt/praha-6-stochovska/6ad712b80f709a293e0bff1a/",
});

const response = await fetch(`https://api.piloterr.com/v2/idnesreality/property?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as IdnesRealityProperty;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/idnesreality/property
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://reality.idnes.cz/detail/prodej/byt/praha-6-stochovska/6ad712b80f709a293e0bff1a/"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "6ad712b80f709a293e0bff1a",
  "url": "https://reality.idnes.cz/detail/prodej/byt/praha-6-stochovska/6ad712b80f709a293e0bff1a/",
  "area": 27,
  "name": "Prodej bytu 1+kk 27 m²",
  "floor": "1. patro (2. NP)",
  "image": "https://sta-reality2.1gr.cz/sta/compile/thumbs/6/8/c/e9b69a1d537a49580be89fc7e32fe.jpg?gt=r",
  "price": 5490000,
  "images": [
    "https://sta-reality2.1gr.cz/sta/compile/thumbs/6/8/c/e9b69a1d537a49580be89fc7e32fe.jpg?gt=r",
    "https://sta-reality2.1gr.cz/sta/compile/thumbs/1/c/6/f0d057f38b4cb21f1fed58c82d0fc.jpg?gt=r"
  ],
  "layout": "1+kk",
  "category": "byt",
  "latitude": 50.082984,
  "location": "Stochovská, Praha 6 - Ruzyně",
  "condition": "novostavba",
  "longitude": 14.3118154,
  "ownership": "osobní",
  "reference": "IDNES-ESC_B2.9",
  "attributes": [
    {
      "name": "Číslo zakázky",
      "value": "IDNES-ESC_B2.9"
    },
    {
      "name": "Konstrukce budovy",
      "value": "smíšená"
    }
  ],
  "offer_type": "prodej",
  "agency_name": "SATPO management, s.r.o.",
  "description": "Prodej bytu 1+kk 27 m² s balkonem v rezidenční novostavbě, Praha 6\nSpeciální nabídka: parkovací stání ZDARMA ke všem bytům 3+kk až 5+kk.\n…",
  "seller_email": "info@satpo.cz",
  "seller_phone": "+420 702 205 205",
  "building_type": "smíšená",
  "energy_rating": "B",
  "price_display": "5 490 000 Kč"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string |  |
| `url` | string |  |
| `area` | integer |  |
| `name` | string |  |
| `floor` | string |  |
| `image` | string |  |
| `price` | integer |  |
| `images` | string[] |  |
| `layout` | string |  |
| `category` | string |  |
| `latitude` | number |  |
| `location` | string |  |
| `condition` | string |  |
| `longitude` | number |  |
| `ownership` | string |  |
| `reference` | string |  |
| `attributes[]` | object[] |  |
| `attributes[].name` | string |  |
| `attributes[].value` | string |  |
| `offer_type` | string |  |
| `agency_name` | string |  |
| `description` | string |  |
| `seller_email` | string |  |
| `seller_phone` | string |  |
| `building_type` | string |  |

## iDNES Reality Search API

List apartments for sale on iDNES Reality for a keyword or a search URL, with price and location.

`GET | POST https://api.piloterr.com/v2/idnesreality/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword or an iDNES Reality search URL on reality.idnes.cz. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/idnesreality/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "Praha",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type IdnesRealitySearch = {
  results?: {
    id?: string;
    url?: string;
    area?: number;
    name?: string;
    image?: string;
    price?: number;
    layout?: string;
    category?: string;
    location?: string;
    offer_type?: string;
    agency_name?: string;
    price_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: unknown;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "Praha",
});

const response = await fetch(`https://api.piloterr.com/v2/idnesreality/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as IdnesRealitySearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/idnesreality/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "Praha"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "6ad712b80f709a293e0bff1a",
      "url": "https://reality.idnes.cz/detail/prodej/byt/praha-6-stochovska/6ad712b80f709a293e0bff1a/",
      "area": 27,
      "name": "Prodej bytu 1+kk 27 m²",
      "image": "https://sta-reality2.1gr.cz/sta/compile/thumbs/5/a/c/f88d70dd032a250d1c6ac6e122b3e.webp",
      "price": 5490000,
      "layout": "1+kk",
      "category": "byt",
      "location": "Stochovská, Praha 6 - Ruzyně",
      "offer_type": "prodej",
      "agency_name": "SATPO management, s.r.o.",
      "price_display": "5 490 000 Kč"
    }
  ],
  "pagination": {
    "next": "https://reality.idnes.cz/s/prodej/byty/?page=1",
    "page": 1,
    "per_page": 26,
    "total_pages": null,
    "total_results": 35995
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].area` | integer |  |
| `results[].name` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].layout` | string |  |
| `results[].category` | string |  |
| `results[].location` | string |  |
| `results[].offer_type` | string |  |
| `results[].agency_name` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object |  |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | null |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Property | Search |
|---|---|---|
| cURL (Bash) | [`property`](examples/curl/property.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`property`](examples/php/property.php) | [`search`](examples/php/search.php) |
| C# | [`property`](examples/csharp/Property.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`property`](examples/go/property.go) | [`search`](examples/go/search.go) |
| Java | [`property`](examples/java/PropertyExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`property`](examples/ruby/property.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`property`](examples/nodejs/property.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — iDNES Reality plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape iDNES Reality?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/idnesreality/property` **100**, `/v2/idnesreality/search` **100**. See the [Piloterr website](https://www.piloterr.com) for plans.

### What data does the iDNES Reality API return?

Each endpoint returns structured JSON: **iDNES Reality Property** — `id`, `url`, `area`, `name`, `floor`, `image`; **iDNES Reality Search** — `results[]`, `results[].id`, `results[].url`, `results[].area`, `results[].name`, `results[].image`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Automobile.tn Scraper API](https://github.com/piloterr/automobiletn-scraper)
- [Autoplius Scraper API](https://github.com/piloterr/autoplius-scraper)
- [AutoScout24 Scraper API](https://github.com/piloterr/autoscout24-scraper)
- [Autotalli Scraper API](https://github.com/piloterr/autotalli-scraper)
- [Autotrader Scraper API](https://github.com/piloterr/autotrader-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library).
- 🔑 [Get your API key](https://app.piloterr.com).

---

<p align="center">
  <a href="https://www.piloterr.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>iDNES Reality is a trademark of its respective owner. This repository is not affiliated with or endorsed by iDNES Reality. Examples are released under the MIT license.</sub>
