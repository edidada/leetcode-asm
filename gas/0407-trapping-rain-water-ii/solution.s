.intel_syntax noprefix
.globl trapRainWater

.bss
.balign 8
lv407: .zero 160020

.text
trapRainWater:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 40
mov r12, rdi
mov r13d, esi
mov r15d, [rdx]
mov eax, r13d
imul eax, r15d
mov [rsp+8], eax
xor ebx, ebx
L_trapRainWater__init:
cmp ebx, [rsp+8]
jge L_trapRainWater__initd
mov eax, ebx
xor edx, edx
div r15d
mov r8d, edx
mov r9d, eax
mov ecx, 1000000000
test r9d, r9d
jz L_trapRainWater__bnd
mov ecx, r13d
dec ecx
cmp r9d, ecx
je L_trapRainWater__bnd
test r8d, r8d
jz L_trapRainWater__bnd
mov ecx, r15d
dec ecx
cmp r8d, ecx
je L_trapRainWater__bnd
mov ecx, 1000000000
jmp L_trapRainWater__st
L_trapRainWater__bnd:
mov rdx, [r12+r9*8]
mov ecx, [rdx+r8*4]
L_trapRainWater__st:
lea rax, [rip+lv407]
mov [rax+rbx*4], ecx
inc ebx
jmp L_trapRainWater__init
L_trapRainWater__initd:
L_trapRainWater__loop:
mov dword ptr [rsp+16], 0
xor ebx, ebx
L_trapRainWater__sweep:
cmp ebx, [rsp+8]
jge L_trapRainWater__sweepd
mov eax, ebx
xor edx, edx
div r15d
mov r8d, edx
mov r9d, eax
test r9d, r9d
jz L_trapRainWater__snext
mov ecx, r13d
dec ecx
cmp r9d, ecx
je L_trapRainWater__snext
test r8d, r8d
jz L_trapRainWater__snext
mov ecx, r15d
dec ecx
cmp r8d, ecx
je L_trapRainWater__snext
lea r10, [rip+lv407]
mov r11d, ebx
sub r11d, r15d
mov eax, [r10+r11*4]
mov r11d, ebx
add r11d, r15d
mov ecx, [r10+r11*4]
cmp eax, ecx
jle L_trapRainWater__m1
mov eax, ecx
L_trapRainWater__m1:
mov r11d, ebx
dec r11d
mov ecx, [r10+r11*4]
cmp eax, ecx
jle L_trapRainWater__m2
mov eax, ecx
L_trapRainWater__m2:
mov r11d, ebx
inc r11d
mov ecx, [r10+r11*4]
cmp eax, ecx
jle L_trapRainWater__m3
mov eax, ecx
L_trapRainWater__m3:
mov rdx, [r12+r9*8]
mov ecx, [rdx+r8*4]
cmp eax, ecx
jge L_trapRainWater__nw
mov eax, ecx
L_trapRainWater__nw:
mov ecx, [r10+rbx*4]
cmp eax, ecx
jge L_trapRainWater__snext
mov [r10+rbx*4], eax
mov dword ptr [rsp+16], 1
L_trapRainWater__snext:
inc ebx
jmp L_trapRainWater__sweep
L_trapRainWater__sweepd:
cmp dword ptr [rsp+16], 0
jne L_trapRainWater__loop
xor ebx, ebx
xor r14d, r14d
L_trapRainWater__sum:
cmp ebx, [rsp+8]
jge L_trapRainWater__sumd
mov eax, ebx
xor edx, edx
div r15d
mov r11d, edx
lea r10, [rip+lv407]
mov ecx, [r10+rbx*4]
mov rdx, [r12+rax*8]
mov eax, [rdx+r11*4]
sub ecx, eax
add r14d, ecx
inc ebx
jmp L_trapRainWater__sum
L_trapRainWater__sumd:
mov eax, r14d
add rsp, 40
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits
