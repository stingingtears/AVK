"f_and":
        movzx   eax, dil
        ret
"f_or":
        mov     eax, edi
        or      eax, 1
        ret
"f_shl":
        lea     eax, [0+rdi*8]
        ret
"f_sar":
        mov     eax, edi
        sar     eax, 3
        ret
"f_shr":
        mov     eax, edi
        shr     eax, 3
        ret
"f_xor":
        mov     eax, edi
        shr     eax, 16
        xor     eax, edi
        ret
"f_and12":
        mov     eax, edi
        and     eax, 4095
        ret
"f_shl8":
        mov     eax, edi
        sal     eax, 8
        ret
"f_shlv":
        mov     eax, edi
        mov     ecx, esi
        sal     eax, cl
        ret
"d7":
        movsxd  rax, edi
        imul    rax, rax, -1840700269
        shr     rax, 32
        add     eax, edi
        sar     edi, 31
        sar     eax, 2
        sub     eax, edi
        ret
"m7":
        movsxd  rax, edi
        mov     edx, edi
        imul    rax, rax, -1840700269
        sar     edx, 31
        shr     rax, 32
        add     eax, edi
        sar     eax, 2
        sub     eax, edx
        lea     edx, [0+rax*8]
        sub     edx, eax
        mov     eax, edi
        sub     eax, edx
        ret
"dv":
        mov     eax, edi
        cdq
        idiv    esi
        ret
"mv":
        mov     eax, edi
        cdq
        idiv    esi
        mov     eax, edx
        ret
"swap3_xor":
        mov     eax, DWORD PTR [rdi]
        mov     r8d, DWORD PTR [rsi]
        mov     ecx, DWORD PTR [rdx]
        mov     DWORD PTR [rdi], r8d
        mov     DWORD PTR [rsi], ecx
        mov     DWORD PTR [rdx], eax
        ret
"swap3_add":
        mov     eax, DWORD PTR [rdi]
        mov     r8d, DWORD PTR [rsi]
        mov     ecx, DWORD PTR [rdx]
        mov     DWORD PTR [rdi], r8d
        mov     DWORD PTR [rsi], ecx
        mov     DWORD PTR [rdx], eax
        ret
"swap3_tmp":
        mov     eax, DWORD PTR [rdi]
        mov     r8d, DWORD PTR [rsi]
        mov     ecx, DWORD PTR [rdx]
        mov     DWORD PTR [rdi], r8d
        mov     DWORD PTR [rsi], ecx
        mov     DWORD PTR [rdx], eax
        ret
