# Ma nguon 3 -- bao cao cuoi ngay (du lieu va main)
.data
aqi:    .word  62,  58,  55,  52,  50,  57,  78, 112, 135, 128, 104,  92
        .word  85,  80,  83,  270, 118, 152, 168, 155, 131, 108,  88,  70
cnt:    .word  0, 0, 0, 0, 0, 0      # so gio cua muc 1..6
n1:     .asciiz "Tot"
n2:     .asciiz "Trung binh"
n3:     .asciiz "Kem"
n4:     .asciiz "Xau"
n5:     .asciiz "Rat xau"
n6:     .asciiz "Nguy hai"
colon:  .asciiz ": "
hrs:    .asciiz " gio\n"
mbad:   .asciiz "Tu muc Kem tro len: "
m1:     .asciiz "Cao nhat: "
m2:     .asciiz " luc "
        .align 2
names:  .word  n1, n2, n3, n4, n5, n6
.text
.globl main
main:
  li   $s0, 111           # hai gia tri dung de kiem tra
  li   $s1, 222
  la   $a0, aqi
  li   $a1, 24
  la   $a2, cnt
  jal  day_report
  add  $s2, $v0, $zero    # so gio tu muc Kem tro len
  la   $a0, cnt
  jal  print_counts
  li   $v0, 4
  la   $a0, mbad
  syscall
  
  li   $v0, 1
  add  $a0, $s2, $zero
  syscall
  
  li   $v0, 4
  la   $a0, hrs
  syscall
  
  la   $a0, aqi
  li   $a1, 24
  jal  max_hour
  add  $s3, $v0, $zero    # AQI cao nhat
  add  $s4, $v1, $zero    # gio cao nhat
  li   $v0, 4
  la   $a0, m1
  syscall
  
  li   $v0, 1
  add  $a0, $s3, $zero
  syscall
  
  li   $v0, 4
  la   $a0, m2
  syscall
  
  li   $v0, 1
  add  $a0, $s4, $zero
  syscall
  
  li   $v0, 4
  la   $a0, hrs
  syscall
  
  li   $v0, 10
  syscall

# Ma nguon 4 -- cac thu tuc (dat sau Ma nguon 3)
# day_report: $a0 = dia chi mang aqi, $a1 = so gio,
#   $a2 = dia chi mang cnt; voi moi gio co muc k thi
#   cnt[k-1] tang 1; tra ve $v0 = so gio co muc >= 3
day_report:
  # >>> mo dau: cap phat khung, cat $ra va cac $s se dung
  addi $sp, $sp, -24
  sw   $ra, 20($sp)
  sw   $s0, 16($sp)
  sw   $s1, 12($sp)
  sw   $s2, 8($sp)
  sw   $s3, 4($sp)
  sw   $s4, 0($sp)

  # >>> chep tham so sang $s; i = 0; dem = 0
  add  $s0, $a0, $zero    # $s0 = dia chi mang aqi
  add  $s1, $a1, $zero    # $s1 = so gio n
  add  $s2, $a2, $zero    # $s2 = dia chi mang cnt
  li   $s3, 0             # $s3 = i = 0
  li   $s4, 0             # $s4 = dem (so gio muc >= 3) = 0

dr_loop:
  # >>> thoat neu i == so gio
  beq  $s3, $s1, dr_done

  # >>> $a0 = aqi[i]; goi aqi_level
  sll  $t0, $s3, 2        # 4 * i
  add  $t0, $s0, $t0      # dia chi aqi[i]
  lw   $a0, 0($t0)        # $a0 = aqi[i]
  jal  aqi_level          # tra ve $v0 = muc k (1..6)

  # >>> cnt[muc - 1] = cnt[muc - 1] + 1  (lw, addi, sw)
  addi $t1, $v0, -1       # k - 1
  sll  $t1, $t1, 2        # 4 * (k - 1)
  add  $t1, $s2, $t1      # dia chi cnt[k - 1]
  lw   $t2, 0($t1)        # $t2 = cnt[k - 1]
  addi $t2, $t2, 1        # cnt[k - 1] + 1
  sw   $t2, 0($t1)        # luu lai cnt[k - 1]

  # >>> neu muc >= 3 thi dem = dem + 1
  slti $t3, $v0, 3        # $t3 = 1 neu muc < 3, nguoc lai = 0
  bne  $t3, $zero, dr_next_iter
  addi $s4, $s4, 1        # dem = dem + 1

dr_next_iter:
  # >>> i = i + 1, quay lai dr_loop
  addi $s3, $s3, 1
  j    dr_loop

dr_done:
  # >>> $v0 = dem
  add  $v0, $s4, $zero

  # >>> ket thuc: khoi phuc thanh ghi, giai phong khung
  lw   $s4, 0($sp)
  lw   $s3, 4($sp)
  lw   $s2, 8($sp)
  lw   $s1, 12($sp)
  lw   $s0, 16($sp)
  lw   $ra, 20($sp)
  addi $sp, $sp, 24
  jr   $ra
  
  
# >>> chep aqi_level (Buoc 1.1) 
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
  
 #>>>max_hour (Buoc 2.2)
 max_hour:
  lw   $t3, 0($a0)        # $t3 = max_val = a[0]
  li   $t4, 0             # $t4 = max_idx = 0
  li   $t0, 1             # $t0 = i = 1
  addi $t1, $a0, 4        # $t1 = dia chi a[1]

mh_loop:
  beq  $t0, $a1, mh_done  # i == n thi dung
  lw   $t2, 0($t1)        # $t2 = a[i]
  slt  $t5, $t3, $t2      # $t5 = 1 neu max_val < a[i] (tuc a[i] > max_val)
  beq  $t5, $zero, mh_next
  add  $t3, $t2, $zero    # max_val = a[i]
  add  $t4, $t0, $zero    # max_idx = i

mh_next:
  addi $t0, $t0, 1        # i++
  addi $t1, $t1, 4        # sang phan tu tiep theo
  j    mh_loop

mh_done:
  add  $v0, $t3, $zero    # tra ve gia tri lon nhat
  add  $v1, $t4, $zero    # tra ve chi so (tuong doi theo $a0)
  jr   $ra

# print_counts (cho san): $a0 = dia chi mang cnt
print_counts:
  add  $t0, $a0, $zero    # con tro vao cnt
  la   $t1, names         # con tro vao bang ten muc
  li   $t2, 6             # so muc con lai
pc_loop:
  beq  $t2, $zero, pc_done
  li   $v0, 4
  lw   $a0, 0($t1)        # ten muc
  syscall
  la   $a0, colon
  syscall
  li   $v0, 1
  lw   $a0, 0($t0)        # so gio cua muc
  syscall
  li   $v0, 4
  la   $a0, hrs
  syscall
  addi $t0, $t0, 4
  addi $t1, $t1, 4
  addi $t2, $t2, -1
  j    pc_loop
pc_done:
  jr   $ra
