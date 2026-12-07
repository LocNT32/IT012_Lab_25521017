# Ma nguon 2 -- thu tuc tier
.data
prompt: .asciiz "Nhap dien nang (kWh): "
msg:    .asciiz "Bac: "
.text
.globl main
main:
  li   $v0, 4
  la   $a0, prompt
  syscall

  li   $v0, 5           # doc kWh, ket qua o $v0
  syscall

  # >>> dat tham so va goi tier
  move $a0, $v0         # truyen dien nang (kWh) vao $a0
  jal  tier
  move $t0, $v0         # luu tam bac gia tra ve de khong bi ghi de

  # >>> in "Bac: " roi in ket qua cua tier
  li   $v0, 4
  la   $a0, msg
  syscall

  move $a0, $t0
  li   $v0, 1
  syscall

  li   $v0, 10
  syscall

# tier: $a0 = dien nang (kWh), tra ve $v0 = bac gia (1..4)
tier:
  # >>> xac dinh bac theo Bang 2
  slti $t1, $a0, 101    # $t1 = 1 neu $a0 <= 100
  bne  $t1, $zero, tier1

  slti $t1, $a0, 151    # $t1 = 1 neu 101 <= $a0 <= 150
  bne  $t1, $zero, tier2

  slti $t1, $a0, 201    # $t1 = 1 neu 151 <= $a0 <= 200
  bne  $t1, $zero, tier3

  li   $v0, 4           # con lai: $a0 >= 201 -> bac 4
  j    tier_done

tier1:
  li   $v0, 1
  j    tier_done

tier2:
  li   $v0, 2
  j    tier_done

tier3:
  li   $v0, 3

tier_done:
  jr   $ra