# Ma nguon 5 -- bao cao ca nam (du lieu va main)
.data
reading: .word 930, 1095, 1205, 1345, 1510, 1715, 1955
         .word 2210, 2440, 2625, 2775, 2895, 2995
m1:  .asciiz "Thang "
m2:  .asciiz ": "
m3:  .asciiz " kWh - bac "
mt:  .asciiz "Tong: "
nl:  .asciiz "\n"
.text
.globl main
main:
  li   $s0, 111         # hai gia tri dung de kiem tra
  li   $s2, 222
  la   $a0, reading
  li   $a1, 12
  jal  year_report
  add  $t0, $v0, $zero  # tong dien nang
  li   $v0, 4
  la   $a0, mt
  syscall
  li   $v0, 1
  add  $a0, $t0, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  li   $v0, 10
  syscall

# Ma nguon 6 -- cac thu tuc (dat sau Ma nguon 5)
# year_report: $a0 = dia chi reading, $a1 = so thang
#   in tung thang, tra ve $v0 = tong dien nang
year_report:
  # >>> mo dau: cap phat khung, cat $ra va cac $s su dung
  addi $sp, $sp, -20
  sw   $ra, 16($sp)
  sw   $s0, 12($sp)
  sw   $s1, 8($sp)
  sw   $s2, 4($sp)
  sw   $s3, 0($sp)
  # (neu dung them $s4 thi cap phat -24 va cat them $s4)
  addi $sp, $sp, -4
  sw   $s4, 0($sp)

  # >>> chep tham so vao $s, khoi tao i va tong
  move $s0, $a0         # $s0 = dia chi reading
  move $s1, $a1         # $s1 = so thang (n = 12)
  li   $s2, 0           # i = 0
  li   $s3, 0           # tong dien nang = 0

Loop:
  # >>> thoat neu i == n
  beq  $s2, $s1, Done

  # >>> goi usage voi reading[i], reading[i+1]
  sll  $t0, $s2, 2      # $t0 = i * 4
  add  $t1, $s0, $t0    # $t1 = &reading[i]
  lw   $a0, 0($t1)      # $a0 = reading[i]
  lw   $a1, 4($t1)      # $a1 = reading[i+1]
  jal  usage            # $v0 = dien nang thang i

  # >>> giu dien nang cua thang, cong vao tong
  move $s4, $v0         # $s4 = dien nang thang i
  add  $s3, $s3, $s4    # tong += dien nang thang i

  # >>> goi tier, roi goi print_line
  move $a0, $s4         # tham so dien nang cho tier
  jal  tier             # $v0 = bac gia (1..4)
  move $t2, $v0         # $t2 = bac gia

  addi $a0, $s2, 1      # thang thu i + 1 (1..12)
  move $a1, $s4         # dien nang thang
  move $a2, $t2         # bac gia
  jal  print_line

  # >>> i = i + 1, quay lai Loop
  addi $s2, $s2, 1
  j    Loop

Done:
  # >>> dat tong vao $v0
  move $v0, $s3

  # >>> ket thuc: khoi phuc thanh ghi, giai phong khung
  lw   $s4, 0($sp)
  addi $sp, $sp, 4
  lw   $s3, 0($sp)
  lw   $s2, 4($sp)
  lw   $s1, 8($sp)
  lw   $s0, 12($sp)
  lw   $ra, 16($sp)
  addi $sp, $sp, 20
  jr   $ra

usage:
  sub  $v0, $a1, $a0
  jr   $ra

tier:
  # >>> chep thu tuc tier da viet o Buoc 1.2
  slti $t1, $a0, 101
  bne  $t1, $zero, tier_b1
  slti $t1, $a0, 151
  bne  $t1, $zero, tier_b2
  slti $t1, $a0, 201
  bne  $t1, $zero, tier_b3
  li   $v0, 4
  j    tier_end
tier_b1:
  li   $v0, 1
  j    tier_end
tier_b2:
  li   $v0, 2
  j    tier_end
tier_b3:
  li   $v0, 3
tier_end:
  jr   $ra

# print_line (cho san): $a0 = thang, $a1 = dien nang, $a2 = bac
print_line:
  add  $t0, $a0, $zero
  li   $v0, 4
  la   $a0, m1
  syscall
  li   $v0, 1
  add  $a0, $t0, $zero
  syscall
  li   $v0, 4
  la   $a0, m2
  syscall
  li   $v0, 1
  add  $a0, $a1, $zero
  syscall
  li   $v0, 4
  la   $a0, m3
  syscall
  li   $v0, 1
  add  $a0, $a2, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  jr   $ra