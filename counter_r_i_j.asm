.data
label_hasil: .asciiz "Jumlah kuadrat 1 sampai 4 = "
.text
.globl main
main:
    addi $t0, $zero, 1        # i dimulai dari 1 (I)
    addi $s0, $zero, 0        # total dimulai dari 0 (I)
ulang:
    mult $t0, $t0             # i*i -> HI:LO (R)
    mflo $t1                  # ambil hasil bawah perkalian
    addu $s0, $s0, $t1        # total += i kuadrat (R)
    addi $t0, $t0, 1          # i = i+1 (I)
    slti $t2, $t0, 5          # 1 jika i berikutnya < 5 (I)
    bne  $t2, $zero, ulang   # branch kembali (I)
    jal  cetak                # panggil subrutin (J)
    j    selesai              # lompat ke akhir (J)
cetak:
    addi $v0, $zero, 4        # syscall cetak teks
    la   $a0, label_hasil
    syscall
    addi $v0, $zero, 1        # syscall cetak angka
    addu $a0, $s0, $zero      # argumen = total
    syscall                   # cetak 30
    jr   $ra                  # kembali ke pemanggil (R)
selesai:
    addi $v0, $zero, 10
    syscall
