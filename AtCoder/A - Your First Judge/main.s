.data 
  buffer: .space 100
  target_string: .asciz "Hello,World!\n"
  win_con: .asciz "AC"
  def_con: .asciz "WA"

.text 
.globl _start
_start:
  call read_string 
  # now somehow I need to compare this string
  mv t0, a0
  mv a0, a1
  la a1, target_string
  call strcmp
  li t0, 0
  beq t0, a0, no_matches
  j matches
matches:
  li a0, 1
  la a1, win_con
  li a2, 2
  li a7, 64
  ecall 
  j end
no_matches:
  li a0, 1
  li a2, 2
  la a1, def_con
  li a7, 64
  ecall
end: 
  li a0, 0
  li a7, 94
  ecall 

read_string: 
  # reads string from input, returns it on a1 (a0 = num of bytes read)
  li a0, 0
  la a1, buffer
  li a2, 100
  li a7, 63
  ecall 
  ret 


strcmp:
  # this is a hellish string comparison function
  # receives string on a0 hopefully
  # receives a beautiful string to compare on a1 
  lbu t0, 0(a0)
  lbu t1, 0(a1)

  addi a0, a0, 1
  addi a1, a1, 1
  
  beqz t0, strcmp_success
  beq t0, t1, strcmp_equal
  j strcmp_not_equal
strcmp_equal: 
  j strcmp
strcmp_not_equal:
  li a0, 0
  ret 
strcmp_success:
  li a0, 1
  ret
