// ANCHOR: types
struct particle {
    float x, y, z;
    float vx, vy, vz;
    float mass;
    int id;
};

struct particles {
    float *x, *y, *z;
    float *vx, *vy, *vz;
    float *mass;
    int *id;
};
// ANCHOR_END: types

// ANCHOR: move
void move_structs(struct particle *p, float dt, int n)
{
    for (int i = 0; i < n; i++)
        p[i].x += p[i].vx * dt;
}

void move_arrays(const struct particles *p, float dt, int n)
{
    float *restrict x = p->x;
    const float *restrict vx = p->vx;
    for (int i = 0; i < n; i++)
        x[i] += vx[i] * dt;
}
// ANCHOR_END: move
