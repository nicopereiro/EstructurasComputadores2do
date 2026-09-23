#define N 512
double a [N][N], b[N][N];
int i, j;

int main ()
{
    for(j=1; j<(N-1);j++)
    {
        for (i=1; i<(N-1); i++)
        {
            a[i][j] += b[i][j+1];

        }

    }

    for (i=1; i<(N-1); i++)
    {
        for(j=1; j<(N-1); j++)
        b[i][j] += a[i-1][j];
    }
}
