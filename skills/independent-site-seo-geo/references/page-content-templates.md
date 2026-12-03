# Page and Content Templates

Use this reference for TDKU, page optimization, blog/GEO drafting, prompt creation, publishing QA, and schema decisions.

## 1. TDKU Output

Always treat Title, Description, Keywords, and URL as search-intent design, not form filling.

Output:

- Focus keyword
- 4-8 secondary keywords
- Search intent and funnel stage
- Suggested page type
- URL slug
- SEO title / meta title
- Meta description
- Excerpt, different from meta description
- H1
- Opening paragraph with the focus keyword naturally included
- Internal links and CTA

Length guidance:

- Follow the user's requested character limits when provided.
- Otherwise aim for concise metadata: around 50-60 English characters for title and 140-160 English characters for meta description, or around 80-120 Chinese characters when writing Chinese metadata.

## 2. Page Optimization Template

```markdown
## Page Diagnosis
- Page type:
- Primary keyword:
- Secondary keywords:
- Search intent:
- Business model:
- Conversion target:

## TDKU
- Title:
- Description:
- Keywords:
- URL:
- Excerpt:

## Recommended Structure
# H1

Opening answer paragraph.

## H2: Problem / buyer intent
## H2: Product/category/application fit
## H2: Comparison table or specification table
## H2: Proof and trust
## H2: FAQ
## H2: CTA / next step

## Internal Links
- Link to:
- Anchor text:

## Tracking
- Track:
```

## 3. GEO-Friendly Content Modules

Use only modules that match intent:

- Direct answer: 2-4 sentences at the top.
- Definition: explain the keyword/product/problem in plain language.
- Comparison table: types, use cases, pros/cons, budget, specs, supplier/product options.
- Steps: only when the query contains how to, choose, make, use, install, maintain, or troubleshoot intent.
- Checklist: publish, purchase, supplier selection, quality inspection, installation, maintenance.
- FAQ: visible questions and answers, matching real user/search questions.
- Trust proof: reviews, UGC, certifications, cases, factory story, warranty, returns, shipping, third-party mentions.
- Internal links: pillar, cluster blog, category, product, About/quality, Contact/RFQ/cart.
- CTA: one clear next action.

## 4. Blog / GEO Article Template

For B2B supplier/manufacturer content:

```markdown
# [Keyword]: Practical Guide for [Target Buyer]

Opening summary: answer the topic directly and mention who it is for.

## What Is [Keyword]?
Definition and scope.

## Why [Keyword] Matters
Business risk, procurement problem, compliance, cost, quality, delivery, or application need.

## Types of [Keyword]
Use a 3-column table: type, best use, key consideration.

## How to Customize or Specify [Keyword]
Discuss logo, size, material, thickness, color, temperature, packaging, compatibility, or other real parameters.

## Core Benefits of [Keyword]
Use a 3-column table: benefit, why it matters, buyer check.

## How to Choose a [Keyword] Supplier
Discuss industry experience, response speed, product range, certifications, cases, lead time, samples, and communication.

## Why Choose [Brand]
Use only true proof: capabilities, service model, certifications, cases, factory/OEM background, logistics support.

## FAQ
5-8 visible FAQs.

## Final Thoughts
Summarize and provide RFQ/contact/sample CTA if appropriate.
```

For B2C ecommerce content:

```markdown
# [Keyword]: Practical Guide for [Buyer / Use Case]

Opening summary: answer who should buy it and why.

## Quick Answer
40-80 words for AI extraction.

## What Is [Keyword]?
Definition and product/category scope.

## Who Should Choose This?
Buyer profiles, use cases, and who should skip it.

## Options or Comparison
Table by type, budget, use case, pros, and tradeoffs.

## How to Choose [Keyword]
Steps only when useful.

## Recommended Product or Features
Use real specs and honest tradeoffs.

## Reviews, Warranty, Returns, and Shipping
Use real visible proof or placeholders.

## Common Mistakes
Practical buyer mistakes.

## FAQ
5-8 visible FAQs.

## Final Thoughts
CTA to category/product/add-to-cart/email signup.
```

## 5. AI Prompt Pattern

Use this when the user asks for a reusable prompt:

```text
你是一个独立站 SEO+GEO 内容策略师。

项目/品牌：
业务模式：B2B / B2C / DTC / hybrid
产品/品类：
目标国家：
目标客户：
核心关键词：
辅助关键词：
目标页面类型：
转化目标：
可用证据：评论、UGC、认证、案例、工厂/OEM、保修、退换货、配送、第三方提及
竞品或参考页面：
输出语言：

请先判断搜索意图和页面类型，再输出：
1. TDKU
2. H1/H2/H3 结构
3. 开头直接答案
4. GEO 友好模块：定义、表格、步骤、FAQ、Checklist、证据、内链、CTA
5. 发布检查清单
6. 7/30/60 天复盘指标

要求：
- 一个主关键词只对应一个主页面。
- B2B 和 B2C 转化语言不要混用。
- 不编造评论、价格、库存、认证、案例或第三方背书。
- Schema 只能匹配页面可见内容。
```

## 6. Publishing Checklist

- TDKU complete and intent-aligned.
- H1 appears once; H2/H3 hierarchy is clear.
- Focus keyword appears naturally in title, URL, first paragraph, and at least one section where appropriate.
- Page has direct answer, table, FAQ, internal links, proof, and CTA.
- Blog supports pillar/product/category pages rather than competing with them.
- B2B page has inquiry/contact/RFQ/sample path when appropriate.
- B2C page has reviews/UGC/warranty/returns/shipping/product CTA when appropriate.
- Schema matches visible content. Use FAQPage only for visible FAQs; HowTo only for visible steps; Product only on a real product page with true offer/review/price/availability data.
- Tracking is planned: product click, add to cart, inquiry, form submit, WhatsApp click, email signup, internal-link click, discount-code click.

## 7. GEO QA

Ask before publishing:

- Can a person understand the answer in the first 10 seconds?
- Can Google identify the primary topic from title, URL, H1, first paragraph, and internal links?
- Can AI extract a direct answer, definition, table, steps, FAQ, and proof without guessing?
- Are brand entity signals visible and consistent across About, author/team, certifications, cases, social profiles, and third-party mentions?
- Does the content still feel useful if all schema is removed?
