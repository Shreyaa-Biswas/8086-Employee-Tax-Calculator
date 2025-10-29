# 💼 8086 Employee Tax Calculator

This project is an **Employee Tax Calculation System** implemented with **8086 Assembly Language**.  
It collects multiple users’ information like **age**, **salary**, and **job designation** and then calculates and displays the corresponding **tax** based on specific conditions.  

---

## 🚀 Features

### 👤 1. User Input
- Takes the **number of users** to process.
- For each user, collects:
  - **Age**
  - **Salary**
  - **Job Designation**

### 💰 2. Tax Calculation Rules
- **No tax** for job designation **“PRESIDENT”**  
- **No tax** if age < 18 or salary < 10,000  
- **5% tax** if salary is between **10,000 and 20,000**  
- **10% tax** if salary is greater than **20,000**

### 🔢 3. String-to-Number Conversion
- Converts ASCII string inputs (age and salary) into integer values manually using loops.
- Demonstrates low-level arithmetic logic and data handling.

### 💵 4. Tax Computation
- Performs multiplication and division using **AX**, **BX**, **CX**, and **DX** registers.
- Stores computed tax values for each user and prints them sequentially.

### 🖥️ 5. Output
- Displays the header **“Calculated taxes:”**
- Prints calculated tax for each user line by line.

---

## 🧠 Technical Overview

| Feature | Implementation Detail |
|----------|-----------------------|
| **Language** | Assembly (8086) |
| **Assembler** | TASM / MASM |
| **Execution Environment** | DOSBox / Emu8086 |
| **I/O Handling** | `INT 21H` Interrupts |
| **Memory Model** | `.MODEL SMALL` |
| **Data Storage** | Variables, buffers, and arrays defined in `.DATA` segment |

---

## ⚙️ How It Works

1. The program first prompts for the **number of users**.
2. For each user:
   - Takes input for **Age**, **Salary**, and **Job Designation**.
   - Converts the entered strings to numeric values.
   - Compares inputs against conditions:
     ```assembly
     CMP age, 18
     JL no_tax
     CMP salary, 10000
     JL no_tax
     CMP salary, 20000
     JG high_tax
     ```
   - Calculates tax percentage using:
     ```assembly
     mov ax, salary
     mov bx, 5      ; or 10 for high tax
     mul bx
     mov cx, 100
     div cx
     mov tax_cal, ax
     ```
3. Stores and prints all calculated taxes at the end.

---

## 🧩 Tools & Requirements

- **TASM / MASM Assembler**
- **DOSBox** or **Emu8086**
- Basic knowledge of **x86 Assembly**, registers, and interrupts

---

## 🧭 How to Run

1. Clone this repository:
   ```bash
   git clone https://github.com/yourusername/8086-Employee-Tax-Calculator.git
   cd 8086-Employee-Tax-Calculator

2. Open the file 8086 Employee Tax Calculator.asm in Emu8086 or TASM.

3. Assemble and run:

tasm "8086 Employee Tax Calculator.asm"
tlink "8086 Employee Tax Calculator.obj"
"8086 Employee Tax Calculator.exe"


4. Follow the on-screen instructions:

Enter the number of users

Enter each user’s age, salary, and designation

View calculated tax results
