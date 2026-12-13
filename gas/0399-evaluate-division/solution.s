.intel_syntax noprefix
.globl calcEquation

.bss
.balign 8
nm399: .zero 720
.balign 8
ne399: .zero 4
.balign 8
adj399: .zero 64800
.balign 8
res399: .zero 840

.section .rodata
one399: .quad 0x3FF0000000000000
neg399: .quad 0xBFF0000000000000

.text
# rdi = name -> eax index (add if new)
addnm399:
push rbx
xor ebx, ebx
L_addnm399__scan:
mov ecx, [rip+ne399]
cmp ebx, ecx
jge L_addnm399__new
lea rax, [rip+nm399]
mov rsi, [rax+rbx*8]
mov r8, rdi
mov r9, rsi
L_addnm399__cmp:
movzx eax, byte ptr [r8]
movzx ecx, byte ptr [r9]
cmp eax, ecx
jne L_addnm399__neq
test eax, eax
jz L_addnm399__found
inc r8
inc r9
jmp L_addnm399__cmp
L_addnm399__neq:
inc ebx
jmp L_addnm399__scan
L_addnm399__found:
mov eax, ebx
pop rbx
ret
L_addnm399__new:
lea rax, [rip+nm399]
mov ecx, [rip+ne399]
mov [rax+rcx*8], rdi
inc ecx
mov [rip+ne399], ecx
mov eax, ecx
dec eax
pop rbx
ret

# rdi = name -> eax index or -1
idx399:
push rbx
push rbp
push r12
mov r12, rdi
xor ebx, ebx
L_idx399__l:
mov eax, [rip+ne399]
cmp ebx, eax
jge L_idx399__nf
lea rax, [rip+nm399]
mov rdi, [rax+rbx*8]
mov rsi, r12
L_idx399__ck:
movzx eax, byte ptr [rdi]
movzx ecx, byte ptr [rsi]
cmp eax, ecx
jne L_idx399__nx
test eax, eax
jz L_idx399__f
inc rdi
inc rsi
jmp L_idx399__ck
L_idx399__nx:
inc ebx
jmp L_idx399__l
L_idx399__f:
mov eax, ebx
pop r12
pop rbp
pop rbx
ret
L_idx399__nf:
mov eax, -1
pop r12
pop rbp
pop rbx
ret

calcEquation:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 56
mov r12, rdi
mov r13d, esi
mov [rsp+8], rcx
mov r14, r9
mov eax, [rsp+112]
mov [rsp+16], eax
mov rax, [rsp+128]
mov [rsp+24], rax
mov dword ptr [rip+ne399], 0
xor ebx, ebx
L_calcEquation__cn:
cmp ebx, r13d
jge L_calcEquation__cnd
mov rax, [r12+rbx*8]
mov rdi, [rax]
call addnm399
mov rax, [r12+rbx*8]
mov rdi, [rax+8]
call addnm399
inc ebx
jmp L_calcEquation__cn
L_calcEquation__cnd:
mov r15d, [rip+ne399]
lea rdi, [rip+adj399]
xor eax, eax
mov ecx, 8100
rep stosq
xor ebx, ebx
L_calcEquation__dg:
cmp ebx, r15d
jge L_calcEquation__dgd
mov eax, ebx
imul eax, r15d
add eax, ebx
movsd xmm0, [rip+one399]
lea rcx, [rip+adj399]
movsd [rcx+rax*8], xmm0
inc ebx
jmp L_calcEquation__dg
L_calcEquation__dgd:
xor ebx, ebx
L_calcEquation__ce:
cmp ebx, r13d
jge L_calcEquation__ced
mov rax, [r12+rbx*8]
mov rdi, [rax]
call idx399
mov r8d, eax
mov rax, [r12+rbx*8]
mov rdi, [rax+8]
call idx399
mov r9d, eax
mov rcx, [rsp+8]
movsd xmm0, [rcx+rbx*8]
mov eax, r8d
imul eax, r15d
add eax, r9d
lea rdx, [rip+adj399]
movsd [rdx+rax*8], xmm0
movsd xmm1, [rip+one399]
divsd xmm1, xmm0
mov eax, r9d
imul eax, r15d
add eax, r8d
movsd [rdx+rax*8], xmm1
inc ebx
jmp L_calcEquation__ce
L_calcEquation__ced:
xor r10d, r10d
L_calcEquation__fk:
cmp r10d, r15d
jge L_calcEquation__fkd
xor r11d, r11d
L_calcEquation__fi:
cmp r11d, r15d
jge L_calcEquation__fid
mov eax, r11d
imul eax, r15d
add eax, r10d
lea rdx, [rip+adj399]
movsd xmm0, [rdx+rax*8]
xorpd xmm2, xmm2
ucomisd xmm0, xmm2
jbe L_calcEquation__fnext
xor ebx, ebx
L_calcEquation__fj:
cmp ebx, r15d
jge L_calcEquation__fnext
mov eax, r10d
imul eax, r15d
add eax, ebx
movsd xmm1, [rdx+rax*8]
ucomisd xmm1, xmm2
jbe L_calcEquation__fjnext
mov eax, r11d
imul eax, r15d
add eax, ebx
movsd xmm3, [rdx+rax*8]
ucomisd xmm3, xmm2
ja L_calcEquation__fjnext
movapd xmm3, xmm0
mulsd xmm3, xmm1
movsd [rdx+rax*8], xmm3
L_calcEquation__fjnext:
inc ebx
jmp L_calcEquation__fj
L_calcEquation__fnext:
inc r11d
jmp L_calcEquation__fi
L_calcEquation__fid:
inc r10d
jmp L_calcEquation__fk
L_calcEquation__fkd:
mov eax, [rsp+16]
mov [rip+res399], eax
xor ebx, ebx
L_calcEquation__q:
mov eax, [rsp+16]
cmp ebx, eax
jge L_calcEquation__qd
mov rax, [r14+rbx*8]
mov rdi, [rax]
call idx399
mov r8d, eax
mov rax, [r14+rbx*8]
mov rdi, [rax+8]
call idx399
mov r9d, eax
movsd xmm0, [rip+neg399]
test r8d, r8d
js L_calcEquation__qset
test r9d, r9d
js L_calcEquation__qset
mov eax, r8d
imul eax, r15d
add eax, r9d
lea rdx, [rip+adj399]
movsd xmm1, [rdx+rax*8]
xorpd xmm2, xmm2
ucomisd xmm1, xmm2
jbe L_calcEquation__qset
movapd xmm0, xmm1
L_calcEquation__qset:
lea rdx, [rip+res399]
movsd [rdx+rbx*8], xmm0
inc ebx
jmp L_calcEquation__q
L_calcEquation__qd:
mov rcx, [rsp+24]
mov eax, [rsp+16]
mov [rcx], eax
lea rax, [rip+res399]
add rsp, 56
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits
