#Access array elements not sequentially but with a stride

.data
    array: .space 4096  # Allocate 4096 bytes (1KB) for the array

.text
main:
    # Load base address of the array
    la $s0, array       # $s0 = base address of the array

    # Initialize loop counter
    li $t0, 0           # $t0 = 0 (loop index)

    # Set the number of elements to loop over (1024 elements) and the stride
    li $t1, 1024        # $t1 = array size (1024 elements)
    li $t2, 4           # $t2 = stride (access every 4th element)

loop:
    # Store loop index into array element with stride
    sll $t3, $t0, 2     # $t3 = $t0 * 4 (convert index to byte offset)
    addu $t4, $s0, $t3  # $t4 = base address + offset
    sw $t0, 0($t4)      # Store $t0 (index) into array[$t0]

    # Increment index by the stride
    add $t0, $t0, $t2   # $t0 = $t0 + stride

    # Continue looping if $t0 < $t1
    blt $t0, $t1, loop  # Branch if $t0 < $t1

    # Exit the program
    li $v0, 10          # Exit syscall
    syscall

