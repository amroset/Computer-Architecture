.data
    msg1: .asciiz "Random MIPS Program Start...\n"
    msg2: .asciiz "Random MIPS Program End...\n"

.text
.globl main

main:
    li $t0, 0                # Initialize loop counter
    li $t1, 100               # Loop limit, repeat this block of random instructions

print_start_msg:
    li $v0, 4                # Print string syscall
    la $a0, msg1             # Load address of msg1
    syscall

random_block:
    li $t2, 12345            # Random initialization
    li $t3, 54321            # Random initialization
    li $t4, 99999            # Random initialization
    li $t5, 424242           # Random initialization
    li $t6, 818181           # Random initialization
    li $t7, 101010           # Random initialization
    li $t8, 202020           # Random initialization
    li $t9, 303030           # Random initialization

    # Random arithmetic and logical instructions
    addu $t2, $t3, $t4
    subu $t3, $t4, $t5
    sll  $t5, $t6, 3
    srl  $t6, $t7, 2
    and  $t7, $t8, $t9
    or   $t8, $t9, $t2
    xor  $t9, $t2, $t3
    nor  $t2, $t3, $t4
    mult $t5, $t6
    mflo $t5
    mfhi $t6

    # Random memory accesses
    sw $t3, 0($t0)
    lw $t4, 4($t0)
    sb $t5, 8($t0)
    lb $t6, 12($t0)

    # Random jumps and branches
    beq $t2, $t3, skip_block
    bne $t4, $t5, continue_block
    j skip_block

continue_block:
    lui $t7, 0x1234
    ori $t8, $t9, 0x5678

    # More random operations
    addu $t2, $t3, $t4
    subu $t3, $t4, $t5
    sll  $t5, $t6, 3
    srl  $t6, $t7, 2
    and  $t7, $t8, $t9
    or   $t8, $t9, $t2
    xor  $t9, $t2, $t3
    nor  $t2, $t3, $t4

    j end_block

skip_block:
    mul $t3, $t4, $t5
    addiu $t5, $t6, 0x1000
    subu $t2, $t3, $t4
    andi $t9, $t6, 0xFFFF
    ori $t7, $t8, 0xFF00
    sll  $t8, $t9, 1

end_block:
    addiu $t0, $t0, 16      # Update memory pointer
    addiu $t1, $t1, -1      # Decrement loop count
    bne $t1, $zero, random_block  # Loop until count reaches 0

print_end_msg:
    li $v0, 4                # Print string syscall
    la $a0, msg2             # Load address of msg2
    syscall

    # Exit
    li $v0, 10               # Exit syscall
    syscall

