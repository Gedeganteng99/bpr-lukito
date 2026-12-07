.text
.globl main
main:
    addi $t0, $zero, 12       # A = 12 (1100 biner)
    addi $t1, $zero, 10       # B = 10 (1010 biner)
    and  $t2, $t0, $t1        # AND = 8
    or   $t3, $t0, $t1         # OR = 14
    xor  $t4, $t0, $t1        # XOR = 6
    addu $t5, $t2, $t3        # 8 + 14 = 22
    sll  $t6, $t4, 1          # geser kiri: 6 x 2 = 12
    addi $v0, $zero, 10       # layanan keluar MARS
    syscall                   # akhiri program
