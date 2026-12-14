.intel_syntax noprefix
# LeetCode 470. Implement Rand10() Using Rand7()

.text
.globl rand10
.extern rand7

# 两次 rand7 组成 1..49，丢弃 41..49，余下取模 10
rand10:
push rbx
L_rand10__l:
call rand7@PLT
mov ecx, eax
dec ecx
imul ecx, 7
mov ebx, ecx
call rand7@PLT
movsxd rdx, ebx
movsxd rax, eax
add rax, rdx
cmp rax, 40
jg L_rand10__l
xor edx, edx
mov rcx, 10
div rcx
mov eax, edx
inc eax
pop rbx
ret

.section .note.GNU-stack,"",@progbits
