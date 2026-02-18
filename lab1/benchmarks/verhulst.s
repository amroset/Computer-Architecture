#Computing number of rabbits using Verhulst model

.data
initial_population: .word 100      # Initial population: 100 rabbits
growth_rate:        .word 50       # Growth rate r = 0.5 (we multiply by 100)
carrying_capacity:  .word 1000     # carrying capacity
iterations:         .word 15       # time intervals

.text
.globl main

main:
    # Loading data
    lw $t0, initial_population    # $t0 
    lw $t1, growth_rate           # $t1 
    lw $t2, carrying_capacity     # $t2 
    lw $t3, iterations            # $t3

    # Main loop
loop:
    beq $t3, $zero, end           # condition to end the cycle

    # Compute P(t) / K (current population divided by carrying capacity)
    div $t4, $t0, $t2             # $t4 = P(t) / K
    mflo $t4                      # result

    # Compute (1 - P(t) / K)
    li $t5, 1                     # $t5 = 1
    subu $t5, $t5, $t4            # $t5 = 1 - P(t) / K

    # Compute r * P(t)
    mul $t6, $t1, $t0             # $t6 = r * P(t)
    divu $t6, $t6, 100            # get real value of r

    # Compute r * P(t) * (1 - P(t) / K)
    mul $t6, $t6, $t5             # $t6 = r * P(t) * (1 - P(t) / K)

    # Add to current population
    addu $t0, $t0, $t6            # P(t+1) = P(t) + r * P(t) * (1 - P(t) / K)

    # Decrease iteration numbers
    addiu $t3, $t3, -1            # $t3 -= 1
    j loop                        # Repeats the cycle

end:
    # Exit: print final population
    li $v0, 1                     # print an integer
    move $a0, $t0                 # final population
    syscall                       #

    li $v0, 10                    # exit
    syscall

