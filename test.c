#include <unistd.h>
#include <sys/stat.h>
#include <fcntl.h>
#include <errno.h>
#include <stdio.h>

int main(void){
	int fd = open("text.txt", O_RDONLY);
	printf("errno before write : %d\n", errno);
	write(fd, "hi", 1);
	printf("errno after write : %d\n", errno);
	return (0);
}