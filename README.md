# QA Bootcamp: Week 3 starter

This is your starting point for Week 3. Create your own copy with **Use this template**, then clone your copy.

## What's in here

| Folder | What it's for |
|---|---|
| `data/` | `shop.db`, a SQLite database for an online hardware shop (customers, products, orders, order_items). |
| `sql/` | Your SQL queries go here. |
| `python_basics/` | Your Python practice scripts go here. |
| `src/` | Code you will test: `chatbot/` (a returns-policy chatbot) and `agent/` (a customer-support agent). Treat both as black boxes: test them through their functions and don't read their code. |
| `tests/` | Your pytest tests. `test_setup.py` checks your environment is ready. |

## You need

Python 3.9 or newer. Check with `python3 --version` (on Windows: `python --version`).

## Set up

Create a virtual environment in the project folder:

```bash
python3 -m venv venv
```

Activate it.

Mac or Linux:

```bash
source venv/bin/activate
```

Windows:

```
venv\Scripts\activate
```

Install the packages:

```bash
pip install -r requirements.txt
```

## Run the tests

```bash
pytest
```

You should see `1 passed`. Because `pytest.ini` puts `src` on the path, your tests can import the code directly:

```python
from chatbot import ask, all_answers
from agent import run_agent
```
## Week 3 Day 12 – SQL and Python Practice

### SQL Data Quality Checks
Added `sql/data-quality.sql` with five queries checking:
- Orders referencing non-existent customers.
- Duplicate customer emails.
- Invalid order-item quantities.
- Negative product stock.
- Orders without order items.

### Python Basics
Added three beginner exercises in `python_basics/`:
- `dictionaries.py` – dictionary creation, accessing values and using `.get()`.
- `functions.py` – function definitions, parameters and function calls.
- `conditionals.py` – conditional logic using `if`, `elif` and `else`.

### Python Profile Validator
Added `src/profile_validator.py`, recreating the Week 2 TypeScript profile validator in Python. It safely handles missing `settings` and `notifications` keys.

### How to Run

```bash
python python_basics/dictionaries.py
python python_basics/functions.py
python python_basics/conditionals.py
python src/profile_validator.py
```

Run the SQL queries in DBeaver using `data/shop.db`.