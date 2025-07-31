#include <stdio.h>
#include <inttypes.h>
#include <string.h>

// int maxofthree(int, int, int);
extern size_t ft_strlen(const char *);
extern char * ft_strcpy(char *, const char *);
extern int ft_strcmp(const char *, const char*);

int main(void){
	const char test[] = "hello";
	// char dest1[5];
	char yolo[] = "test";
	// char dest[5];
	printf("%d\n", ft_strcmp("abqwerqwe", "a"));
	printf("%d\n", strcmp("abqwerqwe", "a"));
	// printf("%s\n", ft_strcpy(dest1, test));
	// printf("%s\n", strcpy( dest, test));
	// const char* easy = NULL;
	// printf("%ld\n", ft_strlen(""));
	// printf("%ld\n", ft_strlen(easy));
	// printf("%ld\n", ft_strlen(NULL));
	// printf("%ld\n", strlen(NULL));
	// printf("%d\n", maxofthree(1, -4, -7));
	// printf("%d\n", maxofthree(2, -6, 1));
	// printf("%d\n", maxofthree(2, 3, 1));
	// printf("%d\n", maxofthree(-2, 4, 3));
	// printf("%d\n", maxofthree(2, -6, 5));
	// printf("%d\n", maxofthree(2, 4, 6));
	return (0);
}