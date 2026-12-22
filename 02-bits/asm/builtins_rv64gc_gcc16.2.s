bi_popcount32:
        slli    a0,a0,32
        addi    sp,sp,-16
        srli    a0,a0,32
        sd      ra,8(sp)
        call    __popcountdi2@plt
        ld      ra,8(sp)
        sext.w  a0,a0
        addi    sp,sp,16
        jr      ra
bi_parity32:
        slli    a0,a0,32
        addi    sp,sp,-16
        srli    a0,a0,32
        sd      ra,8(sp)
        call    __paritydi2@plt
        ld      ra,8(sp)
        sext.w  a0,a0
        addi    sp,sp,16
        jr      ra
bi_clz32:
        slli    a0,a0,32
        addi    sp,sp,-16
        srli    a0,a0,32
        sd      ra,8(sp)
        call    __clzdi2@plt
        ld      ra,8(sp)
        addiw   a0,a0,-32
        addi    sp,sp,16
        jr      ra
bi_ctz32:
        slli    a0,a0,32
        addi    sp,sp,-16
        srli    a0,a0,32
        sd      ra,8(sp)
        call    __ctzdi2@plt
        ld      ra,8(sp)
        sext.w  a0,a0
        addi    sp,sp,16
        jr      ra
bi_bswap32:
        addi    sp,sp,-16
        sd      ra,8(sp)
        call    __bswapsi2@plt
        ld      ra,8(sp)
        sext.w  a0,a0
        addi    sp,sp,16
        jr      ra
bi_clzll:
        addi    sp,sp,-16
        sd      ra,8(sp)
        call    __clzdi2@plt
        ld      ra,8(sp)
        sext.w  a0,a0
        addi    sp,sp,16
        jr      ra
