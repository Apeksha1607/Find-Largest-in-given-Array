# 🖥️ X86-64 Assembly Program

## Find the Largest Number in an Array

---

## 📌 Title

**Write an X86/64 ALP to find the largest number in a given array and display it.**

---

## 📖 Description

This project is an **x86-64 Assembly Language Program (ALP)** for Linux that:

* Stores a predefined array of hexadecimal numbers
* Displays all elements of the array
* Finds the largest number in the array
* Displays the largest number in hexadecimal format

The program uses **Linux 64-bit system calls** via the `syscall` instruction.

---

## 📂 Array Used

```assembly id="3h5k9v"
array db 40h,55h,63h,11h,34h,23h,10h,85h
```

Total elements: **8**

---

## ⚙️ System Requirements

* 64-bit Linux OS
* NASM (Netwide Assembler)
* GNU Linker (`ld`)

---

## 🛠️ Tools & Technologies

* **Assembler:** NASM
* **Linker:** ld
* **Architecture:** x86-64
* **System Calls Used:**

  * `sys_write (1)`
  * `sys_exit (60)`

---

## 📂 Program Structure

### 🔹 `.data` Section

Contains:

* Array elements
* Display messages
* Newline character

### 🔹 `.bss` Section

Reserves memory for:

* `counter` → Loop counter
* `result` → Buffer to store hexadecimal output

### 🔹 `.text` Section

Contains:

* `_start` entry point
* Loop to display array elements
* Logic to find the largest number
* Display subroutine (`disp`)

---

## 🔄 Program Workflow

1. Display program title message
2. Display all array elements one by one
3. Initialize:

   * Counter = 8
   * AL = 0 (temporary maximum)
4. Traverse array:

   * Compare each element with AL
   * Update AL if current element is greater
5. After loop completion:

   * AL contains largest number
6. Convert number to hexadecimal ASCII
7. Display largest number
8. Exit program

---

## ▶️ How to Compile and Run

### Step 1: Assemble

```bash id="k8t2qx"
nasm -f elf64 filename.asm -o filename.o
```

### Step 2: Link

```bash id="v4m1zn"
ld filename.o -o filename
```

### Step 3: Run

```bash id="r9p7we"
./filename
```

---

## 📌 Sample Output

```id="n6u3yh"
ALP to find the largest number in an array
The array contains the elements:
40
55
63
11
34
23
10
85

The largest number in the array is:
85
```

---

## 🧠 Key Concepts Used

* Array traversal using pointer (RSI)
* Loop control using `JNZ`
* Comparison using `CMP` and conditional jump (`JG`)
* Register usage (AL, BL, RSI, RCX)
* Bitwise rotation (`ROL`) for hex conversion
* ASCII conversion logic
* Linux system calls in 64-bit mode

---

## 📎 Notes

* All numbers are 8-bit hexadecimal values.
* Output is displayed in hexadecimal format.
* Program is designed for **educational purposes** to understand:

  * Array processing
  * Conditional logic in assembly
  * Subroutine calling
  * Number-to-ASCII conversion

---

