.intel_syntax noprefix
.globl getMaxRepetitions

.bss
.balign 8
nxt466: .zero 420
.balign 8
add466: .zero 420
.balign 8
seen466: .zero 420
.balign 8
wrp466: .zero 840

.text
getMaxRepetitions:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 56
mov r12, rdi
mov r13d, esi
mov r14, rdx
mov r15d, ecx
mov [rsp+48], ecx
xor ecx, ecx
L_getMaxRepetitions__len1:
cmp byte ptr [r12+rcx], 0
je L_getMaxRepetitions__len1d
inc ecx
jmp L_getMaxRepetitions__len1
L_getMaxRepetitions__len1d:
mov [rsp], ecx
xor ecx, ecx
L_getMaxRepetitions__len2:
cmp byte ptr [r14+rcx], 0
je L_getMaxRepetitions__len2d
inc ecx
jmp L_getMaxRepetitions__len2
L_getMaxRepetitions__len2d:
mov [rsp+8], ecx
xor ebx, ebx
L_getMaxRepetitions__pre:
cmp ebx, [rsp+8]
jge L_getMaxRepetitions__pred
mov ecx, ebx
xor r8d, r8d
xor r9d, r9d
L_getMaxRepetitions__scan:
cmp r9d, [rsp]
jge L_getMaxRepetitions__scand
movzx eax, byte ptr [r12+r9]
movzx edx, byte ptr [r14+rcx]
cmp eax, edx
jne L_getMaxRepetitions__sn
inc ecx
cmp ecx, [rsp+8]
jl L_getMaxRepetitions__sn
xor ecx, ecx
inc r8d
L_getMaxRepetitions__sn:
inc r9d
jmp L_getMaxRepetitions__scan
L_getMaxRepetitions__scand:
lea r10, [rip+nxt466]
mov [r10+rbx*4], ecx
lea r11, [rip+add466]
mov [r11+rbx*4], r8d
inc ebx
jmp L_getMaxRepetitions__pre
L_getMaxRepetitions__pred:
lea r10, [rip+seen466]
xor eax, eax
L_getMaxRepetitions__clr:
cmp eax, [rsp+8]
jge L_getMaxRepetitions__clrd
mov dword ptr [r10+rax*4], 0
inc eax
jmp L_getMaxRepetitions__clr
L_getMaxRepetitions__clrd:
xor ebx, ebx
xor r15d, r15d
xor ebp, ebp
mov dword ptr [rsp+16], 0
L_getMaxRepetitions__loop:
cmp ebx, r13d
jge L_getMaxRepetitions__loopd
lea r10, [rip+seen466]
lea r11, [rip+wrp466]
mov eax, [r10+r15*4]
test eax, eax
jnz L_getMaxRepetitions__cyc
lea eax, [rbx+1]
mov [r10+r15*4], eax
mov [r11+r15*8], rbp
lea rax, [rip+add466]
mov ecx, [rax+r15*4]
add rbp, rcx
lea rax, [rip+nxt466]
mov r15d, [rax+r15*4]
inc ebx
jmp L_getMaxRepetitions__loop
L_getMaxRepetitions__cyc:
cmp dword ptr [rsp+16], 0
jne L_getMaxRepetitions__step
mov dword ptr [rsp+16], 1
dec eax
mov ecx, ebx
sub ecx, eax
mov [rsp+24], ecx
mov rax, [r11+r15*8]
mov rdx, rbp
sub rdx, rax
mov [rsp+32], rdx
mov eax, r13d
sub eax, ebx
xor edx, edx
div ecx
mov [rsp+40], eax
mov rcx, [rsp+32]
imul rcx, rax
add rbp, rcx
mov eax, [rsp+40]
mov ecx, [rsp+24]
imul eax, ecx
add ebx, eax
L_getMaxRepetitions__step:
cmp ebx, r13d
jge L_getMaxRepetitions__loopd
lea rax, [rip+add466]
mov ecx, [rax+r15*4]
add rbp, rcx
lea rax, [rip+nxt466]
mov r15d, [rax+r15*4]
inc ebx
jmp L_getMaxRepetitions__loop
L_getMaxRepetitions__loopd:
mov rax, rbp
xor edx, edx
mov ecx, [rsp+48]
test ecx, ecx
jz L_getMaxRepetitions__zero
div rcx
jmp L_getMaxRepetitions__out
L_getMaxRepetitions__zero:    xor eax, eax
L_getMaxRepetitions__out:
add rsp, 56
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits
