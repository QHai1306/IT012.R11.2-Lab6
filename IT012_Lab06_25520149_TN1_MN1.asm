# Ma nguon 1 -- phan loai mot chi so AQI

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

  # >>> Buoc 1.2a: neu $s0 < 0 hoac $s0 > 500 thi in err, quay lai input
  slti $t0, $s0, 0        # $t0 = 1 neu $s0 < 0
  bne  $t0, $zero, input_err
  slti $t0, $s0, 501      # $t0 = 1 neu $s0 <= 500
  beq  $t0, $zero, input_err
  j    input_ok

input_err:
  li   $v0, 4
  la   $a0, err
  syscall
  j    input

input_ok:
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

  # >>> Buoc 1.2b: lay dia chi ten muc tu bang names roi in
  addi $t0, $s1, -1       # chi so mang = muc - 1 (0..5)
  sll  $t0, $t0, 2        # do doi byte = (muc - 1) * 4
  la   $t1, names
  add  $t1, $t1, $t0      # dia chi phan tu names[muc - 1]
  lw   $a0, 0($t1)        # nap dia chi chuoi ten muc vao $a0
  li   $v0, 4
  syscall

  li   $v0, 4
  la   $a0, nl
  syscall

  li   $v0, 10
  syscall

# aqi_level: $a0 = chi so AQI (0..500), tra ve $v0 = muc (1..6)
# Thanh ghi su dung: $t0, $v0
aqi_level:
  li   $v0, 1
  slti $t0, $a0, 51
  bne  $t0, $zero, level_done

  li   $v0, 2
  slti $t0, $a0, 101
  bne  $t0, $zero, level_done

  li   $v0, 3
  slti $t0, $a0, 151
  bne  $t0, $zero, level_done

  li   $v0, 4
  slti $t0, $a0, 201
  bne  $t0, $zero, level_done

  li   $v0, 5
  slti $t0, $a0, 301
  bne  $t0, $zero, level_done

  li   $v0, 6
level_done:
  jr   $ra
  # >>> Buoc 1.1: xac dinh muc theo Bang 1
  jr   $ra
