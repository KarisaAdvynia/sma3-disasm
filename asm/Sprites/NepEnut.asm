NepEnut_Init:
; sprite 0A5 init
ldr   r1,[r0]                       ; 08057ACC
asr   r1,r1,0x8                     ; 08057ACE
mov   r2,0x10                       ; 08057AD0
and   r1,r2                         ; 08057AD2
add   r0,0x72                       ; 08057AD4
strh  r1,[r0]                       ; 08057AD6
bx    lr                            ; 08057AD8
.pool                               ; 08057ADA

Sub08057ADC:
push  {r4-r7,lr}                    ; 08057ADC
mov   r7,r8                         ; 08057ADE
push  {r7}                          ; 08057AE0
add   sp,-0x10                      ; 08057AE2
mov   r1,r0                         ; 08057AE4
add   r1,0x6E                       ; 08057AE6
ldrh  r3,[r1]                       ; 08057AE8
ldrh  r2,[r0,0x36]                  ; 08057AEA
lsr   r2,r2,0x1                     ; 08057AEC
ldr   r4,=NepEnut_DataPtrs          ; 08057AEE
lsl   r2,r2,0x2                     ; 08057AF0
lsl   r1,r3,0x3                     ; 08057AF2
add   r1,r2,r1                      ; 08057AF4
add   r1,r1,r4                      ; 08057AF6
ldr   r1,[r1]                       ; 08057AF8
mov   r8,r1                         ; 08057AFA
add   r3,0x1                        ; 08057AFC
lsl   r3,r3,0x3                     ; 08057AFE
add   r2,r2,r3                      ; 08057B00
add   r2,r2,r4                      ; 08057B02
ldr   r5,[r2]                       ; 08057B04
ldrh  r2,[r0,0x20]                  ; 08057B06
add   r2,0x8                        ; 08057B08
lsl   r2,r2,0x10                    ; 08057B0A
ldrh  r1,[r0,0x22]                  ; 08057B0C
sub   r1,0x8                        ; 08057B0E
lsl   r1,r1,0x10                    ; 08057B10
lsr   r6,r2,0x10                    ; 08057B12
orr   r6,r1                         ; 08057B14
add   r0,0x40                       ; 08057B16
ldrh  r4,[r0]                       ; 08057B18
ldr   r7,=0x03006210                ; 08057B1A  r7 = pointer to layer 2/3 position struct
mov   r0,r7                         ; 08057B1C
bl    Sub0810B3D8                   ; 08057B1E
ldr   r3,=0x0202B3F0                ; 08057B22
str   r6,[sp]                       ; 08057B24
str   r4,[sp,0x4]                   ; 08057B26
ldr   r1,=NepEnut_Byte3EPtr         ; 08057B28
ldrb  r1,[r1]                       ; 08057B2A  constant 3E
str   r1,[sp,0x8]                   ; 08057B2C
mov   r1,0x0                        ; 08057B2E
str   r1,[sp,0xC]                   ; 08057B30
mov   r1,r8                         ; 08057B32
mov   r2,r5                         ; 08057B34
bl    Sub081088EC                   ; 08057B36
mov   r0,r7                         ; 08057B3A
bl    Sub0810B394                   ; 08057B3C
ldr   r1,=0x0400001C                ; 08057B40
mov   r0,r7                         ; 08057B42
mov   r2,0x4                        ; 08057B44
bl    Sub0810B308                   ; 08057B46
mov   r0,r7                         ; 08057B4A
bl    Sub0810B354                   ; 08057B4C
ldr   r0,=0x07B6                    ; 08057B50
add   r2,r7,r0                      ; 08057B52  030069C6
ldrh  r1,[r2]                       ; 08057B54
mov   r3,0x80                       ; 08057B56
lsl   r3,r3,0x4                     ; 08057B58  r3 = 800
mov   r0,r3                         ; 08057B5A
mov   r3,0x0                        ; 08057B5C
orr   r0,r1                         ; 08057B5E
strh  r0,[r2]                       ; 08057B60
ldr   r0,=0x03007240                ; 08057B62  Normal gameplay IWRAM (Ptr to 0300220C)
ldr   r0,[r0]                       ; 08057B64
ldr   r1,=0x2AAC                    ; 08057B66
add   r0,r0,r1                      ; 08057B68  [03007240]+2AAC (03004CB8)
ldrh  r0,[r0]                       ; 08057B6A  sublevel ID
cmp   r0,0x3                        ; 08057B6C
bne   @@NotSublevel03               ; 08057B6E
                                    ;           runs if sublevel 03: 1-4 first 2 rooms
ldr   r0,=0x07BA                    ; 08057B70
add   r3,r7,r0                      ; 08057B72  r3 = 030069CA (L1 control buffer)
ldrh  r2,[r3]                       ; 08057B74 \
ldr   r1,=0xFFFC                    ; 08057B76
mov   r0,r1                         ; 08057B78   clear bits 0-1 (layer priority)
and   r0,r2                         ; 08057B7A
strh  r0,[r3]                       ; 08057B7C /
ldr   r0,=0x07BE                    ; 08057B7E
add   r2,r7,r0                      ; 08057B80  r2 = 030069CE (L3 control buffer)
ldrh  r0,[r2]                       ; 08057B82 \
and   r1,r0                         ; 08057B84   clear bits 0-1 (layer priority)
strh  r1,[r2]                       ; 08057B86 /
ldrh  r0,[r3]                       ; 08057B88 \ [030069CA] (L1 control buffer)
mov   r1,0x2                        ; 08057B8A
orr   r0,r1                         ; 08057B8C   set bit 1 of layer 1 priority
strh  r0,[r3]                       ; 08057B8E / L1 priority is now 2, as normal
ldrh  r0,[r2]                       ; 08057B90  r0 = [030069CE]
b     @@SetL3Priority               ; 08057B92
.pool                               ; 08057B94

@@NotSublevel03:
ldr   r1,=0x07BA                    ; 08057BC0
add   r3,r7,r1                      ; 08057BC2  r3 = 030069CA (L1 control buffer)
ldrh  r2,[r3]                       ; 08057BC4 \
ldr   r1,=0xFFFC                    ; 08057BC6
mov   r0,r1                         ; 08057BC8   clear bits 0-1 (layer priority)
and   r0,r2                         ; 08057BCA
strh  r0,[r3]                       ; 08057BCC /
ldr   r0,=0x07BE                    ; 08057BCE
add   r2,r7,r0                      ; 08057BD0  r2 = 030069CE (L3 control buffer)
ldrh  r0,[r2]                       ; 08057BD2 \
and   r1,r0                         ; 08057BD4   clear bits 0-1 (layer priority)
strh  r1,[r2]                       ; 08057BD6 /
ldrh  r0,[r3]                       ; 08057BD8 \ [030069CA] (L1 control buffer)
mov   r1,0x1                        ; 08057BDA   set bit 0 of L1 priority
orr   r0,r1                         ; 08057BDC
strh  r0,[r3]                       ; 08057BDE / L1 priority is now 1 (why?)
ldrh  r0,[r2]                       ; 08057BE0  r0 = [030069CE]
mov   r1,0x2                        ; 08057BE2
@@SetL3Priority:
orr   r0,r1                         ; 08057BE4   set bit 2 of L3 priority
strh  r0,[r2]                       ; 08057BE6 / L3 priority is now 2
add   sp,0x10                       ; 08057BE8
pop   {r3}                          ; 08057BEA
mov   r8,r3                         ; 08057BEC
pop   {r4-r7}                       ; 08057BEE
pop   {r0}                          ; 08057BF0
bx    r0                            ; 08057BF2
.pool                               ; 08057BF4

Sub08057C00:
push  {r4-r7,lr}                    ; 08057C00
mov   r7,r10                        ; 08057C02
mov   r6,r9                         ; 08057C04
mov   r5,r8                         ; 08057C06
push  {r5-r7}                       ; 08057C08
add   sp,-0x4                       ; 08057C0A
ldrh  r1,[r0,0x34]                  ; 08057C0C
lsr   r1,r1,0x2                     ; 08057C0E
lsl   r3,r1,0x3                     ; 08057C10
ldr   r2,=0x03005A00                ; 08057C12
add   r5,r3,r2                      ; 08057C14
ldr   r2,=0x0202B3F0                ; 08057C16
mov   r10,r2                        ; 08057C18
lsl   r1,r1,0x2                     ; 08057C1A
ldr   r3,=0x0202C8B0                ; 08057C1C
add   r6,r1,r3                      ; 08057C1E
ldrh  r1,[r0,0x36]                  ; 08057C20
lsr   r7,r1,0x1                     ; 08057C22
ldrh  r2,[r0,0x20]                  ; 08057C24
mov   r4,0x2                        ; 08057C26
ldsh  r1,[r6,r4]                    ; 08057C28
mov   r0,0x7E                       ; 08057C2A
add   r0,r10                        ; 08057C2C
mov   r8,r0                         ; 08057C2E
mov   r3,0x0                        ; 08057C30
ldsh  r0,[r0,r3]                    ; 08057C32
add   r4,r1,r0                      ; 08057C34
mov   r0,r2                         ; 08057C36
add   r0,0x40                       ; 08057C38
lsl   r0,r0,0x10                    ; 08057C3A
ldr   r1,=0x017F0000                ; 08057C3C
cmp   r0,r1                         ; 08057C3E
bhi   @@Code08057C4E                ; 08057C40
mov   r0,r4                         ; 08057C42
add   r0,0x20                       ; 08057C44
lsl   r0,r0,0x10                    ; 08057C46
lsr   r0,r0,0x10                    ; 08057C48
cmp   r0,0xDF                       ; 08057C4A
bls   @@Code08057C74                ; 08057C4C
@@Code08057C4E:
mov   r3,r5                         ; 08057C4E
add   r3,0x60                       ; 08057C50
ldr   r0,=Data08172A48              ; 08057C52
ldr   r1,[r0,0x4]                   ; 08057C54
ldr   r0,[r0]                       ; 08057C56
@@Code08057C58:
stmia r5!,{r0-r1}                   ; 08057C58
cmp   r5,r3                         ; 08057C5A
blo   @@Code08057C58                ; 08057C5C
b     @@Return                      ; 08057C5E
.pool                               ; 08057C60

@@Code08057C74:
mov   r3,r5                         ; 08057C74
add   r3,0x50                       ; 08057C76
lsl   r4,r7,0x1                     ; 08057C78
str   r4,[sp]                       ; 08057C7A
mov   r9,r8                         ; 08057C7C
@@Code08057C7E:
mov   r7,0x0                        ; 08057C7E
ldsh  r1,[r6,r7]                    ; 08057C80
ldr   r2,=0x0202B46C                ; 08057C82
mov   r4,0x0                        ; 08057C84
ldsh  r0,[r2,r4]                    ; 08057C86
add   r2,r1,r0                      ; 08057C88
mov   r7,0x2                        ; 08057C8A
ldsh  r1,[r6,r7]                    ; 08057C8C
mov   r4,r9                         ; 08057C8E
mov   r7,0x0                        ; 08057C90
ldsh  r0,[r4,r7]                    ; 08057C92
add   r4,r1,r0                      ; 08057C94
strb  r4,[r5]                       ; 08057C96
ldr   r0,=0x01FF                    ; 08057C98
mov   r8,r0                         ; 08057C9A
and   r2,r0                         ; 08057C9C
ldrh  r1,[r5,0x2]                   ; 08057C9E
mov   r4,0xFE                       ; 08057CA0
lsl   r4,r4,0x8                     ; 08057CA2
mov   r12,r4                        ; 08057CA4
and   r1,r4                         ; 08057CA6
orr   r1,r2                         ; 08057CA8
strh  r1,[r5,0x2]                   ; 08057CAA
ldrb  r1,[r5,0x5]                   ; 08057CAC
mov   r7,0xF3                       ; 08057CAE
and   r1,r7                         ; 08057CB0
mov   r0,0x8                        ; 08057CB2
orr   r1,r0                         ; 08057CB4
strb  r1,[r5,0x5]                   ; 08057CB6
add   r6,0x4                        ; 08057CB8
add   r5,0x8                        ; 08057CBA
cmp   r5,r3                         ; 08057CBC
blo   @@Code08057C7E                ; 08057CBE
ldr   r1,[sp]                       ; 08057CC0
ldr   r2,=Data08172A40              ; 08057CC2
add   r0,r1,r2                      ; 08057CC4
ldrh  r0,[r0]                       ; 08057CC6
mov   r3,0x0                        ; 08057CC8
ldsh  r2,[r6,r3]                    ; 08057CCA
lsl   r0,r0,0x2                     ; 08057CCC
add   r0,r10                        ; 08057CCE
mov   r4,0x0                        ; 08057CD0
ldsh  r1,[r0,r4]                    ; 08057CD2
add   r2,r2,r1                      ; 08057CD4
mov   r3,0x2                        ; 08057CD6
ldsh  r1,[r6,r3]                    ; 08057CD8
mov   r4,0x2                        ; 08057CDA
ldsh  r0,[r0,r4]                    ; 08057CDC
add   r4,r1,r0                      ; 08057CDE
strb  r4,[r5]                       ; 08057CE0
mov   r0,r8                         ; 08057CE2
and   r2,r0                         ; 08057CE4
ldrh  r1,[r5,0x2]                   ; 08057CE6
mov   r3,r12                        ; 08057CE8
and   r1,r3                         ; 08057CEA
orr   r1,r2                         ; 08057CEC
strh  r1,[r5,0x2]                   ; 08057CEE
ldrb  r1,[r5,0x5]                   ; 08057CF0
and   r1,r7                         ; 08057CF2
mov   r3,0xC                        ; 08057CF4
orr   r1,r3                         ; 08057CF6
strb  r1,[r5,0x5]                   ; 08057CF8
add   r6,0x4                        ; 08057CFA
add   r5,0x8                        ; 08057CFC
ldr   r4,[sp]                       ; 08057CFE
ldr   r1,=Data08172A44              ; 08057D00
add   r0,r4,r1                      ; 08057D02
ldrh  r0,[r0]                       ; 08057D04
mov   r4,0x0                        ; 08057D06
ldsh  r2,[r6,r4]                    ; 08057D08
lsl   r0,r0,0x2                     ; 08057D0A
add   r0,r10                        ; 08057D0C
mov   r4,0x0                        ; 08057D0E
ldsh  r1,[r0,r4]                    ; 08057D10
add   r2,r2,r1                      ; 08057D12
mov   r4,0x2                        ; 08057D14
ldsh  r1,[r6,r4]                    ; 08057D16
mov   r4,0x2                        ; 08057D18
ldsh  r0,[r0,r4]                    ; 08057D1A
add   r4,r1,r0                      ; 08057D1C
strb  r4,[r5]                       ; 08057D1E
mov   r0,r8                         ; 08057D20
and   r2,r0                         ; 08057D22
ldrh  r1,[r5,0x2]                   ; 08057D24
mov   r4,r12                        ; 08057D26
and   r1,r4                         ; 08057D28
orr   r1,r2                         ; 08057D2A
strh  r1,[r5,0x2]                   ; 08057D2C
ldrb  r1,[r5,0x5]                   ; 08057D2E
and   r1,r7                         ; 08057D30
orr   r1,r3                         ; 08057D32
strb  r1,[r5,0x5]                   ; 08057D34
@@Return:
add   sp,0x4                        ; 08057D36
pop   {r3-r5}                       ; 08057D38
mov   r8,r3                         ; 08057D3A
mov   r9,r4                         ; 08057D3C
mov   r10,r5                        ; 08057D3E
pop   {r4-r7}                       ; 08057D40
pop   {r0}                          ; 08057D42
bx    r0                            ; 08057D44
.pool                               ; 08057D46

Sub08057D58:
push  {r4,lr}                       ; 08057D58
mov   r4,r0                         ; 08057D5A
bl    Sub08057ADC                   ; 08057D5C
mov   r0,r4                         ; 08057D60
bl    Sub08057C00                   ; 08057D62
pop   {r4}                          ; 08057D66
pop   {r0}                          ; 08057D68
bx    r0                            ; 08057D6A

Sub08057D6C:
neg   r1,r1                         ; 08057D6C
mov   r2,0x0                        ; 08057D6E
str   r2,[r0,0x8]                   ; 08057D70
str   r2,[r0,0x10]                  ; 08057D72
mov   r0,r1                         ; 08057D74
bx    lr                            ; 08057D76

Sub08057D78:
push  {r4-r7,lr}                    ; 08057D78
mov   r5,r0                         ; 08057D7A
mov   r7,0x2                        ; 08057D7C
mov   r0,0x20                       ; 08057D7E
ldsh  r1,[r5,r0]                    ; 08057D80
add   r1,0x50                       ; 08057D82
cmp   r1,0x0                        ; 08057D84
blt   @@Code08057DA4                ; 08057D86
ldr   r2,=0xFFFFFE60                ; 08057D88
add   r1,r1,r2                      ; 08057D8A
mov   r7,0x0                        ; 08057D8C
cmp   r1,0x0                        ; 08057D8E
bge   @@Code08057DA4                ; 08057D90
mov   r6,0x0                        ; 08057D92
ldr   r0,[r5,0x8]                   ; 08057D94
mvn   r0,r0                         ; 08057D96
asr   r7,r0,0x1F                    ; 08057D98
mov   r0,0x2                        ; 08057D9A
and   r7,r0                         ; 08057D9C
b     @@Code08057DAC                ; 08057D9E
.pool                               ; 08057DA0

@@Code08057DA4:
mov   r0,r5                         ; 08057DA4
bl    Sub08057D6C                   ; 08057DA6
mov   r6,r0                         ; 08057DAA
@@Code08057DAC:
mov   r0,r5                         ; 08057DAC
add   r0,0x5A                       ; 08057DAE
mov   r2,0x0                        ; 08057DB0
ldsh  r1,[r0,r2]                    ; 08057DB2
ldr   r0,=Data08172A50              ; 08057DB4
add   r0,r7,r0                      ; 08057DB6
mov   r2,0x0                        ; 08057DB8
ldsh  r0,[r0,r2]                    ; 08057DBA
add   r1,r1,r0                      ; 08057DBC
ldr   r4,=0x030069F4                ; 08057DBE
strh  r1,[r4,0x10]                  ; 08057DC0
mov   r0,r5                         ; 08057DC2
add   r0,0x5C                       ; 08057DC4
ldrh  r0,[r0]                       ; 08057DC6
bl    Sub0804353C                   ; 08057DC8
ldrh  r0,[r4,0xA]                   ; 08057DCC
cmp   r0,0x0                        ; 08057DCE
beq   @@Code08057DDE                ; 08057DD0
mov   r0,0x0                        ; 08057DD2
str   r0,[r5,0x8]                   ; 08057DD4
ldr   r0,=Data08172A54              ; 08057DD6
add   r0,r7,r0                      ; 08057DD8
mov   r1,0x0                        ; 08057DDA
ldsh  r6,[r0,r1]                    ; 08057DDC
@@Code08057DDE:
lsl   r1,r6,0x8                     ; 08057DDE
ldr   r0,[r5]                       ; 08057DE0
add   r0,r0,r1                      ; 08057DE2
str   r0,[r5]                       ; 08057DE4
mov   r0,r7                         ; 08057DE6
pop   {r4-r7}                       ; 08057DE8
pop   {r1}                          ; 08057DEA
bx    r1                            ; 08057DEC
.pool                               ; 08057DEE

Sub08057DFC:
push  {lr}                          ; 08057DFC
mov   r2,r0                         ; 08057DFE
mov   r3,r2                         ; 08057E00
add   r3,0x48                       ; 08057E02
ldrh  r1,[r3]                       ; 08057E04
cmp   r1,0x0                        ; 08057E06
beq   @@Code08057E1C                ; 08057E08
mov   r0,0xFE                       ; 08057E0A
and   r1,r0                         ; 08057E0C
ldr   r0,=Data08172A58              ; 08057E0E
add   r0,r1,r0                      ; 08057E10
ldrh  r0,[r0]                       ; 08057E12
strh  r0,[r2,0x38]                  ; 08057E14
b     @@Return                      ; 08057E16
.pool                               ; 08057E18

@@Code08057E1C:
ldr   r0,=0x03007240                ; 08057E1C  Normal gameplay IWRAM (Ptr to 0300220C)
ldr   r0,[r0]                       ; 08057E1E
ldr   r1,=0x29CC                    ; 08057E20
add   r0,r0,r1                      ; 08057E22
ldrh  r1,[r0]                       ; 08057E24
mov   r0,0x3F                       ; 08057E26
and   r0,r1                         ; 08057E28
cmp   r0,0x0                        ; 08057E2A
bne   @@Return                      ; 08057E2C
ldr   r0,=0x03002200                ; 08057E2E
ldr   r1,=0x48A2                    ; 08057E30
add   r0,r0,r1                      ; 08057E32
ldrh  r1,[r0]                       ; 08057E34
mov   r0,0x2                        ; 08057E36
and   r0,r1                         ; 08057E38
lsl   r0,r0,0x10                    ; 08057E3A
lsr   r0,r0,0x10                    ; 08057E3C
ldr   r1,=Data08172A6E              ; 08057E3E
add   r0,r0,r1                      ; 08057E40
ldrh  r0,[r0]                       ; 08057E42
strh  r0,[r3]                       ; 08057E44
@@Return:
pop   {r0}                          ; 08057E46
bx    r0                            ; 08057E48
.pool                               ; 08057E4A

Sub08057E60:
push  {r4-r5,lr}                    ; 08057E60
mov   r5,r0                         ; 08057E62
ldr   r4,=0x03002200                ; 08057E64
ldr   r1,=0x03006D80                ; 08057E66
ldrh  r2,[r1,0x2C]                  ; 08057E68
ldr   r3,=0x482C                    ; 08057E6A
add   r0,r4,r3                      ; 08057E6C
strh  r2,[r0]                       ; 08057E6E
ldrh  r2,[r1,0x2E]                  ; 08057E70
add   r3,0x2                        ; 08057E72
add   r0,r4,r3                      ; 08057E74
strh  r2,[r0]                       ; 08057E76
add   r1,0x40                       ; 08057E78
ldrh  r1,[r1]                       ; 08057E7A
ldr   r2,=0x4830                    ; 08057E7C
add   r0,r4,r2                      ; 08057E7E
strh  r1,[r0]                       ; 08057E80
ldr   r3,=0x4010                    ; 08057E82
add   r0,r4,r3                      ; 08057E84
bl    Sub0810B3DC                   ; 08057E86
mov   r1,r5                         ; 08057E8A
bl    Sub08108C84                   ; 08057E8C
ldr   r0,=0x4832                    ; 08057E90
add   r4,r4,r0                      ; 08057E92
ldrh  r0,[r4]                       ; 08057E94
cmp   r0,0x0                        ; 08057E96
beq   @@Return                      ; 08057E98
mov   r1,r5                         ; 08057E9A
add   r1,0x7A                       ; 08057E9C
ldrh  r0,[r1]                       ; 08057E9E
add   r0,0x1                        ; 08057EA0
strh  r0,[r1]                       ; 08057EA2
mov   r0,r5                         ; 08057EA4
bl    Sub080DEE74                   ; 08057EA6
@@Return:
pop   {r4-r5}                       ; 08057EAA
pop   {r0}                          ; 08057EAC
bx    r0                            ; 08057EAE
.pool                               ; 08057EB0

Sub08057EC8:
push  {r4,lr}                       ; 08057EC8
mov   r4,r0                         ; 08057ECA
add   r0,0xA3                       ; 08057ECC
mov   r2,0x0                        ; 08057ECE
ldsb  r2,[r0,r2]                    ; 08057ED0
sub   r2,0x1                        ; 08057ED2
cmp   r2,0x0                        ; 08057ED4
blt   @@Return                      ; 08057ED6
ldr   r1,=0x03007240                ; 08057ED8  Normal gameplay IWRAM (Ptr to 0300220C)
mov   r0,0xB0                       ; 08057EDA
mul   r0,r2                         ; 08057EDC
mov   r3,0x95                       ; 08057EDE
lsl   r3,r3,0x2                     ; 08057EE0
add   r0,r0,r3                      ; 08057EE2
ldr   r1,[r1]                       ; 08057EE4
add   r3,r1,r0                      ; 08057EE6
mov   r0,r3                         ; 08057EE8
add   r0,0x5E                       ; 08057EEA
ldrh  r0,[r0]                       ; 08057EEC
cmp   r0,0x0                        ; 08057EEE
beq   @@Return                      ; 08057EF0
mov   r1,r4                         ; 08057EF2
add   r1,0x7A                       ; 08057EF4
ldr   r0,=0xFFFF                    ; 08057EF6
strh  r0,[r1]                       ; 08057EF8
mov   r0,r3                         ; 08057EFA
mov   r1,r2                         ; 08057EFC
bl    Sub0804B9A4                   ; 08057EFE
@@Return:
pop   {r4}                          ; 08057F02
pop   {r0}                          ; 08057F04
bx    r0                            ; 08057F06
.pool                               ; 08057F08

Sub08057F10:
push  {r4,lr}                       ; 08057F10
mov   r2,r0                         ; 08057F12
mov   r3,0x20                       ; 08057F14
add   r0,0x46                       ; 08057F16
ldrh  r1,[r0]                       ; 08057F18
mov   r0,0x4                        ; 08057F1A
and   r0,r1                         ; 08057F1C
ldr   r4,=0x03002200                ; 08057F1E
cmp   r0,0x0                        ; 08057F20
bne   @@Code08057F38                ; 08057F22
ldr   r1,=0x48A2                    ; 08057F24
add   r0,r4,r1                      ; 08057F26
ldrh  r3,[r0]                       ; 08057F28
lsr   r3,r3,0x1                     ; 08057F2A
mov   r0,0xE                        ; 08057F2C
and   r3,r0                         ; 08057F2E
mov   r0,r2                         ; 08057F30
add   r0,0x72                       ; 08057F32
ldrh  r0,[r0]                       ; 08057F34
orr   r3,r0                         ; 08057F36
@@Code08057F38:
ldr   r1,=0x0201040A                ; 08057F38
ldr   r2,=0x0201080A                ; 08057F3A
ldr   r0,=Data08172A72              ; 08057F3C
add   r0,r3,r0                      ; 08057F3E
ldrh  r0,[r0]                       ; 08057F40
strh  r0,[r1]                       ; 08057F42
strh  r0,[r2]                       ; 08057F44
ldr   r0,=Data08172A94              ; 08057F46
add   r0,r3,r0                      ; 08057F48
ldrh  r0,[r0]                       ; 08057F4A
strh  r0,[r1,0x2]                   ; 08057F4C
strh  r0,[r2,0x2]                   ; 08057F4E
ldr   r0,=Data08172AB6              ; 08057F50
add   r0,r3,r0                      ; 08057F52
ldrh  r0,[r0]                       ; 08057F54
strh  r0,[r1,0x4]                   ; 08057F56
strh  r0,[r2,0x4]                   ; 08057F58
ldr   r0,=0x487A                    ; 08057F5A
add   r1,r4,r0                      ; 08057F5C
mov   r0,0x5                        ; 08057F5E
strh  r0,[r1]                       ; 08057F60
ldr   r0,=0x487C                    ; 08057F62
add   r1,r4,r0                      ; 08057F64
mov   r0,0xA                        ; 08057F66
strh  r0,[r1]                       ; 08057F68
ldr   r0,=0x487E                    ; 08057F6A
add   r1,r4,r0                      ; 08057F6C
mov   r0,0x6                        ; 08057F6E
strh  r0,[r1]                       ; 08057F70
pop   {r4}                          ; 08057F72
pop   {r0}                          ; 08057F74
bx    r0                            ; 08057F76
.pool                               ; 08057F78

Sub08057FA0:
push  {r4,lr}                       ; 08057FA0
mov   r4,r0                         ; 08057FA2
bl    Sub08057D78                   ; 08057FA4
mov   r1,r0                         ; 08057FA8
mov   r0,r4                         ; 08057FAA
bl    Sub0805829C                   ; 08057FAC
mov   r0,r4                         ; 08057FB0
bl    Sub08057DFC                   ; 08057FB2
mov   r0,r4                         ; 08057FB6
bl    Sub08057E60                   ; 08057FB8
mov   r0,r4                         ; 08057FBC
bl    Sub08057EC8                   ; 08057FBE
mov   r0,r4                         ; 08057FC2
bl    Sub08057F10                   ; 08057FC4
pop   {r4}                          ; 08057FC8
pop   {r0}                          ; 08057FCA
bx    r0                            ; 08057FCC
.pool                               ; 08057FCE

NepEnut_Main:
; sprite 0A5 main
push  {r4,lr}                       ; 08057FD0
mov   r4,r0                         ; 08057FD2
ldr   r0,[r4]                       ; 08057FD4
asr   r0,r0,0x8                     ; 08057FD6
ldr   r2,=0x03002200                ; 08057FD8
ldr   r3,=0x47D4                    ; 08057FDA
add   r1,r2,r3                      ; 08057FDC
ldrh  r1,[r1]                       ; 08057FDE
sub   r0,r0,r1                      ; 08057FE0
strh  r0,[r4,0x20]                  ; 08057FE2
ldr   r0,[r4,0x4]                   ; 08057FE4
asr   r0,r0,0x8                     ; 08057FE6
ldr   r1,=0x47DC                    ; 08057FE8
add   r2,r2,r1                      ; 08057FEA
ldrh  r1,[r2]                       ; 08057FEC
sub   r0,r0,r1                      ; 08057FEE
strh  r0,[r4,0x22]                  ; 08057FF0
mov   r0,r4                         ; 08057FF2
bl    Sub08057D58                   ; 08057FF4
mov   r0,r4                         ; 08057FF8
bl    Sub0804BEB8                   ; 08057FFA
cmp   r0,0x0                        ; 08057FFE
bne   @@Return                      ; 08058000
mov   r0,r4                         ; 08058002
bl    Sub08057FA0                   ; 08058004
@@Return:
pop   {r4}                          ; 08058008
pop   {r0}                          ; 0805800A
bx    r0                            ; 0805800C
.pool                               ; 0805800E
