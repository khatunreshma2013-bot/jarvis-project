# MARK LVI — PC AI Assistant upgrade notes (বাংলা)

## এই ZIP-এ কী যোগ হয়েছে
মূল MARK LVI প্রজেক্ট রেখে `plugins/`-এ পাঁচটি নতুন opt-in tool যোগ করা হয়েছে:

- `trading_lab.py`: NSE/BSE গবেষণার জন্য closing-price input, SMA/RSI-style indicator এবং simplified backtest। এটি **লাইভ অর্ডার দেয় না** এবং নির্ভরযোগ্য market-data feed যুক্ত নয়।
- `social_content_studio.py`: YouTube/Facebook/Instagram-এর draft title, caption, hashtag ও approval reminder। **এখনও প্ল্যাটফর্মে প্রকাশ করে না**; official API/OAuth setup আলাদা করে দরকার।
- `website_app_builder.py`: `generated_projects/`-এর ভিতরে ছোট static website starter তৈরি করে।
- `media_studio.py`: image/video generation prompt বানায়। **নিজে ছবি/ভিডিও render করে না**; উপযুক্ত model/service integration লাগবে।
- `code_health_check.py`: project-এর Python ফাইলের syntax read-only ভাবে পরীক্ষা করে; code execute করে না।
- `business_growth_planner.py`: দেওয়া business context থেকে customer validation ও 90-day growth plan-এর draft বানায়; live market research করে না।
- `client_order_intake.py`: website/app client-এর brief ও scope প্রশ্ন সাজায়; client-কে message পাঠায় বা order accept করে না।

এই নতুন plugin-গুলো core app-এর সঙ্গে auto-discovery পদ্ধতিতে যুক্ত হওয়ার জন্য তৈরি। মূল app-এর সব feature বা সব external integration এখানে সম্পূর্ণ end-to-end পরীক্ষা করা হয়নি।

## Windows PC-তে চালানো
1. ZIP-টি Extract All করে একটি সহজ path-এ রাখুন, যেমন `C:\MARK-LVI`.
2. Python 3.11 বা 3.12 (64-bit) install করুন এবং installer-এ **Add Python to PATH** নির্বাচন করুন।
3. folder-এর ভিতরে `setup_windows.bat` double-click করুন। এটি virtual environment বানিয়ে project-এর dependency install করবে; internet দরকার। কিছু audio/Qt dependency আপনার PC-তে আলাদা troubleshooting চাইতে পারে।
4. setup শেষ হলে `run_windows.bat` double-click করুন।
5. app-এর settings/setup screen-এ Google AI Studio/Gemini API key দিন। API key public chat বা screenshot-এ শেয়ার করবেন না।

## Manual command
```bat
py -3.11 -m venv .venv
.venv\Scripts\python.exe -m pip install --upgrade pip
.venv\Scripts\python.exe setup.py
.venv\Scripts\python.exe main.py
```

## গুরুত্বপূর্ণ সীমাবদ্ধতা ও নিরাপত্তা
- Trading plugin educational calculation only; backtest-এ brokerage, taxes, slippage, corporate actions ও data quality সম্পূর্ণ মডেল করা হয় না। বাস্তব টাকা দিয়ে সিদ্ধান্ত নেওয়ার আগে নিজে যাচাই করুন।
- Live trading/broker order placement এই patch-এ নেই। পরে broker API যুক্ত করলেও order দেওয়ার আগে explicit confirmation, limits ও audit log লাগবে।
- `trading_lab.py`-এর 24/7 live monitoring নেই; তার জন্য market-data feed, persistent service, alerting এবং অনুমোদিত broker integration আলাদা করে তৈরি করতে হবে।
- Social posting এই patch-এ draft-only। Official YouTube/Meta API credentials, app review/permissions এবং account eligibility না থাকলে auto-post হবে না।
- Media plugin prompt-only; free image/video generation নিশ্চয়তা দেয় না। Free quota/service limits পরিবর্তনশীল।
- Website builder starter template তৈরি করে, production-grade website/app বা hosting deployment নয়।
- Self-modification স্বয়ংক্রিয়ভাবে source overwrite করে না। Code changes review, backup ও tests ছাড়া apply করা উচিত নয়।
- API keys source code-এ লিখবেন না; public repository-তে `config/api_keys.json` upload করবেন না।
