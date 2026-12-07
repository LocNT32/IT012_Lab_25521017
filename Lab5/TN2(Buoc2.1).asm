# Ma nguon 3 -- thu tuc triple
.data
msg: .asciiz "Tong ca nam: "
nl:  .asciiz "\n"
.text
.globl main
main:
  li   $s0, 1995        # tong dien nang ca nam
  li   $a0, 95          # dien nang thang 1
  jal  triple
  add  $a0, $v0, $zero  # in 3 lan dien nang thang 1
  li   $v0, 1
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  la   $a0, msg
  syscall
  li   $v0, 1
  add  $a0, $s0, $zero  # in tong ca nam
  syscall
  li   $v0, 10
  syscall

triple:
  addi $sp, $sp, -4     
  sw   $s0, 0($sp)     
  
  lw   $s0, 0($sp)     
  addi $sp, $sp, 4
  jr   $ra
