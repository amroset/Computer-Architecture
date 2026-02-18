#Babylonian Method for Square Root

.data
    number:      .word 3248954               # Number to find the square root of (change as needed)
    guess:       .float 0.0              # Initial guess for the square root
    result:      .word 0                  # Result for the square root
    precision:   .float 0.00001           # Desired precision

.text
.globl main

main:
    # Load the number for which we want to calculate the square root
    lw $t0, number              # Load number into $t0
    li $t1, 1                    # Set $t1 to 1 (constant for dividing by 2)
    
    # Initial guess (number / 2)
    srl $t2, $t0, 1             # $t2 = number / 2 (initial guess)
    
    # Convert to float
    mtc1 $t2, $f0               # Move to float register
    cvt.s.w $f0, $f0             # Convert to single-precision float
    mov.s $f1, $f0               # Store initial guess in $f1

    # Iteration
iter:
    # Calculate (number / guess)
    lw $t0, number              # Reload number into $t0
    mov.s $f2, $f1              # Move current guess to $f2
    div.s $f2, $f2, $f1         # $f2 = number / guess
    add.s $f2, $f2, $f1         # $f2 = guess + (number / guess)
    li.s $f3, 2.0               # Load 2.0 into $f3
    div.s $f2, $f2, $f3         # $f2 = (guess + (number / guess)) / 2

    # Calculate the difference
    sub.s $f4, $f2, $f1         # $f4 = new guess - current guess
    abs.s $f4, $f4              # Absolute value of difference

    # Check if the difference is less than precision
    lwc1 $f5, precision          # Load precision into $f5
    c.lt.s $f4, $f5             # Compare absolute difference with precision
    bc1t iter                   # If less, repeat the iteration

    # Store the result in integer form
    cvt.w.s $f0, $f2            # Convert result back to integer format
    mfc1 $t2, $f0               # Move from coprocessor to integer register
    sw $t2, result               # Store the result

    # Exit
    li $v0, 10                   # Exit syscall
    syscall

