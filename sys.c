#include <stdio.h>
#include <sys/types.h>
#include <fcntl.h>
#include <errno.h>
extern ssize_t ft_write(int, const char*, size_t);

int main(void){
	int fd = open("text.txt", O_RDONLY);
	printf("errno before write : %d\n", errno);
	printf("%ld\n", ft_write(fd, "try", 4));
	printf("errno after write : %d\n", errno);
	return (0);
}