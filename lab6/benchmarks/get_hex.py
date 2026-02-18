import re

# Path to your QtSPIM log file
log_file = 'log_output'

# Open the log file for reading
with open(log_file, 'r') as f:
    log_data = f.readlines()

# Regular expression to match hexadecimal code in the format [00400000] 3c081000 instruction
hex_pattern = re.compile(r'\[\w+\]\s+([0-9a-fA-F]{8})\s')

# Extract only the hexadecimal instructions
hex_codes = []

print("Starting to process log file...")  # Debugging

for line in log_data:
    print(f"Processing line: {line.strip()}")  # Debugging: print each line being processed
    match = hex_pattern.search(line)
    
    if match:
        hex_code = match.group(1)
        print(f"Found hex code: {hex_code}")  # Debugging: print matched hex code
        hex_codes.append(hex_code)

# If no matches were found
if not hex_codes:
    print("No hex codes were found. Check log file formatting.")

# Save just the hex codes to a new file
with open('hex_instructions.txt', 'w') as f:
    for code in hex_codes:
        f.write(code + '\n')

print("Hexadecimal instructions have been saved to 'hex_instructions.txt'")
