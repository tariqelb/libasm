#include <stdio.h>
#include <string.h>
#include <unistd.h>
#include <fcntl.h>
#include <sys/errno.h>

size_t	ft_write(int fd, const void *buff, size_t nbytes);
size_t	ft_read(int fd, void *buff, size_t nbytes);

int	main(void)
{
	int fd = open("./test_write.txt", O_RDWR);

	printf("[write : ][%zd]\n", ft_write(7, "HI there,", 8));
	printf("errno : %d\n", errno);
	printf("[write : ][%zd]\n", ft_write(1, "HI there,", 8));
	printf("[write : ][%zd]\n", ft_write(2, "HI there,", 8));
	printf("[write : ][%zd]\n", ft_write(fd, "test_write\n", 11));

	close(fd);	
	fd = open("./test_write.txt", O_RDWR );
	printf("---------------------\nfd: %d\n", fd);
	char buff[20];

	size_t nbyte = ft_read(fd, buff, 10);
	buff[10] = 0;
	printf("buff [%s][%zd]\n", buff, nbyte);
	nbyte = ft_read(10, buff, 10);

	printf("buff [%s][%zd][%d]%s\n", 
		buff, nbyte, errno, strerror(errno));
	
	return (0);
}
