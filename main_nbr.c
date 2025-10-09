#include <stdio.h>
#include <string.h>
#include <unistd.h>


char	*ft_putnbr(int nbr);
void	ft_putstr(char *str);
void	ft_putchar(char c);
int	ft_strcmp(const char *s1, const char *s2);

int	main()
{
	printf("-------------------------------\n");
	ft_putstr(ft_putnbr(0));
	ft_putchar(10);
	printf("-------------------------------\n");
	ft_putstr(ft_putnbr(-1245));
	ft_putchar(10);
	printf("-------------------------------\n");
	ft_putstr(ft_putnbr(35692));
	ft_putchar(10);
	printf("-------------------------------\n");
	ft_putstr(ft_putnbr(1));
	ft_putchar(10);
	printf("-------------------------------\n");
	ft_putstr(ft_putnbr(-2147483648));
	ft_putchar(10);
	printf("-------------------------------\n");
	const char	*s1 = "string1";
	const char	*s2 = "string2";

	printf("cmp s1 and s2, %d\n", ft_strcmp(s1, s2));	
	printf("1-------------------------------\n");
	printf("origin cmp s1 and s2, %d\n", strcmp(s1, s2));	
	printf("-------------------------------\n");

	printf("cmp s1 and s2, %d\n", ft_strcmp("", ""));	
	printf("2-------------------------------\n");
	printf("origin cmp s1 and s2, %d\n", strcmp("", ""));	
	printf("-------------------------------\n");

	printf("cmp s1 and s2, %d\n", ft_strcmp("abc", ""));	
	printf("3-------------------------------\n");
	printf("origin cmp s1 and s2, %d\n", strcmp("abc", ""));	
	printf("-------------------------------\n");

	printf("cmp s1 and s2, %d\n", ft_strcmp("", "b"));	
	printf("4-------------------------------\n");
	printf("origin cmp s1 and s2, %d\n", strcmp("", "b"));	
	printf("-------------------------------\n");

	printf("cmp s1 and s2, %d\n", ft_strcmp("abg", "aby"));	
	printf("5-------------------------------\n");
	printf("origin cmp s1 and s2, %d\n", strcmp("abg", "aby"));	
	printf("-------------------------------\n");
	return (0);
}
