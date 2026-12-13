.intel_syntax noprefix
# LeetCode 963. Minimum Area Rectangle II

.text
.globl minAreaFreeRect

# double minAreaFreeRect(int **points, int pointsSize, int *pointsColSize)
# 枚举直角顶点 b 和两个邻点 a、c：向量垂直且叉积非零即构成矩形，面积 = |叉积|。
minAreaFreeRect:
push rbx
push r12
push r13
push r14
push r15
sub rsp, 8
mov r12, rdi
mov r13d, esi
mov r14d, 0x7fffffff
xor ebx, ebx
L_minAreaFreeRect__lb:
cmp ebx, r13d
jge L_minAreaFreeRect__done
xor r15d, r15d
L_minAreaFreeRect__la:
cmp r15d, r13d
jge L_minAreaFreeRect__la_done
cmp r15d, ebx
je L_minAreaFreeRect__la_next
xor ecx, ecx
L_minAreaFreeRect__lc:
cmp ecx, r13d
jge L_minAreaFreeRect__lc_done
cmp ecx, ebx
je L_minAreaFreeRect__lc_next
cmp ecx, r15d
je L_minAreaFreeRect__lc_next
# b 点
mov rax, [r12 + rbx*8]
mov r8d, [rax]
mov r9d, [rax + 4]
# a 点
mov rax, [r12 + r15*8]
mov r10d, [rax]
mov r11d, [rax + 4]
# u = a - b
sub r10d, r8d
sub r11d, r9d
# c 点
mov rax, [r12 + rcx*8]
mov edx, [rax]
mov esi, [rax + 4]
sub edx, r8d
sub esi, r9d
# dot = ux*vx + uy*vy
mov eax, r10d
imul eax, edx
mov edi, r11d
imul edi, esi
add eax, edi
test eax, eax
jnz L_minAreaFreeRect__lc_next
# cross = ux*vy - uy*vx
mov eax, r10d
imul eax, esi
mov edi, r11d
imul edi, edx
sub eax, edi
test eax, eax
jz L_minAreaFreeRect__lc_next
jns L_minAreaFreeRect__abs_ok
neg eax
L_minAreaFreeRect__abs_ok:
cmp eax, r14d
jge L_minAreaFreeRect__lc_next
mov r14d, eax
L_minAreaFreeRect__lc_next:
inc ecx
jmp L_minAreaFreeRect__lc
L_minAreaFreeRect__lc_done:
L_minAreaFreeRect__la_next:
inc r15d
jmp L_minAreaFreeRect__la
L_minAreaFreeRect__la_done:
inc ebx
jmp L_minAreaFreeRect__lb
L_minAreaFreeRect__done:
cmp r14d, 0x7fffffff
je L_minAreaFreeRect__zero
cvtsi2sd xmm0, r14d
jmp L_minAreaFreeRect__out
L_minAreaFreeRect__zero:
xorpd xmm0, xmm0
L_minAreaFreeRect__out:
add rsp, 8
pop r15
pop r14
pop r13
pop r12
pop rbx
ret

.section .note.GNU-stack,"",@progbits
