"max2":
        cmp     esi, edi
        mov     eax, edi
        cmovge  eax, esi
        ret
"max3":
        cmp     edi, edx
        mov     eax, esi
        cmovl   edi, edx
        cmp     edi, esi
        cmovge  eax, edi
        ret
"sum":
        test    rsi, rsi
        jle     .L7
        lea     rdx, [rdi+rsi*8]
        xor     eax, eax
.L6:
        add     rax, QWORD PTR [rdi]
        add     rdi, 8
        cmp     rdi, rdx
        jne     .L6
        ret
.L7:
        xor     eax, eax
        ret
"f":
        test    rdi, rdi
        jle     .L12
        xor     eax, eax
        xor     edx, edx
.L11:
        mov     rcx, rax
        imul    rcx, rax
        add     rax, 1
        add     rdx, rcx
        cmp     rdi, rax
        jne     .L11
        mov     rax, rdx
        ret
.L12:
        xor     edx, edx
        mov     rax, rdx
        ret
