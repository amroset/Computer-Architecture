    .data
# Define scattered memory locations (far apart from each other)
array1: .space 128
array2: .space 128
array3: .space 128
array4: .space 128
array5: .space 128
array6: .space 128
array7: .space 128
array8: .space 128

# Some constants (for repeated use)
const1: .word 7
const2: .word 9
const3: .word 13
const4: .word 15

    .text
main:
    # Initialization
    lui $t0, 0x1001          # Base address for scattered arrays
    lui $t1, 0x1002
    lui $t2, 0x1003
    lui $t3, 0x1004
    lui $t4, 0x1005
    lui $t5, 0x1006
    lui $t6, 0x1007
    lui $t7, 0x1008

    # Load constants to registers (these will be reused frequently, emphasizing temporal locality)
    lw $t8, const1           # Load value 7 into $t8
    lw $t9, const2           # Load value 9 into $t9
    lw $s0, const3           # Load value 13 into $s0
    lw $s1, const4           # Load value 15 into $s1

    # Loop counters
    li $s2, 512              # Set up a counter for loops (reused frequently)

# Outer loop, will repeat many times to emphasize temporal locality in calculations
outer_loop:
    # Multiple calculations that reuse the same registers and data (temporal locality)
    mul $s3, $t8, $s0        # $s3 = 7 * 13
    add $s4, $t9, $s1        # $s4 = 9 + 15
    sub $s5, $s3, $s4        # $s5 = (7 * 13) - (9 + 15)
    div $s6, $s4, $t8        # $s6 = (9 + 15) / 7
    mul $s7, $s6, $s3        # $s7 = $s6 * $s3

    # Store results in scattered memory locations (breaking spatial locality)
    sw $s7, 0($t0)           # Store in array1
    sw $s5, 16($t1)          # Store in array2 (far away from array1)
    sw $s6, 64($t2)          # Store in array3
    lw $t9, 32($t3)          # Load from array4
    lw $s4, 48($t4)          # Load from array5
    lw $s3, 96($t5)          # Load from array6

    # Perform more calculations, reusing variables (temporal locality)
    add $s5, $s5, $s4        # $s5 = $s5 + $s4
    sub $s6, $s6, $t9        # $s6 = $s6 - $t9
    mul $s7, $s5, $s3        # $s7 = $s5 * $s3

    # Access more scattered memory locations (breaking spatial locality)
    sw $s6, 8($t6)           # Store in array7
    sw $s7, 112($t7)         # Store in array8
    lw $t8, 56($t0)          # Load from array1 (further breaking spatial locality)
    lw $t9, 72($t1)          # Load from array2

    # Final set of reused calculations
    add $s5, $s5, $t8        # $s5 = $s5 + $t8
    sub $s6, $s6, $t9        # $s6 = $s6 - $t9
    mul $s7, $s5, $s6        # $s7 = $s5 * $s6

    # Decrement loop counter and continue
    addiu $s2, $s2, -1
    bne $s2, $0, outer_loop  # Repeat until counter reaches 0

    # Exit program
    li $v0, 10
    syscall

