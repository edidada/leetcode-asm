.intel_syntax noprefix
# LeetCode 1092. Shortest Common Supersequence
# char* shortestCommonSupersequence(char* str1, char* str2)
# 
# 先求后缀 LCS 表 dp[i][j] = LCS(s1[i:], s2[j:])，从后往前填；
# 再从头重建：字符相同则同时输出、同时前进；否则比较 dp[i+1][j] 与 dp[i][j+1]，
# 走 LCS 更大的那边，把落单字符先输出；最后补齐剩余部分。

.extern malloc

.bss
.balign 4
.balign 8
sc_dp: .zero 4024016
.balign 8
sc_buf: .zero 4096

.text
.globl shortestCommonSupersequence
shortestCommonSupersequence:
push    rbx
push    rbp
push    r12
push    r13
push    r14
push    r15
sub     rsp, 8

mov     rbx, rdi
mov     r12, rsi
xor     ecx, ecx
L_shortestCommonSupersequence__l1:
cmp     byte ptr [rbx + rcx], 0
je      L_shortestCommonSupersequence__l1d
inc     ecx
jmp     L_shortestCommonSupersequence__l1
L_shortestCommonSupersequence__l1d:
mov     r13d, ecx
xor     ecx, ecx
L_shortestCommonSupersequence__l2:
cmp     byte ptr [r12 + rcx], 0
je      L_shortestCommonSupersequence__l2d
inc     ecx
jmp     L_shortestCommonSupersequence__l2
L_shortestCommonSupersequence__l2d:
mov     r14d, ecx

mov     ebp, r14d
inc     ebp

lea     r15, [rip+sc_dp]
movsxd  rcx, r14d
xor     eax, eax
L_shortestCommonSupersequence__c0:
cmp     rcx, 0
jl      L_shortestCommonSupersequence__c0d
mov     eax, r13d
imul    eax, ebp
add     eax, ecx
movsxd  rax, eax
mov     dword ptr [r15 + rax*4], 0
dec     rcx
jmp     L_shortestCommonSupersequence__c0
L_shortestCommonSupersequence__c0d:
xor     ecx, ecx
L_shortestCommonSupersequence__r0:
cmp     ecx, r13d
jg      L_shortestCommonSupersequence__r0d
mov     eax, ecx
imul    eax, ebp
add     eax, r14d
movsxd  rax, eax
mov     dword ptr [r15 + rax*4], 0
inc     ecx
jmp     L_shortestCommonSupersequence__r0
L_shortestCommonSupersequence__r0d:
mov     r8d, r13d
dec     r8d
L_shortestCommonSupersequence__i:
test    r8d, r8d
js      L_shortestCommonSupersequence__id
mov     r9d, r14d
dec     r9d
L_shortestCommonSupersequence__j:
test    r9d, r9d
js      L_shortestCommonSupersequence__jd
movsxd  rax, r8d
movzx   ecx, byte ptr [rbx + rax]
movsxd  rax, r9d
movzx   eax, byte ptr [r12 + rax]
cmp     ecx, eax
jne     L_shortestCommonSupersequence__ne
lea     eax, [r8d + 1]
imul    eax, ebp
add     eax, r9d
inc     eax
movsxd  rax, eax
mov     edx, [r15 + rax*4]
inc     edx
jmp     L_shortestCommonSupersequence__st
L_shortestCommonSupersequence__ne:
lea     eax, [r8d + 1]
imul    eax, ebp
add     eax, r9d
movsxd  rax, eax
mov     edx, [r15 + rax*4]
mov     eax, r8d
imul    eax, ebp
add     eax, r9d
inc     eax
movsxd  rax, eax
mov     eax, [r15 + rax*4]
cmp     eax, edx
jle     L_shortestCommonSupersequence__st
mov     edx, eax
L_shortestCommonSupersequence__st:
mov     eax, r8d
imul    eax, ebp
add     eax, r9d
movsxd  rax, eax
mov     [r15 + rax*4], edx
dec     r9d
jmp     L_shortestCommonSupersequence__j
L_shortestCommonSupersequence__jd:
dec     r8d
jmp     L_shortestCommonSupersequence__i
L_shortestCommonSupersequence__id:
xor     r8d, r8d
xor     r9d, r9d
xor     r10d, r10d
lea     r11, [rip+sc_buf]
L_shortestCommonSupersequence__rec:
cmp     r8d, r13d
jge     L_shortestCommonSupersequence__tail2
cmp     r9d, r14d
jge     L_shortestCommonSupersequence__tail1
movsxd  rax, r8d
movzx   ecx, byte ptr [rbx + rax]
movsxd  rax, r9d
movzx   eax, byte ptr [r12 + rax]
cmp     ecx, eax
jne     L_shortestCommonSupersequence__nq
movsxd  rax, r10d
mov     [r11 + rax], cl
inc     r10d
inc     r8d
inc     r9d
jmp     L_shortestCommonSupersequence__rec
L_shortestCommonSupersequence__nq:
lea     eax, [r8d + 1]
imul    eax, ebp
add     eax, r9d
movsxd  rax, eax
mov     edx, [r15 + rax*4]
mov     eax, r8d
imul    eax, ebp
add     eax, r9d
inc     eax
movsxd  rax, eax
mov     eax, [r15 + rax*4]
cmp     edx, eax
jl      L_shortestCommonSupersequence__take2
movsxd  rax, r8d
movzx   ecx, byte ptr [rbx + rax]
movsxd  rax, r10d
mov     [r11 + rax], cl
inc     r10d
inc     r8d
jmp     L_shortestCommonSupersequence__rec
L_shortestCommonSupersequence__take2:
movsxd  rax, r9d
movzx   ecx, byte ptr [r12 + rax]
movsxd  rax, r10d
mov     [r11 + rax], cl
inc     r10d
inc     r9d
jmp     L_shortestCommonSupersequence__rec
L_shortestCommonSupersequence__tail1:
cmp     r8d, r13d
jge     L_shortestCommonSupersequence__emit
movsxd  rax, r8d
movzx   ecx, byte ptr [rbx + rax]
movsxd  rax, r10d
mov     [r11 + rax], cl
inc     r10d
inc     r8d
jmp     L_shortestCommonSupersequence__tail1
L_shortestCommonSupersequence__tail2:
cmp     r9d, r14d
jge     L_shortestCommonSupersequence__emit
movsxd  rax, r9d
movzx   ecx, byte ptr [r12 + rax]
movsxd  rax, r10d
mov     [r11 + rax], cl
inc     r10d
inc     r9d
jmp     L_shortestCommonSupersequence__tail2
L_shortestCommonSupersequence__emit:
mov     [rsp + 0], r10d
movsxd  rdi, r10d
inc     rdi
call malloc@PLT
mov     r10d, [rsp + 0]
mov     rbx, rax
xor     ecx, ecx
lea     rsi, [rip+sc_buf]
L_shortestCommonSupersequence__cp:
cmp     ecx, r10d
jge     L_shortestCommonSupersequence__cpd
movsxd  rax, ecx
mov     dl, [rsi + rax]
mov     [rbx + rax], dl
inc     ecx
jmp     L_shortestCommonSupersequence__cp
L_shortestCommonSupersequence__cpd:
movsxd  rax, r10d
mov     byte ptr [rbx + rax], 0
mov     rax, rbx
add     rsp, 8
pop     r15
pop     r14
pop     r13
pop     r12
pop     rbp
pop     rbx
ret

.section .note.GNU-stack,"",@progbits
