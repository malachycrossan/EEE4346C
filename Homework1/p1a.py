import numpy as np
import pandas as pd
ciphertext = "OHYKDHYL ZLJBYPAF YLXBPYLZ JHYLMBS KLZPNU"

#Part A:
# counts the frequency of each letter in the ciphertext
letter_counts = {}
for letter in ciphertext:
    if letter.isalpha():
        letter = letter.upper()
        letter_counts[letter] = letter_counts.get(letter, 0) + 1
# creates a pandas DataFrame from the letter counts
all_letters = list('ABCDEFGHIJKLMNOPQRSTUVWXYZ')
letter_counts_df = pd.DataFrame({'Letter': all_letters})
letter_counts_df['Count'] = letter_counts_df['Letter'].map(letter_counts).fillna(0).astype(int)

# sorts the DataFrame by letter
letter_counts_df = letter_counts_df.sort_values(by='Letter').reset_index(drop=True)

# calculates the frequency of each letter in the ciphertext
total_letters = sum(letter_counts.values())
letter_counts_df['Frequency'] = letter_counts_df['Count'] / total_letters

print(letter_counts_df)
letter_counts_df.to_csv('letter_counts.csv', index=False)

#part B: