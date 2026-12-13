.intel_syntax noprefix
# LeetCode 692. Top K Frequent Words

.bss
.balign 8
dw692: .zero 4040
.balign 8
df692: .zero 2020
.balign 8
dn692: .zero 4
.text
.globl topKFrequent
.extern strcmp
.extern malloc

# topKFrequent(rdi = words, esi = wordsSize, edx = k, rcx = returnSize) -> char**
topKFrequent:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 8
mov r12, rdi
mov r13d, esi
mov r14d, edx
mov [rcx], edx
mov dword ptr [rip+dn692], 0
xor ebx, ebx
L_topKFrequent__build:
cmp ebx, r13d
jge L_topKFrequent__buildd
mov rax, [r12+rbx*8]
mov [rsp], rax
xor r15d, r15d
L_topKFrequent__srch:
cmp r15d, [rip+dn692]
jge L_topKFrequent__add
mov rdi, [rsp]
lea rax, [rip+dw692]
mov rsi, [rax+r15*8]
call strcmp@PLT
test eax, eax
jz L_topKFrequent__hit
inc r15d
jmp L_topKFrequent__srch
L_topKFrequent__hit:
lea rax, [rip+df692]
inc dword ptr [rax+r15*4]
jmp L_topKFrequent__nextw
L_topKFrequent__add:
mov eax, [rip+dn692]
lea rdx, [rip+dw692]
mov rcx, [rsp]
mov [rdx+rax*8], rcx
lea rdx, [rip+df692]
mov dword ptr [rdx+rax*4], 1
inc eax
mov [rip+dn692], eax
L_topKFrequent__nextw:
inc ebx
jmp L_topKFrequent__build
L_topKFrequent__buildd:
xor ebx, ebx
L_topKFrequent__si:
mov eax, [rip+dn692]
dec eax
cmp ebx, eax
jge L_topKFrequent__sid
mov ebp, ebx
inc ebp
L_topKFrequent__sj:
cmp ebp, [rip+dn692]
jge L_topKFrequent__sjd
lea rax, [rip+df692]
mov ecx, [rax+rbp*4]
mov edx, [rax+rbx*4]
cmp ecx, edx
jg L_topKFrequent__swap
jl L_topKFrequent__sjc
lea rax, [rip+dw692]
mov rdi, [rax+rbp*8]
mov rsi, [rax+rbx*8]
call strcmp@PLT
test eax, eax
jge L_topKFrequent__sjc
L_topKFrequent__swap:
lea rax, [rip+dw692]
mov rdi, [rax+rbp*8]
mov rsi, [rax+rbx*8]
mov [rax+rbp*8], rsi
mov [rax+rbx*8], rdi
lea rax, [rip+df692]
mov ecx, [rax+rbp*4]
mov edx, [rax+rbx*4]
mov [rax+rbp*4], edx
mov [rax+rbx*4], ecx
L_topKFrequent__sjc:
inc ebp
jmp L_topKFrequent__sj
L_topKFrequent__sjd:
inc ebx
jmp L_topKFrequent__si
L_topKFrequent__sid:
mov edi, r14d
shl rdi, 3
call malloc@PLT
mov r15, rax
xor ebx, ebx
L_topKFrequent__cp:
cmp ebx, r14d
jge L_topKFrequent__cpd
lea rax, [rip+dw692]
mov rdx, [rax+rbx*8]
mov [r15+rbx*8], rdx
inc ebx
jmp L_topKFrequent__cp
L_topKFrequent__cpd:
mov rax, r15
add rsp, 8
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits
