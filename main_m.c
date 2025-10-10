#include <stdio.h>
#include <unistd.h>
#include <string.h>
#include <stdlib.h>
#include <sys/errno.h>
#include <fcntl.h>

int	ft_strlen(char *str);
void	ft_putchar(char c);
void	ft_putstr(char	*str);
char	*ft_strcpy(char *dest, char *src);
int	ft_strcmp(const char *s1, const char *s2);
char	*ft_putnbr(int nbr);
char	*ft_strdup(char *s1);
size_t	ft_write(int fd, const void *buff, size_t nbytes);
size_t	ft_read(int fd, void *buff, size_t nbytes);


int	main(void)
{
	char		*str = "ft_putstr\n";
	char		dest[20];
	const char	*s1 = "string1";
	const char	*s2 = "string2";
	int		fd;

	fd = open("./test_write.txt", O_CREAT | O_WRONLY | O_TRUNC, 0777);

	//-------------------------------------------------
	printf("Start ft_strlen test : ----------------\n\n");
	printf("%d\n", ft_strlen(str));
	printf("%d\n", ft_strlen(""));
	printf("\nEnd ft_strlen test   . ----------------\n\n");
	
	//-------------------------------------------------
	printf("Start ft_strcpy test : ----------------\n\n");
	printf("copy : [%s]", ft_strcpy(dest, str));
	printf("copy : [%s]", ft_strcpy(dest, ""));
	printf("\nEnd ft_strcpy test   . ----------------\n\n");
	
	//-------------------------------------------------
	printf("Start ft_strcmp test : ----------------\n\n");
	printf("cmp s1 and s2       : [%d]\n", ft_strcmp(s1, s2));	
	printf("origin cmp s1 and s2: [%d]\n", strcmp(s1, s2));	
	printf("cmp s1 and s2       : [%d]\n", ft_strcmp("", s2));	
	printf("origin cmp s1 and s2: [%d]\n", strcmp("", s2));	
	printf("cmp s1 and s2       : [%d]\n", ft_strcmp(s1, ""));	
	printf("origin cmp s1 and s2: [%d]\n", strcmp(s1, ""));	
	printf("cmp s1 and s2       : [%d]\n", ft_strcmp("abc", "abc"));	
	printf("origin cmp s1 and s2: [%d]\n", strcmp("abc", "abc"));	
	printf("\nEnd ft_strcmp test : ----------------\n\n");
	
	//-------------------------------------------------
	printf("Start ft_strdup test : ----------------\n\n");
	char *s3 = ft_strdup("print s");
	printf("s3: [%s]\n", s3);
	free(s3);
	s3 = ft_strdup("");
	printf("s3: [%s]\n", s3);
	free(s3);
	printf("\nEnd ft_strdup test : ----------------\n\n");
	
	//-------------------------------------------------
	printf("Start ft_write test : ----------------\n\n");
	printf("write n byte : [%zd]\n", ft_write(7, "HI there\n", 9));
	printf("errno : %d\n", errno);
	printf("write n byte : [%zd]\n", ft_write(1, "HI there\n", 9));
	printf("write n byte : [%zd]\n", ft_write(2, "HI there\n", 9));
	printf("write n byte : [%zd]\n", ft_write(fd, "test_write\n", 11));
	printf("\nEnd   ft_write test : ----------------\n\n");
	
	printf("Start ft_read test : ----------------\n\n");
	errno = 0;
	char buff[20];

	//-------------------------------------------------

	close(fd);
	fd = open("./test_write.txt", O_RDWR);
	size_t nbyte = ft_read(fd, buff, 10);
	buff[10] = 0;
	printf("fd [%d] , buff [%s], n byte : [%zd]\n", fd, buff, nbyte);
	nbyte = ft_read(10, buff, 10);

	printf("buff [%s] n byte : [%zd] , errno : [%d], error : %s\n", 
		buff, nbyte, errno, strerror(errno));
	printf("\nEnd ft_read test : ----------------\n\n");

	close(fd);
	return (0);
}
