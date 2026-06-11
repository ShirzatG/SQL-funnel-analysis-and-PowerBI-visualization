# 🛒 E-Commerce Funnel Analysis — PostgreSQL + Power BI
An end-to-end funnel analysis project that tracks user progression through a four-stage e-commerce flow — from landing on the home page to completing a purchase. Built with PostgreSQL for data modeling and analysis, and Power BI for interactive visualization.

### The funnel consists of four stages:

Home Page  
Search Page  
Payment Page  
Payment Confirmation

## Objectives
Measure conversion rates at each stage of the funnel
Identify where users drop off
Analyze conversion by device and gender
Track user acquisition and conversion trends over time
Perform cohort and segmentation analysis
## Dataset Structure
## 🗂️ Database Schema

### Event Tables

Each table captures users who reached that stage of the funnel:

| Table | Description |
|---|---|
| `home_page` | Users who visited the home page |
| `search_page` | Users who performed a search |
| `payment_page` | Users who reached the payment page |
| `payment_confirmation` | Users who completed a purchase |
| `users` | User metadata (date, device, sex) |

### Views

| View | Description |
|---|---|
| `events` | Unions all four stage tables into a single long-format event log |
| `funnel` | Pivots events into one row per user with binary flags per stage |

---

## 📊 SQL Analyses

### Core Funnel Metrics
- **Overall conversion rate** from home page to confirmed purchase
- **Stage-by-stage drop-off rates**: home → search → payment → confirmation

### Segmentation
- Conversion rate by **device** (mobile, desktop, tablet, etc.)
- Conversion rate by **gender**
- Conversion rate by **device × gender** combination

### Time-Based Trends
- **Weekly user acquisition** and volume trends
- **Day-of-week** signup and conversion patterns
- **Daily cohort** analysis by signup date
- **Monthly cohort** analysis

### Abandonment
- Overall **payment abandonment rate** (users who reached payment but didn't confirm)
- Payment abandonment rate broken down by **device**

## Data Modeling Approach

Create four tables for each event stage and import the CSV files 
<img width="600" height="500" alt="Screenshot 2026-05-02 201942" src="https://github.com/user-attachments/assets/c1fe4a3b-3c6a-450f-8234-d5d681c18b32" />


## 1. Events View (Event-Level Data)

A unified events view was created by combining all funnel stages into a single structure.
<img width="600" height="500" alt="Screenshot 2026-05-02 202340" src="https://github.com/user-attachments/assets/13eb771a-4edd-4eb8-9d7d-c2d397857f3f" />

## 2. Funnel View (User-Level Aggregation)

The funnel view aggregates event data into a single row per user with binary indicators for each stage.
<img width="800" height="300" alt="Screenshot 2026-05-02 202708" src="https://github.com/user-attachments/assets/097ef4be-add4-4395-a5a0-4fc47c417754" />


---

## 📈 Power BI Dashboard

The Power BI dashboard connects directly to the PostgreSQL database and visualizes all key funnel metrics in an interactive report.

### Dashboard Pages

| Page | Description |
|---|---|
| **Funnel Overview** | Stage-by-stage drop-off visualization with overall conversion KPIs |
| **Segmentation** | Conversion rate breakdown by device and gender |
| **Trends** | Weekly and monthly acquisition and conversion over time |
| **Abandonment** | Payment abandonment rate by device and segment |

### Preview

**Funnel Overview**
<img width="2782" height="1575" alt="Screenshot 2026-06-10 200529" src="https://github.com/user-attachments/assets/a1e569cb-cb17-43f5-83d4-6384ab83a872" />


**Segmentation**
<img width="2787" height="1571" alt="Screenshot 2026-06-10 200559" src="https://github.com/user-attachments/assets/b8bf607b-9747-4fbf-b11e-e4344ae0cc3a" />


**Trends**
<img width="2787" height="1578" alt="Screenshot 2026-06-10 200617" src="https://github.com/user-attachments/assets/f6df45b6-8beb-44ea-8b0e-beddfbeb205f" />


**Abandonment**
<img width="2780" height="1583" alt="Screenshot 2026-06-10 200631" src="https://github.com/user-attachments/assets/53b3f2dd-f7cb-4691-93be-1cd05c16b703" />













## 💡 Key SQL Concepts Used

- `UNION ALL` to consolidate multi-table event data into a single view
- `MAX(CASE WHEN ...)` pivot pattern to build per-user funnel flags
- `DATE_TRUNC` for weekly and monthly cohort bucketing
- `TO_CHAR` for day-of-week labeling
- Conversion and abandonment rates as computed ratios

---

## 🔍 Key Insights

### Funnel Conversion (90,400 total users)

| Stage | Conversion Rate |
|---|---|
| Home → Search | 50% |
| Search → Payment | 13% |
| Payment → Confirmation | 7% |
| **Overall (Home → Confirmation)** | **1%** |

The steepest drop-off occurs at the **Search → Payment** stage, where 87% of users who searched did not proceed to payment. This is the highest-priority area for optimization — friction in the product discovery or cart flow is likely responsible.

---

### Device Performance

| Device | Conversion Rate |
|---|---|
| Mobile | ~1.00% |
| Desktop | ~0.25% |

**Mobile users convert 4× better than Desktop users**, which is a notable and counterintuitive finding. This may reflect a more intent-driven mobile audience or a more optimized mobile experience. Desktop abandonment is significantly higher at 95% vs Mobile at 90%.

---

### Gender Breakdown

| Gender | Conversion Rate |
|---|---|
| Female | ~0.53% |
| Male | ~0.47% |

Conversion rates between genders are nearly identical, with females converting marginally higher. Gender is not a strong differentiating factor in this dataset.

---

### Device × Gender Segmentation

| Device | Gender | Users | Conversion Rate |
|---|---|---|---|
| Mobile | Female | 15,078 | ~1.11% |
| Mobile | Male | 15,122 | ~0.89% |
| Desktop | Male | 30,203 | ~0.25% |
| Desktop | Female | 29,997 | ~0.25% |

**Mobile Female is the highest-converting segment at 1.11%.** Desktop performance is uniformly low regardless of gender, reinforcing that device type is the dominant factor in conversion — not demographics.

---

### Payment Abandonment

| Metric | Value |
|---|---|
| Users who reached payment | 6,030 |
| Users who completed purchase | 452 |
| Overall abandonment rate | **92.5%** |
| Desktop abandonment | 95.0% |
| Mobile abandonment | 90.0% |

Payment abandonment is critically high at 92.5%. Only 452 out of 6,030 users who reached the payment page completed their purchase. Desktop has a notably worse abandonment rate, suggesting checkout UX issues specific to that experience.

---

### Day of Week

| Day | Users | Conversion Rate |
|---|---|---|
| Thursday | 13,444 | 0.49% |
| Monday | 12,955 | **0.59%** |
| Sunday | 12,922 | 0.48% |
| Wednesday | 12,831 | 0.42% |
| Saturday | 12,801 | 0.55% |
| Friday | 12,750 | 0.42% |
| Tuesday | 12,697 | 0.54% |

Traffic volume is relatively consistent across all days of the week (~12,700–13,400 users). **Monday has the highest conversion rate (0.59%)** while Wednesday and Friday are the lowest (0.42%). Targeted promotions on high-intent days like Monday could improve overall conversion.

---

### Monthly Cohort (Jan–Apr 2015)

| Month | Users | Conversion Rate |
|---|---|---|
| January 2015 | 22,600 | **0.83%** |
| February 2015 | 22,600 | 0.77% |
| March 2015 | 22,600 | 0.19% |
| April 2015 | 22,600 | 0.20% |

Each monthly cohort is evenly sized at 22,600 users. **January had the strongest conversion (0.83%)**, while March saw a sharp drop to 0.19% — less than a quarter of January's rate. This may indicate a seasonal effect, a product/marketing change, or data quality issues worth investigating.

---


## 📝 Notes

- The `funnel` view uses `MAX(date)` and `MAX(device)` per user — if a user has multiple sessions, only the latest values are retained. Consider using `MIN(date)` to anchor to the first session if multi-session tracking is needed.
- `LEFT JOIN` on `users` means users missing from the `users` table will still appear in the funnel with null metadata.

---


