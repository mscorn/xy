QUESTION 1

Test_Score = []

for i in range(5):
    s = int(input("Enter score " + str(i + 1) + ": "))
    Test_Score.append(s)

print("\nStudent Results")
for s in Test_Score:
    if s >= 50:
        status = "Pass"
    else:
        status = "Fail"
    print("Score:", s, "-", status)


QUESTION 2

def kira_yuran(counts):
    fee = {"3 km": 15, "5 km": 20, "10 km": 30}
    total = 0
    for k in counts:
        total += counts[k] * fee[k]
    return total

def main():
    counts = {"3 km": 0, "5 km": 0, "10 km": 0}
    peserta = []
    n = int(input("Total number of participants: "))
    for i in range(n):
        nama = input("Name: ")
        kat = input("Category (3 km / 5 km / 10 km): ")
        while kat not in counts:
            kat = input("Invalid! Category (3 km / 5 km / 10 km): ")
        counts[kat] += 1
        peserta.append([nama, kat])

    total = kira_yuran(counts)
    print("\nParticipants:")
    for p in peserta:
        print(p[0], "-", p[1])
    print("\nNumber of participants per category:")
    for k in counts:
        print(k, ":", counts[k])
    print("Total registration fee: RM", total)

main()


QUESTION 3

import streamlit as st

st.title("Division Calculator")

a = st.number_input("Enter first number (dividend)")
b = st.number_input("Enter second number (divisor)")

if st.button("Divide"):
    try:
        result = a / b
    except ZeroDivisionError:
        st.error("Error: Cannot divide by zero!")
    else:
        st.success(f"Result: {a} / {b} = {result:.2f}")


QUESTION 4

import pandas as pd
import numpy as np

data = {
    'Product': ['Laptop', 'Mouse', 'Keyboard', 'Laptop', 'Monitor', 'Mouse'],
    'Quantity': [5, 10, None, 5, 3, None],
    'Unit_Price': [3000, 50, 120, 3000, 800, 50]
}
df_sales = pd.DataFrame(data)

df_sales = df_sales.drop_duplicates()

df_sales['Quantity'] = df_sales['Quantity'].fillna(0)

df_sales['Total_Sales'] = df_sales['Quantity'] * df_sales['Unit_Price']

tapis = df_sales[df_sales['Total_Sales'] > 500]

tapis = tapis.sort_values('Total_Sales', ascending=False)
print(tapis)

print(df_sales.groupby('Product')['Quantity'].sum())
