from cryptography.hazmat.primitives.ciphers import Cipher, algorithms, modes

MASTER_KEY = 0xfb7915bdf1e5c8b84bb718dd34d733a5

def key_in(sw: int) -> bytes:
    # alphatop.v: MSB XOR switches, LSB AND switches
    k = MASTER_KEY
    msb = ((k >> 120) & 0xFF) ^ sw
    lsb = (k & 0xFF) & sw
    k = (msb << 120) | (k & ((1 << 120) - 1) & ~0xFF) | lsb
    return k.to_bytes(16, "big")

def aes_ecb(key: bytes, text: str) -> str:
    pt = text.encode()
    pt += b"\x04" * (-len(pt) % 16)          # pt_exp.v pads with 0x04
    enc = Cipher(algorithms.AES(key), modes.ECB()).encryptor()
    return (enc.update(pt) + enc.finalize()).hex(" ")

# Part 1: baseline check from the lab handout (switches = 0x00)
print("Part 1  key_in(0x00) =", key_in(0x00).hex())
print("        'hardwaresecurity' ->", aes_ecb(key_in(0x00), "hardwaresecurity"))
print("        expected           -> dd e8 51 82 8e d0 d5 d5 c1 c0 f7 5c 81 37 81 5b")

# Part 2/3: switches were set to 0x03 during the Trojan tests
sw = 0x03
print(f"\nSW = 0x{sw:02x}: key_in =", key_in(sw).hex(" "))
print("        'test' (not a trigger) ->", aes_ecb(key_in(sw), "test"))
print("        observed on UART       -> 46 f3 41 34 e4 85 55 64 08 2e a7 6b 84 83 2f 0d")
obs = "f8 79 15 bd f1 e5 c8 b8 4b b7 18 dd 34 d7 33 01"
print("        trigger phrase, observed ->", obs)
print("        observed == key_in?     ->", obs == key_in(sw).hex(" "))
