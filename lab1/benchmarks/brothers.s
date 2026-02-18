#solution of an easy Codeforces problem in MIPS Assembly 

.data
prompt_a: .asciiz "Enter the number of the first brother (1-3): "
prompt_b: .asciiz "Enter the number of the second brother (1-3): "
output_msg: .asciiz "The brother who was late is: "

.text
.globl main

main:
    # Prompt for the first brother's number
    li $v0, 4                  # Print string
    la $a0, prompt_a          # Load address of prompt_a
    syscall

    # Read the first brother's number
    li $v0, 5                  # Read integer
    syscall
    move $t0, $v0              # $t0 = first brother's number (a)

    # Prompt for the second brother's number
    li $v0, 4                  # Print string
    la $a0, prompt_b          # Load address of prompt_b
    syscall

    # Read the second brother's number
    li $v0, 5                  # Read integer
    syscall
    move $t1, $v0              # $t1 = second brother's number (b)

    # Initialize the late brother variable
    li $t2, 1                  # Assume late brother is 1
    li $t3, 2                  # Set up for late brother is 2
    li $t4, 3                  # Set up for late brother is 3

    # Check which brother is late
    beq $t0, $t2, check_b      # If first brother is 1, check for 2
    beq $t1, $t2, check_b      # If second brother is 1, check for 2
    # If we reach here, brother 1 is late
    j print_result

check_b:
    beq $t0, $t3, late_brother3 # If first brother is 2, check for 3
    beq $t1, $t3, late_brother3 # If second brother is 2, check for 3
    # If we reach here, brother 2 is late
    j print_result

late_brother3:
    # If we reach here, brother 3 is late
    li $t2, 3                   # Set late brother to 3
    j print_result

print_result:
    # Print the result message
    li $v0, 4                  # Print string
    la $a0, output_msg        # Load address of output message
    syscall

    # Print the late brother's number
    li $v0, 1                  # Print integer
    move $a0, $t2              # Load the late brother's number
    syscall

    # Exit program
    li $v0, 10                 # Exit syscall
    syscall

