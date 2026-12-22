bswap32:
        srliw   a4,a0,24
        slliw   a5,a0,24
        or      a5,a5,a4
        slliw   a3,a0,8
        li      a2,16711680
        li      a4,65536
        and     a3,a3,a2
        addi    a4,a4,-256
        srliw   a0,a0,8
        or      a5,a5,a3
        and     a0,a0,a4
        or      a0,a5,a0
        ret
is_pow2:
        addi    a5,a0,-1
        and     a5,a5,a0
        seqz    a5,a5
        snez    a0,a0
        and     a0,a5,a0
        ret
parity32:
        srliw   a5,a0,16
        xor     a5,a5,a0
        srliw   a0,a5,8
        xor     a0,a0,a5
        srliw   a5,a0,4
        xor     a5,a5,a0
        li      a0,28672
        andi    a5,a5,15
        addiw   a0,a0,-1642
        srlw    a0,a0,a5
        andi    a0,a0,1
        ret
popcount32:
        li      a4,1431654400
        srliw   a5,a0,1
        addi    a4,a4,1365
        and     a5,a5,a4
        subw    a0,a0,a5
        li      a5,858992640
        addi    a5,a5,819
        srliw   a4,a0,2
        and     a4,a4,a5
        and     a0,a0,a5
        addw    a0,a0,a4
        srliw   a5,a0,4
        li      a4,252645376
        addw    a5,a5,a0
        addi    a4,a4,-241
        and     a5,a5,a4
        slliw   a4,a5,8
        addw    a5,a4,a5
        slliw   a0,a5,16
        addw    a0,a0,a5
        srliw   a0,a0,24
        ret
ctz32:
        negw    a5,a0
        li      a4,125612032
        and     a5,a5,a0
        addiw   a4,a4,1329
        mulw    a5,a5,a4
        lla     a4,.LANCHOR0
        srliw   a5,a5,27
        add     a5,a4,a5
        lbu     a0,0(a5)
        ret
clz32:
        srli    a3,a0,16
        seqz    a3,a3
        slliw   a3,a3,4
        sllw    a5,a0,a3
        srli    a2,a5,24
        seqz    a2,a2
        slliw   a2,a2,3
        sllw    a5,a5,a2
        srli    a4,a5,28
        seqz    a4,a4
        slliw   a4,a4,2
        sllw    a5,a5,a4
        srli    a0,a5,30
        seqz    a0,a0
        slliw   a0,a0,1
        or      a3,a3,a2
        sllw    a5,a5,a0
        or      a4,a4,a3
        not     a5,a5
        srliw   a5,a5,31
        or      a0,a0,a4
        or      a0,a5,a0
        ret
next_pow2:
        snez    a5,a0
        sub     a0,a0,a5
        srli    a5,a0,1
        or      a5,a5,a0
        srli    a4,a5,2
        or      a4,a4,a5
        srli    a5,a4,4
        or      a5,a5,a4
        srli    a4,a5,8
        or      a4,a4,a5
        srli    a5,a4,16
        or      a5,a5,a4
        srli    a0,a5,32
        or      a0,a0,a5
        addi    a0,a0,1
        ret
sign_extend:
        li      a5,64
        subw    a1,a5,a1
        sll     a0,a0,a1
        sra     a0,a0,a1
        ret
sat_add32:
        li      a5,-2147483648
        add     a0,a0,a1
        xori    a5,a5,-1
        ble     a0,a5,.L11
        mv      a0,a5
.L11:
        li      a5,-2147483648
        bge     a0,a5,.L12
        mv      a0,a5
.L12:
        sext.w  a0,a0
        ret
is_pow2_branchy:
        li      a4,1
        beq     a0,zero,.L17
.L22:
        beq     a0,a4,.L23
        andi    a5,a0,1
        srli    a0,a0,1
        beq     a5,zero,.L22
.L17:
        li      a0,0
        ret
.L23:
        li      a0,1
        ret
sat_add32_branchy:
        li      a5,-2147483648
        add     a1,a0,a1
        xori    a0,a5,-1
        bgt     a1,a0,.L25
        blt     a1,a5,.L27
        sext.w  a0,a1
        ret
.L27:
        mv      a0,a5
.L25:
        ret
        .set    .LANCHOR0,. + 0
de_bruijn:
        .base64 "AAEcAh0OGAMeFhQPGREECB8bDRcVExAHGgwSBgsFCgk="
