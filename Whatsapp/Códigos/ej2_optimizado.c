#define N 256
#define M 256

float A[N][M];
float B[N][M];

int main() 
{
    for (int i = 0; i < N; i++)
    {
        for(int j = 0; j < M; j++)
        {
            A[i][j] = i + j;
        } 
    }

    for (int i = 0; i < N; i++)
    {
        for(int j = 0; j < M; j++)
        {
            B[i][j] = A[i][j] * 2.0f;
        }
    }

    return 0;
}