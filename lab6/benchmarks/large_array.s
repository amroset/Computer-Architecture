.data
array_base: .space 65536 # Reserve 65536 bytes (64 KB) for the array

    .text
main:
    # Initialize the array elements to their index value
    lui $t0, 0x1000           # $t0 = base address of the array (0x10000000)
    addiu $t1, $0, 0          # $t1 = loop counter (index)
    lui $t2, 1                # $t2 = upper bound (65536)

init_loop:
    addu $t3, $t0, $t1        # $t3 = address of array[i]
    sb $t1, 0($t3)            # store index (byte) in array[i]
    addiu $t1, $t1, 1         # increment index
    bne $t1, $t2, init_loop   # continue until all elements are initialized

    # Sum the array
    addiu $t1, $0, 0          # reset index
    addiu $t4, $0, 0          # $t4 = sum

sum_loop:
    addu $t3, $t0, $t1        # $t3 = address of array[i]
    lbu $t5, 0($t3)           # load array[i] (byte)
    addu $t4, $t4, $t5        # sum += array[i]
    addiu $t1, $t1, 1         # increment index
    bne $t1, $t2, sum_loop    # continue summing until end of array

    # Exit
    addiu $v0, $0, 10
    syscall

