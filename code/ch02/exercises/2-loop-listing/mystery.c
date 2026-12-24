/* Exercise 2: write the C function behind this listing. It has two
 * arguments. Find out first what they are.
 *
 *           test    esi, esi
 *           jle     .L4
 *           movsxd  rsi, esi
 *           lea     rdx, [rdi+rsi*4]
 *           xor     eax, eax
 *   .L3:
 *           mov     ecx, DWORD PTR [rdi]
 *           cmp     eax, ecx
 *           cmovl   eax, ecx
 *           add     rdi, 4
 *           cmp     rdi, rdx
 *           jne     .L3
 *           ret
 *   .L4:
 *           xor     eax, eax
 *           ret
 */
int mystery(const int *p, int n)
{
    return n > 0 ? p[0] : 0;
}
