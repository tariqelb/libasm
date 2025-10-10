#include <stdio.h>
#include <unistd.h>
#include <string.h>
#include <stdlib.h>
#include <sys/errno.h>
#include <fcntl.h>

typedef struct	s_list
{
	void		*content;
	struct s_list	*next;

}		t_list;

int	ft_strlen(char *str);
void	ft_putchar(char c);
void	ft_putstr(char	*str);
char	*ft_strcpy(char *dest, char *src);
int	ft_strcmp(const char *s1, const char *s2);
char	*ft_putnbr(int nbr);
char	*ft_strdup(char *s1);
size_t	ft_write(int fd, const void *buff, size_t nbytes);
size_t	ft_read(int fd, void *buff, size_t nbytes);

void	ft_list_push_front(t_list **lst, t_list *new);
void	ft_list_remove_if(t_list **lst, int (*check)(void *), void (*del)(void *));
int	ft_list_size(t_list *lst);


t_list	*ft_lstnew(void *content)
{
	t_list	*list;

	list = NULL;
	list = (t_list *) malloc(sizeof(t_list));
	if (list == NULL)
		return (NULL);
	list->content = content;
	list->next = NULL;
	return (list);
}

int	check(void *data)
{
	int *cnt = (int *) data;
	if (*cnt < 15)
		return (1);
	return (0);
}

void	del(void *data)
{
	int *cnt = (int *) data;
	printf("Data : %d\n", *cnt);
	return;
}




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
	printf("\nEnd ft_strlen test   . ----------------\n\n");
	
	//-------------------------------------------------
	printf("Start ft_strcpy test : ----------------\n\n");
	printf("copy : [%s]", ft_strcpy(dest, str));
	printf("\nEnd ft_strcpy test   . ----------------\n\n");
	
	//-------------------------------------------------
	printf("Start ft_strcmp test : ----------------\n\n");
	printf("cmp s1 and s2       : [%d]\n", ft_strcmp(s1, s2));	
	printf("origin cmp s1 and s2: [%d]\n", strcmp(s1, s2));	
	printf("\nEnd ft_strcmp test : ----------------\n\n");
	
	//-------------------------------------------------
	printf("Start ft_strdup test : ----------------\n\n");
	char *s3 = ft_strdup("print s");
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
	//-------------------------------------------------
	printf("Start list test : ----------------\n\n");
	int a = 10;
	int b = 20;
	int c = 30;
	
	t_list *list = NULL;

	ft_list_push_front(&list, ft_lstnew(&a));
	ft_list_push_front(&list, ft_lstnew(&b));
	ft_list_push_front(&list, ft_lstnew(&c));

	printf("-----\n");
	
	printf("List size list: [%d]\n", ft_list_size(list));
	
	printf("-----\n");
	
	ft_list_remove_if(&list, &check, &del);
	
	printf("-----\n");
	
	printf("List size list: [%d]\n", ft_list_size(list));
	
	printf("\nEnd -----\n");
	return (0);

	return (0);
}
