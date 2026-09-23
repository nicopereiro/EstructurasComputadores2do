#define N 256
#define M 256

float A[N][M];
float B[N][M];

int main() 
{
    for (int j=0; j<M; j++)
    {
        for(int i =0; j<M; i++)
        {
            A[i][j] = i + j;
        } 
    }

    for (int j=0; j<M; j++)
    {
        for(int i=0; i<N; i++)
        {
            B[i][j] = A[i][j] * 2.0f;
        }
    }

    return 0;

}