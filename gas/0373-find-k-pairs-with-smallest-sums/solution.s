.intel_syntax noprefix
.extern malloc

.globl kSmallestPairs

.bss
.balign 8
hs373: .zero 4040
.balign 8
hi373: .zero 4040
.balign 8
hj373: .zero 4040
.balign 8
sz373: .zero 4
.balign 8
pairs373: .zero 8080
.balign 8
cols373: .zero 4040
.balign 8
retp373: .zero 8080

.text
# rdi=p rsi=q -> eax 1 if triple[p] > triple[q] else 0
cmp373:
lea rax, [rip+hs373]
mov ecx, [rax+rdi*4]
mov edx, [rax+rsi*4]
cmp ecx, edx
jg L_cmp373__gt
jl L_cmp373__lt
lea rax, [rip+hi373]
mov ecx, [rax+rdi*4]
mov edx, [rax+rsi*4]
cmp ecx, edx
jg L_cmp373__gt
jl L_cmp373__lt
lea rax, [rip+hj373]
mov ecx, [rax+rdi*4]
mov edx, [rax+rsi*4]
cmp ecx, edx
jg L_cmp373__gt
L_cmp373__lt:
xor eax, eax
ret
L_cmp373__gt:
mov eax, 1
ret

swap373:
lea rax, [rip+hs373]
mov ecx, [rax+rdi*4]
mov edx, [rax+rsi*4]
mov [rax+rdi*4], edx
mov [rax+rsi*4], ecx
lea rax, [rip+hi373]
mov ecx, [rax+rdi*4]
mov edx, [rax+rsi*4]
mov [rax+rdi*4], edx
mov [rax+rsi*4], ecx
lea rax, [rip+hj373]
mov ecx, [rax+rdi*4]
mov edx, [rax+rsi*4]
mov [rax+rdi*4], edx
mov [rax+rsi*4], ecx
ret

up373:
push rbx
push rbp
push r12
mov r12d, edi
L_up373__l:
test r12d, r12d
jz L_up373__d
mov ebx, r12d
dec ebx
sar ebx, 1
mov rdi, r12
mov rsi, rbx
call cmp373
test eax, eax
jz L_up373__d
mov rdi, r12
mov rsi, rbx
call swap373
mov r12d, ebx
jmp L_up373__l
L_up373__d:
pop r12
pop rbp
pop rbx
ret

dn373:
push rbx
push rbp
push r12
mov r12d, edi
L_dn373__l:
mov ebx, r12d
add ebx, ebx
inc ebx
mov eax, [rip+sz373]
cmp ebx, eax
jge L_dn373__d
mov ebp, ebx
inc ebp
cmp ebp, eax
jge L_dn373__noc
mov rdi, rbp
mov rsi, rbx
call cmp373
test eax, eax
jz L_dn373__noc
mov ebx, ebp
L_dn373__noc:
mov rdi, rbx
mov rsi, r12
call cmp373
test eax, eax
jz L_dn373__d
mov rdi, rbx
mov rsi, r12
call swap373
mov r12d, ebx
jmp L_dn373__l
L_dn373__d:
pop r12
pop rbp
pop rbx
ret

kSmallestPairs:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 40
mov r12, rdi
mov r13d, esi
mov r14, rdx
mov ebx, ecx
mov r15d, r8d
mov [rsp+8], r9
mov rax, [rsp+96]
mov [rsp+16], rax
mov dword ptr [rip+sz373], 0
mov eax, r13d
cmp eax, r15d
jle L_kSmallestPairs__l1
mov eax, r15d
L_kSmallestPairs__l1:
mov [rsp+24], eax
mov eax, ebx
cmp eax, r15d
jle L_kSmallestPairs__l2
mov eax, r15d
L_kSmallestPairs__l2:
mov [rsp+32], eax
xor ecx, ecx
L_kSmallestPairs__fi:
cmp ecx, [rsp+24]
jge L_kSmallestPairs__fid
xor edx, edx
L_kSmallestPairs__fj:
cmp edx, [rsp+32]
jge L_kSmallestPairs__fjd
mov eax, [r12+rcx*4]
mov r8d, [r14+rdx*4]
add eax, r8d
mov r9d, [rip+sz373]
cmp r9d, r15d
jge L_kSmallestPairs__full
lea r10, [rip+hs373]
mov [r10+r9*4], eax
lea r10, [rip+hi373]
mov [r10+r9*4], ecx
lea r10, [rip+hj373]
mov [r10+r9*4], edx
inc r9d
mov [rip+sz373], r9d
push rcx
push rdx
mov edi, r9d
dec edi
call up373
pop rdx
pop rcx
jmp L_kSmallestPairs__next
L_kSmallestPairs__full:
lea r10, [rip+hs373]
mov r11d, [r10]
cmp eax, r11d
jl L_kSmallestPairs__repl
jg L_kSmallestPairs__next
lea r10, [rip+hi373]
mov r11d, [r10]
cmp ecx, r11d
jl L_kSmallestPairs__repl
jg L_kSmallestPairs__next
lea r10, [rip+hj373]
mov r11d, [r10]
cmp edx, r11d
jl L_kSmallestPairs__repl
jmp L_kSmallestPairs__next
L_kSmallestPairs__repl:
lea r10, [rip+hs373]
mov [r10], eax
lea r10, [rip+hi373]
mov [r10], ecx
lea r10, [rip+hj373]
mov [r10], edx
push rcx
push rdx
xor edi, edi
call dn373
pop rdx
pop rcx
L_kSmallestPairs__next:
inc edx
jmp L_kSmallestPairs__fj
L_kSmallestPairs__fjd:
inc ecx
jmp L_kSmallestPairs__fi
L_kSmallestPairs__fid:
mov eax, [rip+sz373]
mov [rsp+32], eax
dec eax
L_kSmallestPairs__ex:
test eax, eax
jle L_kSmallestPairs__exd
push rax
xor edi, edi
mov esi, eax
call swap373
pop rax
mov [rip+sz373], eax
push rax
xor edi, edi
call dn373
pop rax
dec eax
jmp L_kSmallestPairs__ex
L_kSmallestPairs__exd:
mov rcx, [rsp+8]
mov eax, [rsp+32]
mov [rcx], eax
lea r10, [rip+cols373]
lea r11, [rip+retp373]
lea r9, [rip+pairs373]
xor ecx, ecx
L_kSmallestPairs__ot:
cmp ecx, [rsp+32]
jge L_kSmallestPairs__otd
lea rax, [rip+hi373]
mov eax, [rax+rcx*4]
mov eax, [r12+rax*4]
mov [r9+rcx*8], eax
lea rax, [rip+hj373]
mov eax, [rax+rcx*4]
mov eax, [r14+rax*4]
mov [r9+rcx*8+4], eax
mov eax, ecx
add eax, eax
movsxd rax, eax
lea rdx, [r9+rax*4]
mov [r11+rcx*8], rdx
mov dword ptr [r10+rcx*4], 2
inc ecx
jmp L_kSmallestPairs__ot
L_kSmallestPairs__otd:
mov rax, [rsp+16]
mov [rax], r10
lea rax, [rip+retp373]
add rsp, 40
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits
