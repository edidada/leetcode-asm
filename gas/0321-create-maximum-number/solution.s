.intel_syntax noprefix
.globl maxNumber

.bss
.balign 8
sa321: .zero 2020
.balign 8
sb321: .zero 2020
.balign 8
cur321: .zero 4048
.balign 8
best321: .zero 4048

.text
# rdi=nums, esi=n, edx=k, rcx=out : max subsequence of length k
ms321:
push rbx
push rbp
push r12
push r13
push r14
push r15
mov r12, rdi
mov r13d, esi
mov r14d, edx
mov r15, rcx
xor ebx, ebx
xor ebp, ebp
L_ms321__l:
cmp ebp, r13d
jge L_ms321__d
L_ms321__w:
test ebx, ebx
jz L_ms321__push
mov eax, ebx
dec eax
mov ecx, [r15+rax*4]
mov edx, [r12+rbp*4]
cmp ecx, edx
jge L_ms321__push
mov ecx, ebx
dec ecx
mov edx, r13d
sub edx, ebp
add ecx, edx
cmp ecx, r14d
jl L_ms321__push
dec ebx
jmp L_ms321__w
L_ms321__push:
cmp ebx, r14d
jge L_ms321__next
mov eax, [r12+rbp*4]
mov [r15+rbx*4], eax
inc ebx
L_ms321__next:
inc ebp
jmp L_ms321__l
L_ms321__d:
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

# rdi=a, esi=na, rdx=b, ecx=nb -> eax = 1/0/-1 lexicographic
cmprem321:
xor r8d, r8d
L_cmprem321__l:
cmp r8d, esi
jge L_cmprem321__enda
cmp r8d, ecx
jge L_cmprem321__endb
mov eax, [rdi+r8*4]
mov r9d, [rdx+r8*4]
cmp eax, r9d
jg L_cmprem321__gt
jl L_cmprem321__lt
inc r8d
jmp L_cmprem321__l
L_cmprem321__enda:
cmp r8d, ecx
jge L_cmprem321__eq
mov eax, -1
ret
L_cmprem321__endb:
mov eax, 1
ret
L_cmprem321__eq:
xor eax, eax
ret
L_cmprem321__gt:
mov eax, 1
ret
L_cmprem321__lt:
mov eax, -1
ret

# rdi=a, esi=na, rdx=b, ecx=nb, r8=out
merge321:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 24
mov r12, rdi
mov r13d, esi
mov r14, rdx
mov r15d, ecx
mov rbp, r8
mov qword ptr [rsp], 0
mov qword ptr [rsp+8], 0
mov qword ptr [rsp+16], 0
L_merge321__loop:
mov eax, [rsp]
cmp eax, r13d
jge L_merge321__onlyb
mov ecx, [rsp+8]
cmp ecx, r15d
jge L_merge321__onlya
lea rdi, [r12+rax*4]
mov esi, r13d
sub esi, eax
lea rdx, [r14+rcx*4]
mov ecx, r15d
sub ecx, [rsp+8]
call cmprem321
test eax, eax
jl L_merge321__takeb
L_merge321__onlya:
mov eax, [rsp]
mov ecx, [r12+rax*4]
mov edx, [rsp+16]
mov [rbp+rdx*4], ecx
inc dword ptr [rsp+16]
inc dword ptr [rsp]
jmp L_merge321__chk
L_merge321__takeb:
mov eax, [rsp+8]
mov ecx, [r14+rax*4]
mov edx, [rsp+16]
mov [rbp+rdx*4], ecx
inc dword ptr [rsp+16]
inc dword ptr [rsp+8]
jmp L_merge321__chk
L_merge321__onlyb:
mov eax, [rsp+8]
cmp eax, r15d
jge L_merge321__done
jmp L_merge321__takeb
L_merge321__chk:
jmp L_merge321__loop
L_merge321__done:
add rsp, 24
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

# rdi=cur, rsi=best, edx=len -> eax 1 if cur>best
cmpbest321:
xor r8d, r8d
L_cmpbest321__l:
cmp r8d, edx
jge L_cmpbest321__eq
mov eax, [rdi+r8*4]
mov ecx, [rsi+r8*4]
cmp eax, ecx
jg L_cmpbest321__gt
jl L_cmpbest321__lt
inc r8d
jmp L_cmpbest321__l
L_cmpbest321__eq:
xor eax, eax
ret
L_cmpbest321__gt:
mov eax, 1
ret
L_cmpbest321__lt:
mov eax, -1
ret

maxNumber:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 72
mov [rsp], rdi  # nums1
mov [rsp+8], rsi  # m
mov [rsp+16], rdx  # nums2
mov [rsp+24], rcx  # n
mov [rsp+32], r8  # k
mov [rsp+40], r9  # returnSize
mov qword ptr [rsp+48], 0  # best valid flag
mov dword ptr [rsp+68], -1  # best length
mov eax, r8d
mov [rsp+56], eax  # total length = k
xor r14d, r14d
L_maxNumber__kl:
mov eax, r14d
cmp eax, [rsp+56]
jg L_maxNumber__kd
mov eax, r14d
sub eax, [rsp+24]
jge L_maxNumber__lo
xor eax, eax
L_maxNumber__lo:
mov [rsp+60], eax  # lo bound
mov eax, r14d
cmp eax, [rsp+8]
jle L_maxNumber__hi
mov eax, [rsp+8]
L_maxNumber__hi:
mov [rsp+64], eax  # hi bound
mov r13d, [rsp+60]
L_maxNumber__k1l:
cmp r13d, [rsp+64]
jg L_maxNumber__k1d
mov rdi, [rsp]
mov esi, [rsp+8]
mov edx, r13d
lea rcx, [rip+sa321]
call ms321
mov rdi, [rsp+16]
mov esi, [rsp+24]
mov edx, r14d
sub edx, r13d
lea rcx, [rip+sb321]
call ms321
lea rdi, [rip+sa321]
mov esi, r13d
lea rdx, [rip+sb321]
mov ecx, r14d
sub ecx, r13d
lea r8, [rip+cur321]
call merge321
mov eax, [rsp+68]
cmp eax, r14d
jne L_maxNumber__copy
lea rdi, [rip+cur321]
lea rsi, [rip+best321]
mov edx, r14d
call cmpbest321
test eax, eax
jle L_maxNumber__nextk
L_maxNumber__copy:
lea rsi, [rip+cur321]
lea rdi, [rip+best321]
mov ecx, r14d
L_maxNumber__cp:
test ecx, ecx
jz L_maxNumber__cpd
mov eax, [rsi]
mov [rdi], eax
add rsi, 4
add rdi, 4
dec ecx
jmp L_maxNumber__cp
L_maxNumber__cpd:
mov [rsp+68], r14d
mov qword ptr [rsp+48], 1
L_maxNumber__nextk:
inc r13d
jmp L_maxNumber__k1l
L_maxNumber__k1d:
inc r14d
jmp L_maxNumber__kl
L_maxNumber__kd:
mov rax, [rsp+40]
mov ecx, [rsp+56]
mov [rax], ecx
lea rax, [rip+best321]
add rsp, 72
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits
