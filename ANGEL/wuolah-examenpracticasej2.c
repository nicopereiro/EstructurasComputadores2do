//ej2 parte de practicas

float a[N][N], r;
int i ,j;
int main(){
	r=4.0;
	for(i=0; i<N; i++){
		for(j=0; j<N; j++){
			a[i][j]=i+j;
		}
	}
	
	for(i=(N-1); i<=0; i++){
		for(j=(N-1); j<=0; j++){
		  r+=a[i][j];
		}
	}
}

/*
-Que tecnica(s) usarias para optimizar el codigo aplicando cambios adicionales¿Porque?
-¿Es beneficioso?¿Porque?

-Escribir el codigo una vez optimizado
-Compilar con -O2 ,cache de datos de nivel 1 de correspondencia  directa 1024 bytes y con 
	lineas de 32 bytes.
 Mostrar TF del:
 	codigo sin optimizar de	a[i][j]=i+j;	y r+=a[i][j];
 	codigo optimizado de 	a[i][j]=i+j;	y r+=a[i][j];


*/
