import csv

# Design A is a 16x16 multiplier wrapped by Top.v.
# it gives the same 16-bit word to both operands
# high byte = the 8 switches, low byte = the switches inverted.
# The 32-bit product is then squeezed down to 8 output bits in Top.v which i copied

def golden(x):
    a = (x << 8) | (~x & 0xFF) # the 16-bit operand
    p = a * a # what the multiplier computes
    b = [(p >> i) & 1 for i in range(32)] # turns binary into an array

    out = [
        (b[0] ^ b[1]) ^ (b[2] ^ b[3]),
        (b[4] & b[5]) ^ (b[6] & b[7]),
        (b[8] | b[9]) ^ (b[10] | b[11]),
        (b[12] ^ b[13]) ^ (b[14] ^ b[15]),
        (b[16] & b[17]) ^ (b[18] & b[19]),
        (b[20] | b[21]) ^ (b[22] | b[23]),
        (b[24] ^ b[25]) ^ (b[26] ^ b[27]),
        (b[28] & b[29]) ^ (b[30] & b[31]),
    ]
    return sum(bit << i for i, bit in enumerate(out))

with open("golden_A.csv", "w", newline="") as f:
    w = csv.writer(f)
    w.writerow(["In", "Gold", "A1", "A2", "A3", "A4", "A5", "A6",])
    for x in range(256):
        w.writerow([f"{x:02X}", f"{golden(x):02X}"])
