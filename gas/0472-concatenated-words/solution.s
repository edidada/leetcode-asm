.intel_syntax noprefix
.globl findAllConcatenatedWordsInADict
.extern strlen
.extern strncmp

.bss
.balign 8
htm472: .zero 1120024
.balign 8
htn472: .zero 560012
.balign 8
hti472: .zero 560012
.balign 8
htu472: .zero 140003
.balign 8
wb472: .zero 8
.balign 8
ph472: .zero 8040
.balign 8
pw472: .zero 8040
.balign 8
dp472: .zero 1005
.balign 8
res472: .zero 80040

.text
h472:
xor rax, rax
mov rcx, 131
L_h472__l:
movzx edx, byte ptr [rdi]
test dl, dl
jz L_h472__d
imul rax, rcx
add rax, rdx
inc rdi
jmp L_h472__l
L_h472__d:
ret

ins472:
mov r8, rdi
mov r9d, esi
mov r10d, edx
mov ecx, edi
and ecx, 131071
L_ins472__pr:
lea rax, [rip+htu472]
cmp byte ptr [rax+rcx], 0
je L_ins472__put
inc ecx
and ecx, 131071
jmp L_ins472__pr
L_ins472__put:
lea rax, [rip+htu472]
mov byte ptr [rax+rcx], 1
lea rax, [rip+htm472]
mov [rax+rcx*8], r8
lea rax, [rip+htn472]
mov [rax+rcx*4], r9d
lea rax, [rip+hti472]
mov [rax+rcx*4], r10d
ret

lk472:
mov r8, rdi
mov r9d, esi
mov r10, rdx
mov ecx, edi
and ecx, 131071
L_lk472__pr:
lea rax, [rip+htu472]
cmp byte ptr [rax+rcx], 0
je L_lk472__no
lea rax, [rip+htm472]
cmp [rax+rcx*8], r8
jne L_lk472__nx
lea rax, [rip+htn472]
cmp [rax+rcx*4], r9d
jne L_lk472__nx
lea rax, [rip+hti472]
mov eax, [rax+rcx*4]
lea rdx, [rip+wb472]
mov rdx, [rdx]
mov rdx, [rdx+rax*8]
xor eax, eax
L_lk472__cm:
cmp eax, r9d
jge L_lk472__yes
movzx esi, byte ptr [r10+rax]
cmp sil, byte ptr [rdx+rax]
jne L_lk472__nx
inc eax
jmp L_lk472__cm
L_lk472__yes:
mov eax, 1
ret
L_lk472__nx:
inc ecx
and ecx, 131071
jmp L_lk472__pr
L_lk472__no:
xor eax, eax
ret

findAllConcatenatedWordsInADict:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 40
mov r12, rdi
mov r13d, esi
mov r14, rdx
lea rax, [rip+wb472]
mov [rax], r12
lea rdi, [rip+htu472]
mov rcx, 140003
xor eax, eax
rep stosb
xor ebx, ebx
L_findAllConcatenatedWordsInADict__ins:
cmp ebx, r13d
jge L_findAllConcatenatedWordsInADict__insd
mov rdi, [r12+rbx*8]
mov [rsp+16], rbx
call h472
mov rdi, [r12+rbx*8]
call strlen
mov esi, eax
mov rdi, [r12+rbx*8]
mov [rsp+16], rbx
mov edx, ebx
call ins472
inc ebx
jmp L_findAllConcatenatedWordsInADict__ins
L_findAllConcatenatedWordsInADict__insd:
xor ebx, ebx
xor ebp, ebp
L_findAllConcatenatedWordsInADict__outer:
cmp ebx, r13d
jge L_findAllConcatenatedWordsInADict__outerd
mov rdi, [r12+rbx*8]
call strlen
mov [rsp+8], eax
cmp eax, 2
jl L_findAllConcatenatedWordsInADict__onext
lea rax, [rip+pw472]
mov qword ptr [rax], 1
mov ecx, 1
L_findAllConcatenatedWordsInADict__pw:
cmp ecx, [rsp+8]
jg L_findAllConcatenatedWordsInADict__pwd
lea rax, [rip+pw472]
mov rdx, [rax+rcx*8-8]
imul rdx, rdx, 131
mov [rax+rcx*8], rdx
inc ecx
jmp L_findAllConcatenatedWordsInADict__pw
L_findAllConcatenatedWordsInADict__pwd:
lea rax, [rip+ph472]
mov qword ptr [rax], 0
mov rdx, [r12+rbx*8]
mov ecx, 0
L_findAllConcatenatedWordsInADict__ph:
cmp ecx, [rsp+8]
jge L_findAllConcatenatedWordsInADict__phd
lea rax, [rip+ph472]
mov r8, [rax+rcx*8]
imul r8, r8, 131
movzx r9d, byte ptr [rdx+rcx]
add r8, r9
mov [rax+rcx*8+8], r8
inc ecx
jmp L_findAllConcatenatedWordsInADict__ph
L_findAllConcatenatedWordsInADict__phd:
lea rax, [rip+dp472]
mov ecx, 1
L_findAllConcatenatedWordsInADict__clr:
cmp ecx, [rsp+8]
jg L_findAllConcatenatedWordsInADict__clrd
mov byte ptr [rax+rcx], 0
inc ecx
jmp L_findAllConcatenatedWordsInADict__clr
L_findAllConcatenatedWordsInADict__clrd:
mov byte ptr [rax], 1
mov r8d, 1
L_findAllConcatenatedWordsInADict__di:
cmp r8d, [rsp+8]
jg L_findAllConcatenatedWordsInADict__did
xor r9d, r9d
L_findAllConcatenatedWordsInADict__dj:
cmp r9d, r8d
jge L_findAllConcatenatedWordsInADict__djend
lea rax, [rip+dp472]
cmp byte ptr [rax+r9], 0
je L_findAllConcatenatedWordsInADict__djnext
test r9d, r9d
jnz L_findAllConcatenatedWordsInADict__chk
cmp r8d, [rsp+8]
je L_findAllConcatenatedWordsInADict__djnext
L_findAllConcatenatedWordsInADict__chk:
lea rax, [rip+ph472]
mov r10, [rax+r8*8]
mov r11, [rax+r9*8]
mov ecx, r8d
sub ecx, r9d
lea rax, [rip+pw472]
imul r11, [rax+rcx*8]
sub r10, r11
mov rdi, r10
mov esi, ecx
mov rdx, [r12+rbx*8]
mov [rsp+24], r8
mov [rsp+32], r9
add rdx, r9
call lk472
mov r8, [rsp+24]
mov r9, [rsp+32]
test eax, eax
jz L_findAllConcatenatedWordsInADict__djnext
lea rax, [rip+dp472]
mov byte ptr [rax+r8], 1
inc r8d
jmp L_findAllConcatenatedWordsInADict__di
L_findAllConcatenatedWordsInADict__djnext:
inc r9d
jmp L_findAllConcatenatedWordsInADict__dj
L_findAllConcatenatedWordsInADict__djend:
inc r8d
jmp L_findAllConcatenatedWordsInADict__di
L_findAllConcatenatedWordsInADict__did:
lea rax, [rip+dp472]
mov ecx, [rsp+8]
cmp byte ptr [rax+rcx], 0
je L_findAllConcatenatedWordsInADict__onext
lea rax, [rip+res472]
mov rdx, [r12+rbx*8]
mov [rax+rbp*8], rdx
inc ebp
L_findAllConcatenatedWordsInADict__onext:
inc ebx
jmp L_findAllConcatenatedWordsInADict__outer
L_findAllConcatenatedWordsInADict__outerd:
mov [r14], ebp
lea rax, [rip+res472]
add rsp, 40
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits
