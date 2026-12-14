#>>> Ma nguon 1 -- phan loai mot chi so AQI
.data
prompt: .asciiz "Nhap chi so AQI (0-500): "
err:    .asciiz "Chi so khong hop le\n"
msg:    .asciiz "Muc "
dash:   .asciiz " - "
nl:     .asciiz "\n"
n1:     .asciiz "Tot"
n2:     .asciiz "Trung binh"
n3:     .asciiz "Kem"
n4:     .asciiz "Xau"
n5:     .asciiz "Rat xau"
n6:     .asciiz "Nguy hai"
        .align 2
names:  .word n1, n2, n3, n4, n5, n6   # bang dia chi ten muc
.text
.globl main
main:
input:
  li   $v0, 4
  la   $a0, prompt
  syscall
  
  li   $v0, 5             # doc chi so AQI
  syscall
  
  add  $s0, $v0, $zero    # $s0 = chi so AQI

  # >>>Buoc 1.2: neu $s0 < 0 hoac $s0 > 500 thi in err, quay lai input
  bltz $s0, invalid_aqi
  li   $t0, 500
  bgt  $s0, $t0, invalid_aqi
  j    valid_aqi

invalid_aqi:
  li   $v0, 4
  la   $a0, err
  syscall
  
  j    input

valid_aqi:
  add  $a0, $s0, $zero
  jal  aqi_level
  add  $s1, $v0, $zero    # $s1 = muc (1..6)

  li   $v0, 4
  la   $a0, msg
  syscall

  li   $v0, 1
  add  $a0, $s1, $zero
  syscall

  li   $v0, 4
  la   $a0, dash
  syscall

  # Lay dia chi ten muc tu bang names roi in
  addi $t0, $s1, -1       # m - 1
  sll  $t0, $t0, 2        # 4 * (m - 1)
  la   $t1, names
  add  $t1, $t1, $t0      # dia chi names + 4 * (m - 1)
  lw   $a0, 0($t1)        # dia chi chuoi ten muc
  li   $v0, 4
  syscall

  # In xuong dong va thoat chuong trinh
  li   $v0, 4
  la   $a0, nl
  syscall

  li   $v0, 10
  syscall

# aqi_level: $a0 = chi so AQI (0..500), tra ve $v0 = muc (1..6)
aqi_level:
  li   $v0, 1             # muc 1

  li   $t0, 51
  blt  $a0, $t0, aqi_done  # < 51 -> muc 1
  addi $v0, $v0, 1        # -> muc 2

  li   $t0, 101
  blt  $a0, $t0, aqi_done  # < 101 -> muc 2
  addi $v0, $v0, 1        # -> muc 3

  li   $t0, 151
  blt  $a0, $t0, aqi_done  # < 151 -> muc 3
  addi $v0, $v0, 1        # -> muc 4

  li   $t0, 201
  blt  $a0, $t0, aqi_done  # < 201 -> muc 4
  addi $v0, $v0, 1        # -> muc 5

  li   $t0, 301
  blt  $a0, $t0, aqi_done  # < 301 -> muc 5
  addi $v0, $v0, 1        # >= 301 -> muc 6

aqi_done:
  jr   $ra