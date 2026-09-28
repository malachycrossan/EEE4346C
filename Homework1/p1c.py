import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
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

#part B:
#use the following english unigram probabilities:
p = np.array([.080, .015, .030, .040, .130, .020, .015, .060, .065, .005, .005, .035, .030, .070, .080, .020, .002, .065, .060, .090, .030, .010, .015, .005, .020, .002])
#for every possible shift calculate: phi(i) = sum_{c=0}^{25} f(c) * p((c-i) mod 26)
#Using the standard Caesar model C = P + i (mod 26), a ciphertext letter c is generated
#from plaintext letter c - i; for the score we therefore compare against p[(c - i) mod 26].
shifts = pd.DataFrame({'Shift': range(26)})
shifts['Phi'] = shifts['Shift'].apply(lambda i: sum(letter_counts_df['Frequency'] * np.roll(p, i)))

# sort the shifts by phi value and print the results
shifts = shifts.sort_values(by='Phi', ascending=False).head(3)


def decrypt_with_shift(ciphertext_value, shift):
    """Decrypt a ciphertext value with a Caesar shift."""
    decrypted_text = ""
    for letter in ciphertext_value:
        if letter.isalpha():
            decrypted_letter = chr((ord(letter.upper()) - 65 - shift) % 26 + 65)
            decrypted_text += decrypted_letter
        else:
            decrypted_text += letter
    return decrypted_text


# decrypt the ciphertext using the top 3 shifts
ciphertext_value = globals().get("ciphertext", "")
for shift in shifts['Shift']:
    print(f"Shift {shift}: {decrypt_with_shift(ciphertext_value, shift)}")