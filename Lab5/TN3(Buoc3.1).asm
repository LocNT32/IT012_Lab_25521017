# Ma nguon 4 -- thu tuc long nhau (co loi)
.data
m1: .asciiz "Dien nang: "
nl: .asciiz "\n"
.text
.globl main
main:
  li   $a0, 1000
  li   $a1, 1095
  jal  report
  li   $v0, 10
  syscall
# report: in dien nang cua mot thang
report:
   addi $sp, $sp, -8     # mo dau: cap phat khung 2 tu
  sw   $ra, 4($sp)      # cat dia chi tro ve
  sw   $s3, 0($sp)      # cat thanh ghi $s se dung
  # ... than thu tuc, duoc phep dung jal
  lw   $s3, 0($sp)      # ket thuc: khoi phuc
  lw   $ra, 4($sp)
  addi $sp, $sp, 8      # giai phong khung
  jr   $ra
