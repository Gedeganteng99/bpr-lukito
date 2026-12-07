.text
.globl main
main:
    addi $t0, $zero, 1        # suku ganjil pertama
    addi $t1, $zero, 4        # banyak suku
    addi $s0, $zero, 0        # total awal
ulang:
    add  $s0, $s0, $t0        # total += suku (R)
    addi $t0, $t0, 2          # suku ganjil berikutnya
    addi $t1, $t1, -1         # sisa suku -= 1
    bne  $t1, $zero, ulang   # ulangi selama belum nol
    addi $v0, $zero, 10       # layanan keluar
    syscall                   # akhiri program
