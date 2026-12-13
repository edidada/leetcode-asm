.intel_syntax noprefix
# LeetCode 880. Decoded String at Index

.bss
.balign 8
res880: .zero 2
.text
.globl decodeAtIndex

# char *decodeAtIndex(char *s, int k)
decodeAtIndex:
mov r10d, esi  # k（1 起）
# 第一趟：按 k 饱和计算展开长度
xor r8, r8  # size
xor r9d, r9d  # i
L_decodeAtIndex__l1:
movzx eax, byte ptr [rdi + r9]
test al, al
jz L_decodeAtIndex__p2
cmp al, '0'
jb L_decodeAtIndex__let1
cmp al, '9'
ja L_decodeAtIndex__let1
movzx ecx, al
sub ecx, '0'
imul r8, rcx
mov rcx, 4000000000000000000
cmp r8, rcx
jbe L_decodeAtIndex__n1
mov r8, rcx
L_decodeAtIndex__n1:
inc r9
jmp L_decodeAtIndex__l1
L_decodeAtIndex__let1:
inc r8
inc r9
jmp L_decodeAtIndex__l1
L_decodeAtIndex__p2:
dec r9  # 最后一个字符下标
L_decodeAtIndex__l2:
test r9, r9
js L_decodeAtIndex__none
movzx eax, byte ptr [rdi + r9]
cmp al, '0'
jb L_decodeAtIndex__letter
cmp al, '9'
ja L_decodeAtIndex__letter
# 数字：size /= d，k = (k-1) % size + 1
movzx ecx, al
sub ecx, '0'
mov rax, r8
xor edx, edx
div rcx
mov r8, rax
test r8, r8
jnz L_decodeAtIndex__sk
mov r8, 1
L_decodeAtIndex__sk:
mov rax, r10
dec rax
xor edx, edx
div r8
mov r10, rdx
inc r10
dec r9
jmp L_decodeAtIndex__l2
L_decodeAtIndex__letter:
cmp r10, r8
jne L_decodeAtIndex__nol
mov [rip+res880], al
mov byte ptr [rip+res880+1], 0
lea rax, [rip+res880]
ret
L_decodeAtIndex__nol:
dec r8
dec r9
jmp L_decodeAtIndex__l2
L_decodeAtIndex__none:
mov byte ptr [rip+res880], 0
lea rax, [rip+res880]
ret

.section .note.GNU-stack,"",@progbits

