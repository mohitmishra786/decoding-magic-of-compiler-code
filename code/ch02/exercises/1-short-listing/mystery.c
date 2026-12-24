/* Exercise 1: write the C function behind this listing. The argument is in
 * edi (w0 on Arm64), the result in eax (w0).
 *
 *   x86-64:                      Arm64:
 *     mov     eax, edi             cmp     w0, 0
 *     neg     eax                  cneg    w0, w0, lt
 *     cmovs   eax, edi             ret
 *     ret
 *
 * neg sets the sign flag when its result is negative. cmovs copies when the
 * sign flag is set. cneg negates when the condition holds. */
int mystery(int x)
{
    return x;
}
