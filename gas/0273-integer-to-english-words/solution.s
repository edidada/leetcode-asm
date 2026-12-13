.intel_syntax noprefix
.globl numberToWords

.section .rodata
zword273:
  .ascii "Zero"
  .byte 0
w273_0: .byte 0
w273_1:
  .ascii "One"
  .byte 0
w273_2:
  .ascii "Two"
  .byte 0
w273_3:
  .ascii "Three"
  .byte 0
w273_4:
  .ascii "Four"
  .byte 0
w273_5:
  .ascii "Five"
  .byte 0
w273_6:
  .ascii "Six"
  .byte 0
w273_7:
  .ascii "Seven"
  .byte 0
w273_8:
  .ascii "Eight"
  .byte 0
w273_9:
  .ascii "Nine"
  .byte 0
w273_10:
  .ascii "Ten"
  .byte 0
w273_11:
  .ascii "Eleven"
  .byte 0
w273_12:
  .ascii "Twelve"
  .byte 0
w273_13:
  .ascii "Thirteen"
  .byte 0
w273_14:
  .ascii "Fourteen"
  .byte 0
w273_15:
  .ascii "Fifteen"
  .byte 0
w273_16:
  .ascii "Sixteen"
  .byte 0
w273_17:
  .ascii "Seventeen"
  .byte 0
w273_18:
  .ascii "Eighteen"
  .byte 0
w273_19:
  .ascii "Nineteen"
  .byte 0
t273_0: .byte 0
t273_2:
  .ascii "Twenty"
  .byte 0
t273_3:
  .ascii "Thirty"
  .byte 0
t273_4:
  .ascii "Forty"
  .byte 0
t273_5:
  .ascii "Fifty"
  .byte 0
t273_6:
  .ascii "Sixty"
  .byte 0
t273_7:
  .ascii "Seventy"
  .byte 0
t273_8:
  .ascii "Eighty"
  .byte 0
t273_9:
  .ascii "Ninety"
  .byte 0
h273:
  .ascii " Hundred"
  .byte 0
q273_0:
  .ascii " Billion"
  .byte 0
q273_1:
  .ascii " Million"
  .byte 0
q273_2:
  .ascii " Thousand"
  .byte 0
q273_3: .byte 0

.data
ones273: .quad w273_0,w273_1,w273_2,w273_3,w273_4,w273_5,w273_6,w273_7,w273_8,w273_9
.quad w273_10,w273_11,w273_12,w273_13,w273_14,w273_15,w273_16,w273_17,w273_18,w273_19
tens273: .quad t273_0,t273_0,t273_2,t273_3,t273_4,t273_5,t273_6,t273_7,t273_8,t273_9
suf273: .quad q273_0,q273_1,q273_2,q273_3

.bss
.balign 8
res273: .zero 600

.text
app273:
push rbx
mov rbx, rsi
L_app273__l:
mov al, [rdi]
test al, al
jz L_app273__e
mov [rbx], al
inc rbx
inc rdi
jmp L_app273__l
L_app273__e:
mov rax, rbx
pop rbx
ret

w273:
push rbx
push rbp
push r12
mov ebx, edi
mov r12, rsi
cmp ebx, 100
jb L_w273__lt100
mov eax, ebx
xor edx, edx
mov ecx, 100
div ecx
mov ebp, edx
lea rdx, [rip+ones273]
mov rdi, [rdx+rax*8]
mov rsi, r12
call app273
mov r12, rax
lea rdi, [rip+h273]
mov rsi, r12
call app273
mov r12, rax
mov ebx, ebp
test ebx, ebx
jz L_w273__fin
mov byte ptr [r12], 32
inc r12
L_w273__lt100:
cmp ebx, 20
jb L_w273__lt20
mov eax, ebx
xor edx, edx
mov ecx, 10
div ecx
mov ebp, edx
lea rdx, [rip+tens273]
mov rdi, [rdx+rax*8]
mov rsi, r12
call app273
mov r12, rax
test ebp, ebp
jz L_w273__fin
mov byte ptr [r12], 32
inc r12
lea rdx, [rip+ones273]
mov rdi, [rdx+rbp*8]
mov rsi, r12
call app273
mov r12, rax
jmp L_w273__fin
L_w273__lt20:
lea rdx, [rip+ones273]
mov rdi, [rdx+rbx*8]
mov rsi, r12
call app273
mov r12, rax
L_w273__fin:
mov rax, r12
pop r12
pop rbp
pop rbx
ret

numberToWords:
push rbx
push rbp
push r12
push r13
push r14
sub rsp, 32
mov ebx, edi
test ebx, ebx
jnz L_numberToWords__nz
lea rdi, [rip+zword273]
lea rsi, [rip+res273]
call app273
mov byte ptr [rax], 0
lea rax, [rip+res273]
jmp L_numberToWords__out
L_numberToWords__nz:
mov eax, ebx
xor edx, edx
mov ecx, 1000000000
div ecx
mov [rsp], eax
mov eax, edx
xor edx, edx
mov ecx, 1000000
div ecx
mov [rsp+4], eax
mov eax, edx
xor edx, edx
mov ecx, 1000
div ecx
mov [rsp+8], eax
mov [rsp+12], edx
lea r12, [rip+res273]
mov byte ptr [r12], 0
xor r13d, r13d
L_numberToWords__loop:
cmp r13d, 4
jge L_numberToWords__fin2
mov ebx, [rsp+r13*4]
test ebx, ebx
jz L_numberToWords__next
lea rax, [rip+res273]
cmp r12, rax
je L_numberToWords__nosp
mov byte ptr [r12], 32
inc r12
L_numberToWords__nosp:
mov edi, ebx
mov rsi, r12
call w273
mov r12, rax
lea rdx, [rip+suf273]
mov rdi, [rdx+r13*8]
mov rsi, r12
call app273
mov r12, rax
L_numberToWords__next:
inc r13d
jmp L_numberToWords__loop
L_numberToWords__fin2:
mov byte ptr [r12], 0
lea rax, [rip+res273]
L_numberToWords__out:
add rsp, 32
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits
