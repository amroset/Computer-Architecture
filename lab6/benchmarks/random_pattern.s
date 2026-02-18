.data
array:   .space 1024             # Allocate 1024 bytes for memory access testing
value1:  .word 5                 # Initial value
value2:  .word 10                # Another initial value
result:  .word 0                 # To store the result

.text
main:
    # Load base address of array
    la $t0, array
    lw $t1, value1               # Load value1 into $t1
    lw $t2, value2               # Load value2 into $t2

    # Begin unpredictable operations
    add $t3, $t1, $t2            # Simple addition
    xor $t3, $t3, $t1            # XOR with $t1 (randomness)
    sll $t4, $t2, 4              # Shift left $t2 by 4 bits
    or $t4, $t4, $t1             # OR with $t1
    sw $t4, 8($t0)               # Store result at array[2]

    sub $t5, $t2, $t3            # Subtract $t3 from $t2
    add $t6, $t5, $t1            # Add $t1 to $t5
    sra $t6, $t6, 2              # Shift right arithmetic by 2
    mul $t7, $t6, $t4            # Multiply $t6 by $t4
    and $t7, $t7, $t2            # AND with $t2 for more randomness

    # Store and load unpredictably
    sw $t7, 12($t0)              # Store $t7 at array[3]
    lw $t8, 4($t0)               # Load from array[1]
    addi $t8, $t8, -100          # Add immediate -100 to $t8
    sw $t8, 16($t0)              # Store result at array[4]

    # Unpredictable branch instructions
    bgez $t8, skip1              # Branch if $t8 >= 0
    nor $t9, $t5, $t1            # NOR operation (random)
    b skip2                      # Unconditional jump

skip1:
    subu $t9, $t9, $t7           # Subtract $t7 from $t9

skip2:
    beq $t1, $t2, done           # Branch if $t1 == $t2
    ori $t1, $t1, 0xFFF          # OR immediate with 0xFFF
    lw $t3, 0($t0)               # Load from array[0]
    sub $t2, $t2, $t3            # Subtract $t3 from $t2

    # More unpredictable logic
    andi $t4, $t4, 0x1234        # AND immediate with 0x1234
    slt $t5, $t4, $t3            # Set less than: $t5 = ($t4 < $t3)
    sll $t6, $t5, 3              # Shift left $t5 by 3 bits
    xor $t7, $t6, $t1            # XOR with $t1

    # Random memory writes
    sw $t7, 20($t0)              # Store $t7 at array[5]
    lw $t8, 8($t0)               # Load from array[2]
    sub $t8, $t8, $t6            # Subtract $t6 from $t8
    sw $t8, 24($t0)              # Store result at array[6]

    # Another branch
    bne $t1, $t3, branch_label   # Branch if $t1 != $t3
    ori $t4, $t4, 0xAAAA         # OR immediate with 0xAAAA

branch_label:
    addiu $t5, $t5, 256          # Add immediate unsigned (random)
    xor $t6, $t5, $t4            # XOR for randomness
    sb $t6, 0($t0)               # Store byte from $t6 to array[0]

    # Unpredictable shifts and logic
    sll $t7, $t6, 7              # Shift left by 7 bits
    sra $t8, $t7, 5              # Shift right by 5 bits
    or $t9, $t8, $t2             # OR with $t2
    sw $t9, 28($t0)              # Store result at array[7]

done:
    # Terminate program
    li $v0, 10
    syscall
