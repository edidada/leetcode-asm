.intel_syntax noprefix
# LeetCode 972. Equal Rational Numbers

.text
.globl isRationalEqual

# double parse972(const char *s) -> xmm0
parse972:
xor eax, eax  # i
xorpd xmm0, xmm0  # ipart
# 整数部分
L_parse972__ip:
movzx ecx, byte ptr [rdi + rax]
cmp cl, '0'
jb L_parse972__dot
cmp cl, '9'
ja L_parse972__dot
mulsd xmm0, [rip+ten972]
sub ecx, '0'
cvtsi2sd xmm1, ecx
addsd xmm0, xmm1
inc eax
jmp L_parse972__ip
L_parse972__dot:
xorpd xmm2, xmm2  # frac
xor r8d, r8d  # p
cmp cl, '.'
jne L_parse972__paren
inc eax
L_parse972__fr:
movzx ecx, byte ptr [rdi + rax]
cmp cl, '0'
jb L_parse972__paren
cmp cl, '9'
ja L_parse972__paren
mulsd xmm2, [rip+ten972]
sub ecx, '0'
cvtsi2sd xmm1, ecx
addsd xmm2, xmm1
inc r8d
inc eax
jmp L_parse972__fr
L_parse972__paren:
# 10^p
movsd xmm3, [rip+one972]
L_parse972__pk:
test r8d, r8d
jz L_parse972__pked
mulsd xmm3, [rip+ten972]
dec r8d
jmp L_parse972__pk
L_parse972__pked:
divsd xmm2, xmm3  # frac / 10^p
addsd xmm0, xmm2
movzx ecx, byte ptr [rdi + rax]
cmp cl, '('
jne L_parse972__out
inc eax
xorpd xmm4, xmm4  # rep
xor r9d, r9d  # r
L_parse972__rp:
movzx ecx, byte ptr [rdi + rax]
cmp cl, '0'
jb L_parse972__rped
cmp cl, '9'
ja L_parse972__rped
mulsd xmm4, [rip+ten972]
sub ecx, '0'
cvtsi2sd xmm1, ecx
addsd xmm4, xmm1
inc r9d
inc eax
jmp L_parse972__rp
L_parse972__rped:
# 10^r
movsd xmm5, [rip+one972]
L_parse972__rk:
test r9d, r9d
jz L_parse972__rked
mulsd xmm5, [rip+ten972]
dec r9d
jmp L_parse972__rk
L_parse972__rked:
subsd xmm5, [rip+one972]  # 10^r - 1
mulsd xmm5, xmm3  # 10^p * (10^r - 1)
divsd xmm4, xmm5
addsd xmm0, xmm4
L_parse972__out:
ret

# bool isRationalEqual(char *s, char *t)
isRationalEqual:
push rbx
sub rsp, 16
mov rbx, rsi
call parse972
movsd [rsp], xmm0
mov rdi, rbx
call parse972
movsd xmm1, [rsp]
subsd xmm1, xmm0
andpd xmm1, [rip+abs972]
comisd xmm1, [rip+eps972]
setbe al
movzx eax, al
add rsp, 16
pop rbx
ret

.section .rodata
.balign 8
ten972: .quad 0x4024000000000000
one972: .quad 0x3FF0000000000000
eps972: .quad 0x3E112E0BE826D695
.balign 16
abs972: .quad 0x7FFFFFFFFFFFFFFF, 0x7FFFFFFFFFFFFFFF

.section .note.GNU-stack,"",@progbits

