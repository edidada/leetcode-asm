.intel_syntax noprefix
.globl countSmaller
.extern qsort

.bss
.balign 8
res315: .zero 400020
.balign 8
sorted315: .zero 400020
.balign 8
bit315: .zero 400020

.text
cmp315:
mov eax, [rdi]
mov edx, [rsi]
cmp eax, edx
jl L_cmp315__l
jg L_cmp315__g
xor eax, eax
ret
L_cmp315__l:
mov eax, -1
ret
L_cmp315__g:
mov eax, 1
ret

lb315:
xor ecx, ecx
mov r8d, esi
L_lb315__l:
cmp ecx, r8d
jge L_lb315__d
mov eax, ecx
add eax, r8d
shr eax, 1
mov r9d, [rdi+rax*4]
cmp r9d, edx
jl L_lb315__less
mov r8d, eax
jmp L_lb315__l
L_lb315__less:
lea ecx, [rax+1]
jmp L_lb315__l
L_lb315__d:
mov eax, ecx
ret

ub315:
xor ecx, ecx
mov r8d, esi
L_ub315__l:
cmp ecx, r8d
jge L_ub315__d
mov eax, ecx
add eax, r8d
shr eax, 1
mov r9d, [rdi+rax*4]
cmp r9d, edx
jle L_ub315__less
mov r8d, eax
jmp L_ub315__l
L_ub315__less:
lea ecx, [rax+1]
jmp L_ub315__l
L_ub315__d:
mov eax, ecx
ret

badd315:
mov eax, edi
lea rdx, [rip+bit315]
L_badd315__l:
cmp eax, 100004
jg L_badd315__d
add [rdx+rax*4], esi
mov ecx, eax
neg ecx
and ecx, eax
add eax, ecx
jmp L_badd315__l
L_badd315__d:
ret

bq315:
xor r8d, r8d
mov eax, edi
lea rdx, [rip+bit315]
L_bq315__l:
test eax, eax
jle L_bq315__d
add r8d, [rdx+rax*4]
mov ecx, eax
neg ecx
and ecx, eax
sub eax, ecx
jmp L_bq315__l
L_bq315__d:
mov eax, r8d
ret

countSmaller:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 24
mov rbx, rdi
mov ebp, esi
mov r12, rdx
mov [r12], ebp
lea rdi, [rip+sorted315]
xor ecx, ecx
L_countSmaller__cp:
cmp ecx, ebp
jge L_countSmaller__cpd
mov eax, [rbx+rcx*4]
mov [rdi+rcx*4], eax
inc ecx
jmp L_countSmaller__cp
L_countSmaller__cpd:
lea rdi, [rip+sorted315]
mov esi, ebp
mov edx, 4
lea rcx, [rip+cmp315]
call qsort@PLT
lea rdi, [rip+bit315]
xor eax, eax
mov ecx, 100005
rep stosd
mov r13d, ebp
dec r13d
L_countSmaller__lp:
test r13d, r13d
js L_countSmaller__lpd
mov r14d, [rbx+r13*4]
lea rdi, [rip+sorted315]
mov esi, ebp
mov edx, r14d
call lb315
mov r15d, eax
lea rdi, [rip+sorted315]
mov esi, ebp
mov edx, r14d
call ub315
mov edi, eax
call bq315
mov [rsp], eax
mov edi, r15d
call bq315
mov ecx, [rsp]
sub ecx, eax
lea rdx, [rip+res315]
mov [rdx+r13*4], ecx
lea edi, [r15+1]
mov esi, 1
call badd315
dec r13d
jmp L_countSmaller__lp
L_countSmaller__lpd:
lea rax, [rip+res315]
add rsp, 24
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits
