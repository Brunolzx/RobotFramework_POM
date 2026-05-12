# Robot Framework E2E Tests — Automation Exercise 🤖

End-to-end test suite for the [Automation Exercise](https://www.automationexercise.com/) website, built with **Robot Framework** and **SeleniumLibrary** using the **Page Object Model (POM)** pattern.

![Robot Framework](https://img.shields.io/badge/Robot%20Framework-000000?style=for-the-badge&logo=robotframework&logoColor=white)
![Selenium](https://img.shields.io/badge/Selenium-43B02A?style=for-the-badge&logo=selenium&logoColor=white)
![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)

---

## 📌 Application Under Test

| Field           | Value                                     |
| --------------- | ----------------------------------------- |
| Application     | Automation Exercise (public demo site)    |
| URL             | https://www.automationexercise.com/       |
| Features tested | Registration, Login, Logout, Cart         |

---

## 🧪 Test Scope

| Suite            | Description                                                  |
| ---------------- | ------------------------------------------------------------ |
| `registo.robot`  | New user registration end-to-end flow                        |
| `Login.robot`    | Login with valid and invalid credentials                     |
| `Logout.robot`   | Logout flow and session termination                          |
| `Carrinho.robot` | Add products to cart and validate cart content               |

---

## 🗂️ Project Structure

```
RobotFramework_POM/
├── resource/
│   └── pages/
│       ├── loginPage.robot
│       ├── logoutPage.robot
│       ├── registoLoginPage.robot
│       ├── registoFormPage.robot
│       ├── produtosPage.robot
│       ├── carrinhoPage.robot
│       ├── commonPage.robot
│       ├── credenciais.robot      # test credentials / variables
│       └── usuarios.robot         # test data
├── test/
│   ├── Login.robot
│   ├── Logout.robot
│   ├── registo.robot
│   └── Carrinho.robot
└── results/                       # execution reports (log.html, report.html)
```

---

## ⚙️ Prerequisites

- **Python** 3.10+
- **pip** (Python package manager)
- **Google Chrome** + matching ChromeDriver (managed automatically by SeleniumLibrary or webdriver-manager)

---

## 🚀 Installation

```bash
# Clone the repo
git clone https://github.com/Brunolzx/RobotFramework_POM.git
cd RobotFramework_POM

# (Optional) create virtual environment
python -m venv .venv
source .venv/bin/activate          # Linux/Mac
.venv\Scripts\activate             # Windows

# Install dependencies
pip install robotframework robotframework-seleniumlibrary webdriver-manager
```

> 💡 Tip: pin versions in a `requirements.txt` for reproducibility.

---

## ▶️ Running the Tests

Run the full test suite:

```bash
robot -d results test/
```

Run a single suite:

```bash
robot -d results test/Login.robot
```

Run with a specific tag:

```bash
robot -d results -i smoke test/
```

After execution, open the generated reports:

- `results/log.html` — detailed step-by-step log
- `results/report.html` — high-level execution summary

---

## 🧱 Design Decisions

- **Page Object Model** — selectors and actions are isolated in `resource/pages/`, keeping tests readable and resilient to UI changes.
- **Shared resources** — common keywords live in `commonPage.robot`; credentials/test data are centralised in `credenciais.robot` and `usuarios.robot`.
- **Explicit waits** — UI synchronisation uses SeleniumLibrary explicit waits to avoid flaky tests.
- **Reports** — Robot Framework's native HTML reports provide rich evidence for QA review.

---

## 👨‍💻 Bruno Moreira
 
**Bruno Moreira** — QA Engineer 🚀
· brunofbarbosam@gmail.com
