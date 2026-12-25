/* Un jugador de ajedrez propio, para ganarle la partida al cartucho. No es del juego: alfa-beta con tabla, busqueda de
   capturas y una valoracion sencilla. Coronar es siempre dama, como en el cartucho. Lo usa tools/motor.py con ctypes. */
#include <stdint.h>
#include <string.h>
#include <stdlib.h>
#include <time.h>
#define EXP __declspec(dllexport)
typedef uint64_t u64;
enum { V, P, N, B, R, Q, K, X };
typedef struct { signed char t[120]; int turno, enr, ep, rey[2]; u64 z; } Pos;   /* + blancas, - negras; turno 0 blancas; enr 1 K 2 Q 4 k 8 q */
typedef struct { unsigned char de, a, esp; signed char come; int nota; } Jug;   /* esp: 1 corona, 2 al paso, 3 enroque */
static const int DN[8] = {21, 19, 12, 8, -8, -12, -19, -21}, DK[8] = {9, 10, 11, 1, -1, -9, -10, -11}, VAL[7] = {0, 100, 320, 330, 500, 950, 0};
static u64 Z[13][120], ZT, ZE[16], ZP[120]; static int listo;
static const signed char PC[64] = { 0,0,0,0,0,0,0,0, 5,10,10,-20,-20,10,10,5, 5,-5,-10,0,0,-10,-5,5, 0,0,0,22,22,0,0,0, 5,5,10,27,27,10,5,5, 15,15,25,35,35,25,15,15, 60,60,60,60,60,60,60,60, 0,0,0,0,0,0,0,0 };
static const signed char NC[64] = { -50,-35,-30,-30,-30,-30,-35,-50, -40,-20,0,5,5,0,-20,-40, -30,5,12,15,15,12,5,-30, -30,0,15,20,20,15,0,-30, -30,5,15,20,20,15,5,-30, -30,0,10,15,15,10,0,-30, -40,-20,0,0,0,0,-20,-40, -50,-40,-30,-30,-30,-30,-40,-50 };
static const signed char KM[64] = { 20,35,12,-5,0,10,35,20, 15,15,-5,-10,-10,-5,15,15, -15,-20,-25,-25,-25,-25,-20,-15, -25,-35,-35,-45,-45,-35,-35,-25, -40,-50,-50,-60,-60,-50,-50,-40, -40,-50,-50,-60,-60,-50,-50,-40, -40,-50,-50,-60,-60,-50,-50,-40, -40,-50,-50,-60,-60,-50,-50,-40 };
static const signed char KF[64] = { -50,-30,-30,-30,-30,-30,-30,-50, -30,-25,0,0,0,0,-25,-30, -30,-10,20,30,30,20,-10,-30, -30,-10,30,40,40,30,-10,-30, -30,-10,30,40,40,30,-10,-30, -30,-10,20,30,30,20,-10,-30, -30,-20,-10,0,0,-10,-20,-30, -50,-40,-30,-20,-20,-30,-40,-50 };
static u64 rnd(void) { static u64 s = 88172645463325252ull; s ^= s << 13; s ^= s >> 7; s ^= s << 17; return s; }
static void ini(void) { int i, j; if (listo) return; listo = 1; for (i = 0; i < 13; i++) for (j = 0; j < 120; j++) Z[i][j] = rnd(); ZT = rnd(); for (i = 0; i < 16; i++) ZE[i] = rnd(); for (i = 0; i < 120; i++) ZP[i] = rnd(); }
static u64 firma(const Pos *p) { u64 z = p->turno ? ZT : 0; int i; for (i = 21; i < 99; i++) if (p->t[i] != X && p->t[i]) z ^= Z[p->t[i] + 6][i]; return z ^ ZE[p->enr] ^ (p->ep ? ZP[p->ep] : 0); }
static int atacada(const Pos *p, int c, int por) {               /* por: 0 blancas, 1 negras */
    int s = por ? -1 : 1, i, q, v; const signed char *t = p->t;
    if (t[c - 9 * s] == P * s || t[c - 11 * s] == P * s) return 1;
    for (i = 0; i < 8; i++) if (t[c + DN[i]] == N * s) return 1;
    for (i = 0; i < 8; i++) { int d = DK[i], recto = d == 1 || d == -1 || d == 10 || d == -10; for (q = c + d; !(v = t[q]); q += d); if (v == X) continue;
        if (v == Q * s || v == (recto ? R : B) * s || (v == K * s && q == c + d)) return 1; }
    return 0;
}
static int genera(const Pos *p, Jug *l, int solo) {
    int n = 0, c, i, q, v, s = p->turno ? -1 : 1; const signed char *t = p->t;
#define PON(d, a_, e, k) { l[n].de = d; l[n].a = a_; l[n].esp = e; l[n].come = k; n++; }
    for (c = 21; c < 99; c++) { int f = t[c]; if (f == X || f * s <= 0) continue; f *= s;
        if (f == P) { int d = 10 * s, fin = p->turno ? 2 : 9;
            for (i = -1; i < 2; i += 2) { q = c + d + i; v = t[q]; if (v != X && v * s < 0) PON(c, q, q / 10 == fin, v) else if (q == p->ep && p->ep) PON(c, q, 2, -P * s) }
            q = c + d; if (!t[q]) { if (q / 10 == fin) PON(c, q, 1, 0) else if (!solo) { PON(c, q, 0, 0) if (c / 10 == (p->turno ? 8 : 3) && !t[q + d]) PON(c, q + d, 0, 0) } }
        } else if (f == N || f == K) { const int *D = f == N ? DN : DK; for (i = 0; i < 8; i++) { q = c + D[i]; v = t[q]; if (v == X || v * s > 0) continue; if (v || !solo) PON(c, q, 0, v) }
            if (f == K && !solo) { int o = !p->turno, b = p->turno ? 4 : 1; if ((p->enr & b) && !t[c + 1] && !t[c + 2] && !atacada(p, c, o) && !atacada(p, c + 1, o)) PON(c, c + 2, 3, 0)
                if ((p->enr & b * 2) && !t[c - 1] && !t[c - 2] && !t[c - 3] && !atacada(p, c, o) && !atacada(p, c - 1, o)) PON(c, c - 2, 3, 0) }
        } else for (i = 0; i < 8; i++) { int d = DK[i], recto = d == 1 || d == -1 || d == 10 || d == -10; if (f == B && recto) continue; if (f == R && !recto) continue;
            for (q = c + d; ; q += d) { v = t[q]; if (v == X || v * s > 0) break; if (v || !solo) PON(c, q, 0, v) if (v) break; } }
    }
    return n;
}
static int haz(Pos *p, const Jug *j) {                            /* 0 si deja al rey en jaque */
    int f = p->t[j->de], s = p->turno ? -1 : 1, me = p->turno; signed char *t = p->t; u64 z = p->z ^ ZE[p->enr] ^ (p->ep ? ZP[p->ep] : 0);
    if (t[j->a]) z ^= Z[t[j->a] + 6][j->a];
    if (j->esp == 2) { t[j->a - 10 * s] = 0; z ^= Z[6 - P * s][j->a - 10 * s]; }
    t[j->de] = 0; z ^= Z[f + 6][j->de]; if (j->esp == 1) f = Q * s; t[j->a] = f; z ^= Z[f + 6][j->a];
    if (j->esp == 3) { int r0 = j->a > j->de ? j->de + 3 : j->de - 4, r1 = (j->de + j->a) / 2; t[r1] = t[r0]; t[r0] = 0; z ^= Z[R * s + 6][r0] ^ Z[R * s + 6][r1]; }
    if (f == K * s) { p->rey[me] = j->a; p->enr &= me ? 3 : 12; }
    if (j->de == 21 || j->a == 21) p->enr &= ~2; if (j->de == 28 || j->a == 28) p->enr &= ~1; if (j->de == 91 || j->a == 91) p->enr &= ~8; if (j->de == 98 || j->a == 98) p->enr &= ~4;
    p->ep = (f == P * s && (j->a - j->de == 20 || j->de - j->a == 20)) ? (j->a + j->de) / 2 : 0;
    p->turno ^= 1; p->z = z ^ ZT ^ ZE[p->enr] ^ (p->ep ? ZP[p->ep] : 0);
    return !atacada(p, p->rey[me], !me);
}
static int valora(const Pos *p) {
    int c, i, n = 0, fase = 0, mg = 0, eg = 0, mat[2] = {0, 0}, al[2] = {0, 0}; int pc[2][10]; memset(pc, 0, sizeof pc);
    for (c = 21; c < 99; c++) { int f = p->t[c]; if (f == P) pc[0][c % 10]++; else if (f == -P) pc[1][c % 10]++; }
    for (c = 21; c < 99; c++) { int f = p->t[c], w, s, k, col, fil, v, m, e; if (!f || f == X) continue; w = f < 0; s = w ? -1 : 1; f *= s; col = c % 10 - 1; fil = c / 10 - 2; if (w) fil = 7 - fil; k = fil * 8 + col; v = VAL[f]; m = e = v;
        switch (f) {
        case P: { int paso = 1, q; m += PC[k]; e += fil * fil * 2; if (pc[w][col + 1] > 1) { m -= 12; e -= 18; } if (!pc[w][col] && !pc[w][col + 2]) { m -= 12; e -= 15; }
            for (q = c + 10 * s; p->t[q] != X; q += 10 * s) if (p->t[q] == -P * s || p->t[q - 1] == -P * s || p->t[q + 1] == -P * s) paso = 0;
            if (paso) { m += fil * fil * 2; e += fil * fil * 4 + 10; } } break;
        case N: m += NC[k]; e += NC[k]; fase += 1; mat[w] += 3; break;
        case B: al[w]++; m += NC[k] / 2; e += NC[k] / 2; fase += 1; mat[w] += 3;
        case R: case Q: { int d, q, mv = 0; for (i = 0; i < 8; i++) { d = DK[i]; int recto = d == 1 || d == -1 || d == 10 || d == -10; if (f == B && recto) continue; if (f == R && !recto) continue; for (q = c + d; !p->t[q]; q += d) mv++; }
            m += mv * (f == Q ? 1 : 3); e += mv * (f == Q ? 2 : 3); if (f == R) { fase += 2; mat[w] += 5; if (!pc[w][col + 1]) m += pc[!w][col + 1] ? 10 : 22; if (fil == 6) { m += 15; e += 20; } } else if (f == Q) { fase += 4; mat[w] += 9; } } break;
        case K: m += KM[k]; e += KF[k]; for (i = -1; i < 2; i++) { int q = p->t[c + 10 * s + i]; if (fil < 2 && q == P * s) m += 9; } break; }
        mg += s * m; eg += s * e; }
    if (al[0] > 1) { mg += 30; eg += 40; } if (al[1] > 1) { mg -= 30; eg -= 40; }
    if (fase > 24) fase = 24; n = (mg * fase + eg * (24 - fase)) / 24;
    if (mat[0] + mat[1] < 14 && (eg > 250 || eg < -250)) { int g = eg > 0 ? 0 : 1, a = p->rey[g], b = p->rey[!g], bc = b % 10 - 1, bf = b / 10 - 2, dc = bc < 4 ? 3 - bc : bc - 4, df = bf < 4 ? 3 - bf : bf - 4, d = abs(a % 10 - b % 10) > abs(a / 10 - b / 10) ? abs(a % 10 - b % 10) : abs(a / 10 - b / 10);
        int x = 12 * (dc + df) + 8 * (7 - d); n += g ? -x : x; }
    return p->turno ? -n : n;
}
#define TT (1 << 22)
typedef struct { u64 z; int nota; short jug; signed char prof, tipo; } Ent;
static Ent *tt; static u64 camino[1024]; static int nc; static long nodos; static clock_t fin; static int corta; static int hist[2][120][120]; static Jug kil[64][2];
EXP int usa_ahogado = 1;
static int quieta(Pos *p, int a, int b) {
    int v = valora(p), n, i, k; Jug l[256]; nodos++; if (v >= b) return v; if (v > a) a = v; n = genera(p, l, 1);
    for (i = 0; i < n; i++) l[i].nota = VAL[abs(l[i].come)] * 16 - VAL[abs(p->t[l[i].de])] + (l[i].esp == 1 ? 9000 : 0);
    for (i = 0; i < n; i++) { k = i; for (int j = i + 1; j < n; j++) if (l[j].nota > l[k].nota) k = j; Jug j = l[k]; l[k] = l[i]; if (j.come == K || j.come == -K) return 30000;
        if (v + VAL[abs(j.come)] + 200 + (j.esp == 1 ? 900 : 0) < a) continue; Pos q = *p; if (!haz(&q, &j)) continue; int r = -quieta(&q, -b, -a); if (r >= b) return r; if (r > a) a = r; if (r > v) v = r; }
    return v;
}
static int busca(Pos *p, int prof, int a, int b, int ply, int nulo) {
    int i, n, k, mejor = -31000, legales = 0, jq, a0 = a; Jug l[256], mj = {0};
    if (corta) return 0; if (!(++nodos & 1023) && clock() > fin) { corta = 1; return 0; }
    if (ply) { for (i = nc - 2; i >= 0; i -= 2) if (camino[i] == p->z) return 0; }
    jq = atacada(p, p->rey[p->turno], !p->turno); if (jq && ply < 40) prof++; if (prof <= 0) return quieta(p, a, b);
    Ent *e = &tt[p->z & (TT - 1)]; short tj = 0; if (e->z == p->z) { tj = e->jug; if (ply && e->prof >= prof) { int v = e->nota; if (v > 29000) v -= ply; if (v < -29000) v += ply; if (e->tipo == 0 || (e->tipo == 1 && v >= b) || (e->tipo == 2 && v <= a)) return v; } }
    if (nulo && !jq && prof > 2 && ply && b < 20000 && b > -20000) { int pz = 0; for (i = 21; i < 99; i++) { int f = p->t[i]; if (f != X && f * (p->turno ? -1 : 1) > P && f * (p->turno ? -1 : 1) < K) pz++; }
        if (pz > 1 && valora(p) >= b) { Pos q = *p; q.turno ^= 1; q.z ^= ZT ^ (q.ep ? ZP[q.ep] : 0); q.ep = 0; camino[nc++] = p->z; int r = -busca(&q, prof - 3, -b, -b + 1, ply + 1, 0); nc--; if (corta) return 0; if (r >= b) return r > 20000 ? b : r; } }
    n = genera(p, l, 0);
    for (i = 0; i < n; i++) { int id = l[i].de * 128 + l[i].a; l[i].nota = id == tj ? 1 << 30 : l[i].come ? (1 << 24) + VAL[abs(l[i].come)] * 16 - VAL[abs(p->t[l[i].de])] : l[i].esp == 1 ? 1 << 25 : (ply < 64 && ((kil[ply][0].de == l[i].de && kil[ply][0].a == l[i].a) || (kil[ply][1].de == l[i].de && kil[ply][1].a == l[i].a))) ? 1 << 23 : hist[p->turno][l[i].de][l[i].a]; }
    camino[nc++] = p->z;
    for (i = 0; i < n; i++) { k = i; for (int j = i + 1; j < n; j++) if (l[j].nota > l[k].nota) k = j; Jug j = l[k]; l[k] = l[i]; l[i] = j; Pos q = *p; if (!haz(&q, &j)) continue; legales++;
        int r, red = legales > 4 && prof > 2 && !jq && !j.come && !j.esp ? 1 + (legales > 12) : 0;
        if (legales == 1) r = -busca(&q, prof - 1, -b, -a, ply + 1, 1); else { r = -busca(&q, prof - 1 - red, -a - 1, -a, ply + 1, 1); if (r > a && (red || r < b)) r = -busca(&q, prof - 1, -b, -a, ply + 1, 1); }
        if (corta) { nc--; return 0; }
        if (r > mejor) { mejor = r; mj = j; } if (r > a) a = r;
        if (a >= b) { if (!j.come && ply < 64) { if (kil[ply][0].de != j.de || kil[ply][0].a != j.a) { kil[ply][1] = kil[ply][0]; kil[ply][0] = j; } int *h = &hist[p->turno][j.de][j.a]; *h += prof * prof; if (*h > 1 << 22) *h /= 2; } break; } }
    nc--; if (!legales) return jq ? -30000 + ply : 0;
    { int v = mejor; if (v > 29000) v += ply; if (v < -29000) v -= ply; e->z = p->z; e->nota = v; e->jug = mj.de * 128 + mj.a; e->prof = prof; e->tipo = mejor >= b ? 1 : mejor <= a0 ? 2 : 0; }
    return mejor;
}
/* ---------------------------------------------------------------- lo que ve Python */
static Pos raiz; static Jug lista_[256];
EXP void inicial(void) { int i; static const char F[8] = {R, N, B, Q, K, B, N, R}; ini(); memset(raiz.t, X, 120); for (i = 0; i < 8; i++) { raiz.t[21 + i] = F[i]; raiz.t[31 + i] = P; raiz.t[81 + i] = -P; raiz.t[91 + i] = -F[i]; for (int f = 4; f < 8; f++) raiz.t[f * 10 + 1 + i] = 0; } raiz.turno = 0; raiz.enr = 15; raiz.ep = 0; raiz.rey[0] = 25; raiz.rey[1] = 95; raiz.z = firma(&raiz); nc = 0; }
EXP void pon(const signed char *t, int turno, int enr, int ep) { int i; ini(); memcpy(raiz.t, t, 120); raiz.turno = turno; raiz.enr = enr; raiz.ep = ep; for (i = 21; i < 99; i++) { if (t[i] == K) raiz.rey[0] = i; if (t[i] == -K) raiz.rey[1] = i; } raiz.z = firma(&raiz); nc = 0; }
EXP void saca(signed char *t, int *d) { memcpy(t, raiz.t, 120); d[0] = raiz.turno; d[1] = raiz.enr; d[2] = raiz.ep; d[3] = atacada(&raiz, raiz.rey[raiz.turno], !raiz.turno); }
EXP int legales(unsigned char *o) { int i, m = 0, n = genera(&raiz, lista_, 0); for (i = 0; i < n; i++) { Pos q = raiz; if (haz(&q, &lista_[i])) { if (o) { o[3 * m] = lista_[i].de; o[3 * m + 1] = lista_[i].a; o[3 * m + 2] = lista_[i].esp; } m++; } } return m; }
EXP int mueve(int de, int a) { int i, n = genera(&raiz, lista_, 0); for (i = 0; i < n; i++) if (lista_[i].de == de && lista_[i].a == a) { Pos q = raiz; if (!haz(&q, &lista_[i])) return 0; camino[nc++] = raiz.z; raiz = q; return 1; } return 0; }
static long perft_(Pos *p, int d) { Jug l[256]; int i, n = genera(p, l, 0); long t = 0; for (i = 0; i < n; i++) { Pos q = *p; if (haz(&q, &l[i])) t += d > 1 ? perft_(&q, d - 1) : 1; } return t; }
EXP long perft(int d) { return perft_(&raiz, d); }
EXP int repetida(void) { int i, n = 1; for (i = nc - 2; i >= 0; i -= 2) if (camino[i] == raiz.z) n++; return n; }
EXP int piensa(int ms, int tope, int *out) {                      /* out: de, a, profundidad; devuelve la nota */
    int d, v = 0, u = 0; if (!tt) tt = calloc(TT, sizeof(Ent)); memset(hist, 0, sizeof hist); memset(kil, 0, sizeof kil); nodos = 0; corta = 0; fin = clock() + ms * (CLOCKS_PER_SEC / 1000); int base = nc;
    for (d = 1; d <= tope; d++) { v = busca(&raiz, d, -31000, 31000, 0, 0); if (corta) break; nc = base; u = v; Ent *e = &tt[raiz.z & (TT - 1)]; out[0] = e->jug >> 7; out[1] = e->jug & 127; out[2] = d; if (v > 29500 || v < -29500) if (d >= 30000 - abs(v)) break; }
    nc = base; return u;
}
