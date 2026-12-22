f_and:
        movzx   eax, dil
        ret

f_or:
        mov     eax, edi
        or      eax, 1
        ret

f_shl:
        lea     eax, [8*rdi]
        ret

f_sar:
        mov     eax, edi
        sar     eax, 3
        ret

f_shr:
        mov     eax, edi
        shr     eax, 3
        ret

f_xor:
        mov     eax, edi
        shr     eax, 16
        xor     eax, edi
        ret

f_and12:
        mov     eax, edi
        and     eax, 4095
        ret

f_shl8:
        mov     eax, edi
        shl     eax, 8
        ret

f_shlv:
        mov     ecx, esi
        mov     eax, edi
        shl     eax, cl
        ret

d7:
        movsxd  rax, edi
        imul    rcx, rax, -1840700269
        shr     rcx, 32
        add     eax, ecx
        mov     ecx, eax
        shr     ecx, 31
        sar     eax, 2
        add     eax, ecx
        ret

m7:
        movsxd  rcx, edi
        imul    rax, rcx, -1840700269
        shr     rax, 32
        add     eax, ecx
        mov     edx, eax
        shr     edx, 31
        sar     eax, 2
        add     eax, edx
        lea     edx, [8*rax]
        sub     eax, edx
        add     eax, ecx
        ret

dv:
        mov     eax, edi
        cdq
        idiv    esi
        ret

mv:
        mov     eax, edi
        cdq
        idiv    esi
        mov     eax, edx
        ret

swap3_xor:
        mov     eax, dword ptr [rdi]
        mov     ecx, dword ptr [rsi]
        mov     r8d, dword ptr [rdx]
        mov     dword ptr [rdi], ecx
        mov     dword ptr [rsi], r8d
        mov     dword ptr [rdx], eax
        ret

swap3_add:
        mov     eax, dword ptr [rdi]
        mov     ecx, dword ptr [rsi]
        mov     r8d, dword ptr [rdx]
        mov     dword ptr [rdi], ecx
        mov     dword ptr [rsi], r8d
        mov     dword ptr [rdx], eax
        ret

swap3_tmp:
        mov     eax, dword ptr [rdi]
        mov     ecx, dword ptr [rsi]
        mov     r8d, dword ptr [rdx]
        mov     dword ptr [rdi], ecx
        mov     dword ptr [rsi], r8d
        mov     dword ptr [rdx], eax
        ret

