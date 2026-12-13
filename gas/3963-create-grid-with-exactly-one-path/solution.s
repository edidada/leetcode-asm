.intel_syntax noprefix
# LeetCode 3963. Create Grid With Exactly One Path
# char **createGrid(int m, int n, int *returnSize)
# 构造法：让通路只在最后一列拐一次，其余格子放墙。
# m==1 或 n==1：全 '.'
# 第 0 行：j<n-1 为 '.'，j==n-1 为 '#'
# 第 1 行：j>=n-2 为 '.'，其余 '#'
# 其余行：仅 j==n-1 为 '.'
# 
# System V AMD64 ABI: rdi = m, esi = n, rdx = returnSize

.extern malloc


# %define RMAX 1024

.bss
.balign 8
.balign 8
cg_rows: .zero 8192

.text
.globl createGrid
createGrid:
push    rbx
push    rbp
push    r12
push    r13
push    r14
push    r15
sub     rsp, 8

mov     r12d, edi  # m
mov     r13d, esi  # n
mov     r14, rdx  # returnSize
lea     r15, [rip+cg_rows]
mov     [r14], r12d
xor     ebp, ebp  # i
L_createGrid__loop:
cmp     ebp, r12d
jge     L_createGrid__done
mov     edi, r13d
inc     edi  # n + 1
call malloc@PLT
movsxd  rdx, ebp
mov     [r15 + rdx*8], rax
mov     r8, rax
xor     ecx, ecx  # j
L_createGrid__fill:
cmp     ecx, r13d
jge     L_createGrid__fend
mov     r9b, '.'
cmp     r12d, 1
je      L_createGrid__store
cmp     r13d, 1
je      L_createGrid__store
test    ebp, ebp
jz      L_createGrid__row0
cmp     ebp, 1
je      L_createGrid__row1
mov     edi, r13d
dec     edi
cmp     ecx, edi
jne     L_createGrid__hash
jmp     L_createGrid__store
L_createGrid__row0:
mov     edi, r13d
dec     edi
cmp     ecx, edi
je      L_createGrid__hash
jmp     L_createGrid__store
L_createGrid__row1:
mov     edi, r13d
sub     edi, 2
cmp     ecx, edi
jge     L_createGrid__store
L_createGrid__hash:
mov     r9b, '#'
L_createGrid__store:
mov     [r8 + rcx], r9b
inc     ecx
jmp     L_createGrid__fill
L_createGrid__fend:
movsxd  rdx, r13d
mov     byte ptr [r8 + rdx], 0
inc     ebp
jmp     L_createGrid__loop
L_createGrid__done:
lea     rax, [rip+cg_rows]
add     rsp, 8
pop     r15
pop     r14
pop     r13
pop     r12
pop     rbp
pop     rbx
ret

.section .note.GNU-stack,"",@progbits
