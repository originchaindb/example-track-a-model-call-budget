# Track a model call budget

**Machine translation platforms** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#4009) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#track-a-model-call-budget)

**Which part of the workload could caching save?** A translation app reuses long instructions. Counting every input token as fresh work would hide how much of the prompt came from the cache.

Imagine highlighting words that have already been processed. Only unmarked input counts as fresh under our simplified rule. Replies are a separate pile.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-track-a-model-call-budget.git
cd example-track-a-model-call-budget
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | sent | received | cached |
| --- | --- | --- | --- |
| A | 100 | 20 | 40 |
| B | 200 | 50 | 100 |
| C | 80 | 30 | 0 |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.usage_log` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT id, sent - cached AS fresh
FROM unishop.usage_log
ORDER BY id;
```

Subtract cached input from the sent amount for each request. The first call has sixty fresh tokens.

### 2. Answer the question

```sql
SELECT SUM(sent - cached) AS fresh, SUM(received) AS replies
FROM unishop.usage_log;
```

Add the fresh inputs and replies separately. Two hundred forty fresh input tokens and one hundred reply tokens appear.

```json
[
  {
    "fresh": 240,
    "replies": 100
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.


## Try a change

These are counts, not a bill. A provider may charge different rates for each category, including cache reads.

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
