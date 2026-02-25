section .data
  array db 40h,55h,63h,11h,34h,23h,10h,85h

  msg1 db "ALP to find the largest number in an array",10
  msg1_len equ $-msg1

  msg2 db "The array contains the elements:",10
  msg2_len equ $-msg2

  msg3 db 10,"The largest number in the array is:",
  msg3_len equ $-msg3

  newline db 10

section .bss
  counter resb 1
  result  resb 4

%macro write 2
  mov rax,1
  mov rdi,1
  mov rsi,%1
  mov rdx,%2
  syscall
%endmacro

section .text
  global _start

_start:
  write msg1,msg1_len
  write msg2,msg2_len

  mov byte[counter],8
  mov rsi,array

next:
  mov al,[rsi]
  push rsi
  call disp
  write newline,1
  pop rsi
  inc rsi
  dec byte[counter]
  jnz next

  write msg3,msg3_len

  mov byte[counter],8
  mov rsi,array
  mov al,0

repeat:
  cmp al,[rsi]
  jg skip
  mov al,[rsi]

skip:
  inc rsi
  dec byte[counter]
  jnz repeat

  call disp

  mov rax,60
  mov rdi,0
  syscall

disp:
  mov bl,al
  mov rdi,result
  mov rcx,2

up1:
  rol bl,4
  mov al,bl
  and al,0Fh
  cmp al,9
  jg add_37
  add al,30h
  jmp store

add_37:
  add al,37h

store:
  mov [rdi],al
  inc rdi
  dec rcx
  jnz up1

  write result,4
  ret
