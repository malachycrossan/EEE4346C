import sys
import pandas as pd
import matplotlib.pyplot as plt


# parse trace file into pandas dataframe
path = sys.argv[1]
CORES = ["core0", "core1", "core2", "core3", ]
df = pd.read_csv(path, sep=r"\s+", header=None, names=["timestamp"] + CORES)
print(df)

# initial visualization
fig, ax = plt.subplots(figsize=(12, 4))
ax.stackplot(df.index, df.core0, df.core1, df.core2, df.core3)
ax.set_xlabel("sample index")
ax.set_ylabel("cache ways owned")
ax.set_title(f"{path}: ways owned per core")
fig.savefig("ways_owned.png")

# check for transferred bits:
# trojan (0 -> 1) and spy (8 -> 7) in the same step
TROJAN = "core1"
SPY = "core2"
bit_sent = (
    (df[TROJAN].shift() == 0) & (df[TROJAN] == 1)
    & (df[SPY].shift() == 8) & (df[SPY] == 7)
)

# running count of total bits
df["total_bits"] = bit_sent.cumsum()

# print total bits transferred
print(df)

# plot total bits transferred over time (sample index)
fig, ax = plt.subplots(figsize=(12, 4))
ax.step(df.index, df["total_bits"], where="post")
ax.set_xlabel("sample index")
ax.set_ylabel("total bits transferred")
ax.set_title(f"{path}: cumulative bits transferred")
fig.savefig("cumulative_bits_transferred.png")


start = 980
excerpt = df.loc[start:start + 10 * 9]
fig, ax = plt.subplots(figsize=(12, 4))
ax.step(excerpt.index, excerpt['core0'], where="post", label="core0")
ax.step(excerpt.index, excerpt['core1'], where="post", label="core1(trojan)")
ax.step(excerpt.index, excerpt['core2'], where="post", label="core2(spy)")
ax.step(excerpt.index, excerpt['core3'], where="post", label="core3")
ax.set_xlabel("sample index")
ax.set_ylabel("cache ways owned")
ax.set_title(f"{path}: ways owned per core")
ax.legend()
fig.savefig("ways_owned_snippet.png")

plt.show()
