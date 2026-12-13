.intel_syntax noprefix
# LeetCode 688. Knight Probability in Chessboard

.bss
.balign 8
cur688: .zero 5000
.balign 8
nxt688: .zero 5000
.section .rodata
moves688: .long 1, 2, 2, 1, 2, -1, 1, -2, -1, -2, -2, -1, -2, 1, -1, 2
.text
.globl knightProbability

# double knightProbability(int n, int k, int row, int column)
# 概率 DP：cur[r*25+c] 表示当前步落在 (r,c) 的概率，每步把 p/8 累加到 8 个合法落点。
knightProbability:
push rbx
push r12
push r13
push r14
push r15
mov r12d, edi
mov r13d, esi
lea r14, [rip+cur688]
lea r15, [rip+nxt688]
xor r8d, r8d
L_knightProbability__clr:
cmp r8d, 625
jge L_knightProbability__clrd
mov qword ptr [r14 + r8*8], 0
mov qword ptr [r15 + r8*8], 0
inc r8d
jmp L_knightProbability__clr
L_knightProbability__clrd:
movsxd rbx, edx
imul rbx, 25
movsxd rax, ecx
add rbx, rax
mov rax, 0x3FF0000000000000
mov [r14 + rbx*8], rax
L_knightProbability__steps:
test r13d, r13d
jz L_knightProbability__sum
xor r8d, r8d
L_knightProbability__z:
cmp r8d, 625
jge L_knightProbability__zd
mov qword ptr [r15 + r8*8], 0
inc r8d
jmp L_knightProbability__z
L_knightProbability__zd:
xor r8d, r8d
L_knightProbability__sr:
cmp r8d, r12d
jge L_knightProbability__srd
xor r9d, r9d
L_knightProbability__sc:
cmp r9d, r12d
jge L_knightProbability__scd
mov rcx, r8
imul rcx, 25
add rcx, r9
movsd xmm0, [r14 + rcx*8]
xorpd xmm1, xmm1
ucomisd xmm0, xmm1
jbe L_knightProbability__scn
mov rax, 0x3FC0000000000000
movq xmm1, rax
mulsd xmm0, xmm1
lea r10, [rip+moves688]
xor r11d, r11d
L_knightProbability__mv:
cmp r11d, 8
jge L_knightProbability__mvd
mov eax, r8d
add eax, [r10 + r11*8]
cmp eax, 0
jl L_knightProbability__mvn
cmp eax, r12d
jge L_knightProbability__mvn
mov edx, r9d
add edx, [r10 + r11*8 + 4]
cmp edx, 0
jl L_knightProbability__mvn
cmp edx, r12d
jge L_knightProbability__mvn
imul eax, eax, 25
add eax, edx
movsd xmm2, [r15 + rax*8]
addsd xmm2, xmm0
movsd [r15 + rax*8], xmm2
L_knightProbability__mvn:
inc r11d
jmp L_knightProbability__mv
L_knightProbability__mvd:
L_knightProbability__scn:
inc r9d
jmp L_knightProbability__sc
L_knightProbability__scd:
inc r8d
jmp L_knightProbability__sr
L_knightProbability__srd:
mov rax, r14
mov r14, r15
mov r15, rax
dec r13d
jmp L_knightProbability__steps
L_knightProbability__sum:
xorpd xmm0, xmm0
xor r8d, r8d
L_knightProbability__s1:
cmp r8d, r12d
jge L_knightProbability__s1d
xor r9d, r9d
L_knightProbability__s2:
cmp r9d, r12d
jge L_knightProbability__s2d
mov rcx, r8
imul rcx, 25
add rcx, r9
addsd xmm0, [r14 + rcx*8]
inc r9d
jmp L_knightProbability__s2
L_knightProbability__s2d:
inc r8d
jmp L_knightProbability__s1
L_knightProbability__s1d:
pop r15
pop r14
pop r13
pop r12
pop rbx
ret

.section .note.GNU-stack,"",@progbits
