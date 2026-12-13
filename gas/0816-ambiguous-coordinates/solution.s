.intel_syntax noprefix
# LeetCode 816. Ambiguous Coordinates

.bss
.balign 8
out816: .zero 32768
.balign 8
c816: .zero 4
.balign 8
bA816: .zero 384
.balign 8
bB816: .zero 384
.section .rodata
fmt816:
  .ascii "(%s, %s)"
  .byte 0
.text
.globl ambiguousCoordinates
.extern malloc
.extern sprintf
.extern strlen

# char **ambiguousCoordinates(char *s, int *returnSize)
ambiguousCoordinates:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 40
mov r12, rdi  # s
mov r13, rsi  # returnSize
lea rbx, [r12+1]  # 数字串起点
mov rdi, r12
call strlen@PLT
sub eax, 2
mov r14d, eax  # L
mov dword ptr [rip+c816], 0
mov r15d, 1
L_ambiguousCoordinates__split:
cmp r15d, r14d
jge L_ambiguousCoordinates__sdone
mov rdi, rbx
mov esi, r15d
lea rdx, [rip+bA816]
lea rcx, [rsp]
call mkforms816
lea rdi, [rbx + r15]
mov esi, r14d
sub esi, r15d
lea rdx, [rip+bB816]
lea rcx, [rsp+8]
call mkforms816
mov dword ptr [rsp+16], 0
L_ambiguousCoordinates__al:
mov eax, [rsp+16]
cmp eax, [rsp]
jge L_ambiguousCoordinates__snext
mov dword ptr [rsp+24], 0
L_ambiguousCoordinates__bl:
mov eax, [rsp+24]
cmp eax, [rsp+8]
jge L_ambiguousCoordinates__anext
mov edi, 32
call malloc@PLT
mov [rsp+32], rax
mov rdi, rax
lea rsi, [rip+fmt816]
mov eax, [rsp+16]
shl eax, 4
lea rdx, [rip+bA816]
add rdx, rax
mov eax, [rsp+24]
shl eax, 4
lea rcx, [rip+bB816]
add rcx, rax
xor eax, eax
call sprintf@PLT
mov rax, [rsp+32]
mov ecx, [rip+c816]
lea rdx, [rip+out816]
mov [rdx + rcx*8], rax
inc dword ptr [rip+c816]
inc dword ptr [rsp+24]
jmp L_ambiguousCoordinates__bl
L_ambiguousCoordinates__anext:
inc dword ptr [rsp+16]
jmp L_ambiguousCoordinates__al
L_ambiguousCoordinates__snext:
inc r15d
jmp L_ambiguousCoordinates__split
L_ambiguousCoordinates__sdone:
mov eax, [rip+c816]
mov [r13], eax
mov edi, eax
shl rdi, 3
call malloc@PLT
mov rbx, rax
xor ecx, ecx
lea rdx, [rip+out816]
L_ambiguousCoordinates__cpl:
cmp ecx, [rip+c816]
jge L_ambiguousCoordinates__cpd
mov r8, [rdx + rcx*8]
mov [rbx + rcx*8], r8
inc ecx
jmp L_ambiguousCoordinates__cpl
L_ambiguousCoordinates__cpd:
mov rax, rbx
add rsp, 40
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

# mkforms816(src, L, dst, cntptr)：把 src 的合法表示写入 dst（每项 16 字节）
mkforms816:
push rbx
push rbp
push r12
push r13
sub rsp, 8
mov rbx, rdi
mov ebp, esi
mov r12, rdx
mov r13, rcx
mov dword ptr [r13], 0
cmp ebp, 1
je L_mkforms816__nopoint
cmp byte ptr [rbx], '0'
je L_mkforms816__pt
L_mkforms816__nopoint:
xor ecx, ecx
L_mkforms816__np1:
cmp ecx, ebp
jge L_mkforms816__np2
mov al, [rbx+rcx]
mov [r12+rcx], al
inc ecx
jmp L_mkforms816__np1
L_mkforms816__np2:
mov byte ptr [r12+rbp], 0
inc dword ptr [r13]
add r12, 16
L_mkforms816__pt:
cmp ebp, 2
jl L_mkforms816__fdone
mov r8d, 1
lea r9d, [rbp+1]
L_mkforms816__kl:
cmp r8d, ebp
jge L_mkforms816__fdone
cmp byte ptr [rbx+rbp-1], '0'
je L_mkforms816__knext
cmp r8d, 1
je L_mkforms816__ok
cmp byte ptr [rbx], '0'
je L_mkforms816__knext
L_mkforms816__ok:
xor ecx, ecx
L_mkforms816__b1:
cmp ecx, r8d
jge L_mkforms816__b2
mov al, [rbx+rcx]
mov [r12+rcx], al
inc ecx
jmp L_mkforms816__b1
L_mkforms816__b2:
mov byte ptr [r12+rcx], '.'
inc ecx
L_mkforms816__b3:
cmp ecx, r9d
jge L_mkforms816__b4
lea edx, [rcx-1]
mov al, [rbx+rdx]
mov [r12+rcx], al
inc ecx
jmp L_mkforms816__b3
L_mkforms816__b4:
mov byte ptr [r12+rcx], 0
inc dword ptr [r13]
add r12, 16
L_mkforms816__knext:
inc r8d
jmp L_mkforms816__kl
L_mkforms816__fdone:
add rsp, 8
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits
