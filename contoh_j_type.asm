.data
pesan: .asciiz "Eksekusi tiba di tujuan lompatan J\n"
.text
.globl main
main:
    j tujuan                  # lompat langsung ke label tujuan
    addi $s1, $zero, 99       # dilewati; $s1 tetap nol
tujuan:
    addi $v0, $zero, 4        # layanan cetak string
    la   $a0, pesan           # alamat teks
    syscall                   # tampilkan pesan
    addi $v0, $zero, 10       # layanan keluar
    syscall                   # akhiri program
