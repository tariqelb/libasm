#include <stdio.h>
#include <unistd.h>
#include <string.h>
#include <stdlib.h>
#include <sys/errno.h>

int	ft_strlen(char *str);
void	ft_putchar(char c);
void	ft_putstr(char	*str);
char	*ft_strcpy(char *dest, char *src);
int	ft_strcmp(const char *s1, const char *s2);
char	*ft_putnbr(int nbr);
char	*ft_strdup(char *s1);

int	main(void)
{
	char		*str = "ft_putstr";
	char		dest[20];
	const char	*s1 = "string1";
	const char	*s2 = "string2";

	printf("strlen : %d\n", ft_strlen(str));
	ft_putstr(str);
	ft_putchar('\n');
	ft_strcpy(dest, str);
	ft_putstr(dest);
	ft_putchar('\n');
	printf("cmp s1 and s2, %d\n", ft_strcmp(s1, s2));	
	printf("origin cmp s1 and s2, %d\n", strcmp(s1, s2));	
	printf("nbr : %s\n", ft_putnbr(-124));
	char *s3 = ft_strdup("print s");
	if (s3 != NULL)
	{
		printf("s3: %s\n", s3);
		free(s3);
	}
	ft_putchar(49);
	printf("buff [%d]%s\n", errno, strerror(errno));
	return (0);

}
